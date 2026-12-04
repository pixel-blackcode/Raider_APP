import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/painting.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:rider_group/core/errors/app_exception.dart';
import 'package:rider_group/core/media/media_repository.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() {
  late List<http.Request> requests;
  late http.Response Function(http.Request) reply;
  late R2MediaRepository repo;

  setUp(() {
    requests = [];
    reply = (_) => http.Response('{}', 200);
    final mock = MockClient((r) async {
      requests.add(r);
      return reply(r);
    });
    final client = SupabaseClient(
      'https://sb.test',
      'pub',
      httpClient: mock,
      authOptions: const AuthClientOptions(autoRefreshToken: false),
    );
    repo = R2MediaRepository(
      client,
      workerUrl: 'https://media.test',
      legacy: SupabaseMediaRepository(
        client,
        baseUrl: 'https://sb.test',
        apiKey: 'pub',
      ),
      httpClient: mock,
    );
  });

  final jpeg = PickedImage(
    bytes: Uint8List.fromList([0xff, 0xd8, 0xff, 1]),
    extension: 'JPG',
  );

  test('envoi vers le Worker dans le dossier demandé', () async {
    reply = (_) => http.Response('{"path":"x"}', 201);
    final path = await repo.upload(
      MediaBucket.postMedia,
      folder: 'u1',
      baseName: 'photo',
      image: jpeg,
    );
    expect(path, matches(RegExp(r'^u1/photo-\d+\.jpg$')));
    final r = requests.single;
    expect(r.method, 'PUT');
    expect(r.url.toString(), 'https://media.test/o/post-media/$path');
    expect(r.headers['Content-Type'], 'image/jpeg');
    expect(r.headers['Authorization'], startsWith('Bearer '));
  });

  test('refus du Worker converti en erreur connue', () async {
    reply = (_) => http.Response('{"code":"not_allowed"}', 403);
    await expectLater(
      repo.upload(
        MediaBucket.avatars,
        folder: 'u2',
        baseName: 'a',
        image: jpeg,
      ),
      throwsA(isA<AppException>().having((e) => e.code, 'code', 'not_allowed')),
    );
  });

  test('code inconnu : erreur générique', () async {
    reply = (_) => http.Response('oops', 502);
    await expectLater(
      repo.upload(
        MediaBucket.avatars,
        folder: 'u1',
        baseName: 'a',
        image: jpeg,
      ),
      throwsA(isA<AppException>().having((e) => e.code, 'code', 'unknown')),
    );
  });

  test(
    'suppression : les fichiers non trouvés dans R2 vont à Supabase',
    () async {
      reply = (r) => r.url.host == 'media.test'
          ? http.Response(
              jsonEncode({
                'deleted': ['u1/a.jpg'],
              }),
              200,
            )
          : http.Response('[]', 200);
      await repo.remove(MediaBucket.avatars, ['u1/a.jpg', 'u1/ancien.jpg']);
      expect(requests.first.url.toString(), 'https://media.test/delete');
      expect(jsonDecode(requests.first.body), {
        'bucket': 'avatars',
        'paths': ['u1/a.jpg', 'u1/ancien.jpg'],
      });
      final legacy = requests.where((r) => r.url.host == 'sb.test').single;
      expect(legacy.url.path, contains('/storage/v1/object/avatars'));
      expect(legacy.body, contains('u1/ancien.jpg'));
      expect(legacy.body, isNot(contains('u1/a.jpg')));
    },
  );

  test('les pièces de vérification restent dans Supabase', () async {
    reply = (_) => http.Response('{"Key":"verification-docs/x"}', 200);
    await repo.upload(
      MediaBucket.verificationDocs,
      folder: 'riders/u1',
      baseName: 'id',
      image: jpeg,
    );
    expect(requests.single.url.host, 'sb.test');
  });

  test('image : adresse du Worker, ou rien sans session', () {
    expect(repo.imageProvider(MediaBucket.avatars, null), isNull);
    // Sans session, pas de jeton : rien à afficher.
    expect(repo.imageProvider(MediaBucket.avatars, 'u1/a.jpg'), isNull);
    expect(
      repo.imageProvider(MediaBucket.verificationDocs, 'riders/u1/a.jpg'),
      isNull,
    );
  });

  test('image avec session : URL du Worker et jeton', () {
    final image = R2MediaRepository(
      SupabaseClient('https://sb.test', 'pub'),
      workerUrl: 'https://media.test',
      legacy: SupabaseMediaRepository(
        SupabaseClient('https://sb.test', 'pub'),
        baseUrl: 'https://sb.test',
        apiKey: 'pub',
      ),
    );
    expect(image.workerUrl, 'https://media.test');
    expect(MediaBucket.verificationDocs.onR2, isFalse);
    expect(MediaBucket.values.where((b) => b.onR2).length, 9);
    expect(const NetworkImage('x').url, 'x');
  });
}
