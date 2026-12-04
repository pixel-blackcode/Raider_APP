import 'dart:convert';

import 'package:flutter/painting.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:supabase_flutter/supabase_flutter.dart';

import '../backend/backend_providers.dart';
import '../config/app_config.dart';
import '../errors/app_exception.dart';

/// Buckets Storage (privés) et leurs limites, identiques à la migration SQL.
enum MediaBucket {
  avatars('avatars', 2 * 1024 * 1024),
  clubMedia('club-media', 5 * 1024 * 1024),
  postMedia('post-media', 5 * 1024 * 1024),
  listingMedia('listing-media', 5 * 1024 * 1024),
  rideMedia('ride-media', 5 * 1024 * 1024),
  eventMedia('event-media', 5 * 1024 * 1024),
  shopMedia('shop-media', 2 * 1024 * 1024),
  garageMedia('garage-media', 5 * 1024 * 1024),
  messageMedia('message-media', 5 * 1024 * 1024),
  verificationDocs('verification-docs', 5 * 1024 * 1024);

  const MediaBucket(this.id, this.maxBytes);

  final String id;
  final int maxBytes;

  /// Photos servies par Cloudflare R2 (D-81) ; les pièces de vérification
  /// restent dans Supabase Storage.
  bool get onR2 => this != verificationDocs;
}

/// Image choisie par l'utilisateur, prête à être envoyée.
class PickedImage {
  const PickedImage({required this.bytes, required this.extension});

  final Uint8List bytes;

  /// Extension en minuscules, sans point (jpg, png, webp...).
  final String extension;

  static const _contentTypes = {
    'jpg': 'image/jpeg',
    'jpeg': 'image/jpeg',
    'png': 'image/png',
    'webp': 'image/webp',
  };

  String? get contentType => _contentTypes[extension.toLowerCase()];

  /// Vérifie le type et la taille avant envoi (le serveur les vérifie aussi).
  void validateFor(MediaBucket bucket) {
    if (contentType == null) {
      throw const AppException(AppException.unsupportedImage);
    }
    if (bytes.length > bucket.maxBytes) {
      throw const AppException(AppException.imageTooLarge);
    }
  }
}

/// Accès aux médias privés (photos de profil, logos et couvertures de club).
abstract interface class MediaRepository {
  /// Envoie l'image dans `<folder>/<baseName>-<horodatage>.<ext>` et
  /// retourne ce chemin. Un nom unique évite les images périmées en cache.
  Future<String> upload(
    MediaBucket bucket, {
    required String folder,
    required String baseName,
    required PickedImage image,
  });

  Future<void> remove(MediaBucket bucket, List<String> paths);

  /// Supprime tous les fichiers d'un dossier (ex. suppression de compte).
  Future<void> removeFolder(MediaBucket bucket, String folder);

  /// Image lisible avec la session courante ; `null` si [path] est vide.
  ImageProvider? imageProvider(MediaBucket bucket, String? path);
}

class SupabaseMediaRepository implements MediaRepository {
  SupabaseMediaRepository(
    this._client, {
    required this.baseUrl,
    required this.apiKey,
  });

  final SupabaseClient _client;
  final String baseUrl;
  final String apiKey;

  @override
  Future<String> upload(
    MediaBucket bucket, {
    required String folder,
    required String baseName,
    required PickedImage image,
  }) async {
    image.validateFor(bucket);
    final stamp = DateTime.now().toUtc().millisecondsSinceEpoch;
    final path = '$folder/$baseName-$stamp.${image.extension.toLowerCase()}';
    try {
      await _client.storage
          .from(bucket.id)
          .uploadBinary(
            path,
            image.bytes,
            fileOptions: FileOptions(contentType: image.contentType),
          );
      return path;
    } catch (error) {
      throw AppException.from(error);
    }
  }

  @override
  Future<void> remove(MediaBucket bucket, List<String> paths) async {
    if (paths.isEmpty) return;
    try {
      await _client.storage.from(bucket.id).remove(paths);
    } catch (error) {
      throw AppException.from(error);
    }
  }

  @override
  Future<void> removeFolder(MediaBucket bucket, String folder) async {
    try {
      final files = await _client.storage.from(bucket.id).list(path: folder);
      await remove(bucket, [for (final f in files) '$folder/${f.name}']);
    } catch (error) {
      throw AppException.from(error);
    }
  }

  @override
  ImageProvider? imageProvider(MediaBucket bucket, String? path) {
    if (path == null || path.isEmpty) return null;
    final token = _client.auth.currentSession?.accessToken;
    if (token == null) return null;
    final encoded = path.split('/').map(Uri.encodeComponent).join('/');
    return NetworkImage(
      '$baseUrl/storage/v1/object/authenticated/${bucket.id}/$encoded',
      headers: {'Authorization': 'Bearer $token', 'apikey': apiKey},
    );
  }
}

/// Photos dans Cloudflare R2, derrière le Worker « rider-media » (D-81).
///
/// Le Worker reçoit le jeton de session et laisse Supabase vérifier les
/// droits. Les pièces de vérification et les anciens fichiers restés dans
/// Supabase Storage passent par [_legacy].
class R2MediaRepository implements MediaRepository {
  R2MediaRepository(
    this._client, {
    required this.workerUrl,
    required this._legacy,
    http.Client? httpClient,
  }) : _http = httpClient ?? http.Client();

  final SupabaseClient _client;
  final String workerUrl;
  final SupabaseMediaRepository _legacy;
  final http.Client _http;

  String? get _token => _client.auth.currentSession?.accessToken;

  static String _encode(String path) =>
      path.split('/').map(Uri.encodeComponent).join('/');

  Uri _object(MediaBucket bucket, String path) =>
      Uri.parse('$workerUrl/o/${bucket.id}/${_encode(path)}');

  Map<String, String> _headers([String? contentType]) => {
    'Authorization': 'Bearer ${_token ?? ''}',
    'Content-Type': ?contentType,
  };

  static AppException _error(http.Response res) {
    String? code;
    try {
      code = (jsonDecode(res.body) as Map<String, dynamic>)['code'] as String?;
    } catch (_) {}
    return AppException.fromCode(code, 'HTTP ${res.statusCode}');
  }

  Future<Map<String, dynamic>> _post(String route, Object body) async {
    try {
      final res = await _http
          .post(
            Uri.parse('$workerUrl/$route'),
            headers: _headers('application/json'),
            body: jsonEncode(body),
          )
          .timeout(const Duration(seconds: 30));
      if (res.statusCode != 200) throw _error(res);
      return jsonDecode(res.body) as Map<String, dynamic>;
    } catch (error) {
      throw AppException.from(error);
    }
  }

  @override
  Future<String> upload(
    MediaBucket bucket, {
    required String folder,
    required String baseName,
    required PickedImage image,
  }) async {
    if (!bucket.onR2) {
      return _legacy.upload(
        bucket,
        folder: folder,
        baseName: baseName,
        image: image,
      );
    }
    image.validateFor(bucket);
    final stamp = DateTime.now().toUtc().millisecondsSinceEpoch;
    final path = '$folder/$baseName-$stamp.${image.extension.toLowerCase()}';
    try {
      final res = await _http
          .put(
            _object(bucket, path),
            headers: _headers(image.contentType),
            body: image.bytes,
          )
          .timeout(const Duration(minutes: 2));
      if (res.statusCode != 201) throw _error(res);
      return path;
    } catch (error) {
      throw AppException.from(error);
    }
  }

  @override
  Future<void> remove(MediaBucket bucket, List<String> paths) async {
    if (paths.isEmpty) return;
    if (!bucket.onR2) return _legacy.remove(bucket, paths);
    final result = await _post('delete', {'bucket': bucket.id, 'paths': paths});
    final deleted = {
      ...(result['deleted'] as List? ?? const []).cast<String>(),
    };
    // Anciens fichiers encore dans Supabase Storage.
    final rest = [
      for (final p in paths)
        if (!deleted.contains(p)) p,
    ];
    if (rest.isNotEmpty) await _legacy.remove(bucket, rest);
  }

  @override
  Future<void> removeFolder(MediaBucket bucket, String folder) async {
    if (!bucket.onR2) return _legacy.removeFolder(bucket, folder);
    final listed = await _post('list', {'bucket': bucket.id, 'folder': folder});
    final paths = (listed['paths'] as List? ?? const []).cast<String>();
    for (var i = 0; i < paths.length; i += 100) {
      final end = i + 100 < paths.length ? i + 100 : paths.length;
      await _post('delete', {
        'bucket': bucket.id,
        'paths': paths.sublist(i, end),
      });
    }
    await _legacy.removeFolder(bucket, folder);
  }

  @override
  ImageProvider? imageProvider(MediaBucket bucket, String? path) {
    if (!bucket.onR2) return _legacy.imageProvider(bucket, path);
    if (path == null || path.isEmpty) return null;
    final token = _token;
    if (token == null) return null;
    return NetworkImage(
      _object(bucket, path).toString(),
      headers: {'Authorization': 'Bearer $token'},
    );
  }
}

final mediaRepositoryProvider = Provider<MediaRepository?>((ref) {
  final client = ref.watch(supabaseClientProvider);
  if (client == null) return null;
  final config = ref.watch(appConfigProvider);
  final supabase = SupabaseMediaRepository(
    client,
    baseUrl: config.supabaseUrl,
    apiKey: config.supabasePublishableKey,
  );
  final worker = AppConfig.mediaBaseUrl.trim().replaceAll(RegExp(r'/+$'), '');
  if (worker.isEmpty) return supabase;
  return R2MediaRepository(client, workerUrl: worker, legacy: supabase);
});
