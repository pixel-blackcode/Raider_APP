import 'dart:async';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../app/router/app_router.dart';
import '../../features/auth/data/auth_providers.dart';
import '../backend/backend_providers.dart';

/// Accès au service de notifications du téléphone (Firebase Cloud
/// Messaging). Remplaçable en test.
abstract interface class PushMessaging {
  /// false si Firebase n'est pas configuré dans cette version (le reste de
  /// l'application fonctionne normalement, sans push).
  Future<bool> init();

  /// Demande l'autorisation d'afficher des notifications (Android 13+, iOS).
  Future<bool> requestPermission();

  Future<String?> token();

  Stream<String> get onTokenRefresh;

  /// Écran à ouvrir quand on touche une notification (application en
  /// arrière-plan).
  Stream<String> get onOpenRoute;

  /// Notification touchée alors que l'application était fermée.
  Future<String?> initialRoute();

  String get platform;
}

class FirebasePushMessaging implements PushMessaging {
  bool _ready = false;

  static const _iosAppId = String.fromEnvironment('FIREBASE_IOS_APP_ID');

  // Version web (PWA) : identifiants publics de l'application web Firebase
  // et clé publique VAPID, fournis à la compilation. Absents : pas de push.
  static const _webAppId = String.fromEnvironment('FIREBASE_WEB_APP_ID');
  static const _vapidKey = String.fromEnvironment('FIREBASE_WEB_VAPID_KEY');
  static const _webBase = String.fromEnvironment(
    'WEB_BASE_HREF',
    defaultValue: '/',
  );

  /// Notifications disponibles dans cette version web.
  static bool get webPushConfigured =>
      _webAppId.isNotEmpty && _vapidKey.isNotEmpty;

  static FirebaseOptions _webOptions() => const FirebaseOptions(
    apiKey: String.fromEnvironment('FIREBASE_WEB_API_KEY'),
    appId: _webAppId,
    messagingSenderId: String.fromEnvironment('FIREBASE_SENDER_ID'),
    projectId: String.fromEnvironment('FIREBASE_PROJECT_ID'),
    authDomain:
        '${String.fromEnvironment('FIREBASE_PROJECT_ID')}.firebaseapp.com',
  );

  static FirebaseOptions? _iosOptions() {
    if (defaultTargetPlatform != TargetPlatform.iOS || _iosAppId.isEmpty) {
      return null;
    }
    return const FirebaseOptions(
      apiKey: String.fromEnvironment('FIREBASE_IOS_API_KEY'),
      appId: _iosAppId,
      messagingSenderId: String.fromEnvironment('FIREBASE_SENDER_ID'),
      projectId: String.fromEnvironment('FIREBASE_PROJECT_ID'),
      iosBundleId: 'com.ridergroup.riderGroup',
    );
  }

  @override
  Future<bool> init() async {
    if (kIsWeb) {
      if (!webPushConfigured) return false;
      try {
        if (Firebase.apps.isEmpty) {
          await Firebase.initializeApp(options: _webOptions());
        }
        _ready = true;
      } catch (error) {
        debugPrint('[Push] Firebase web non configuré : $error');
        _ready = false;
      }
      return _ready;
    }
    try {
      if (Firebase.apps.isEmpty) {
        // Android : android/app/google-services.json (secret GitHub).
        // iOS : identifiants publics de l'app iOS Firebase fournis à la
        // compilation (--dart-define), sans fichier GoogleService-Info.plist.
        await Firebase.initializeApp(options: _iosOptions());
      }
      _ready = true;
    } catch (error) {
      debugPrint('[Push] Firebase non configuré : $error');
      _ready = false;
    }
    return _ready;
  }

  @override
  Future<bool> requestPermission() async {
    if (!_ready) return false;
    final s = await FirebaseMessaging.instance.requestPermission();
    return s.authorizationStatus == AuthorizationStatus.authorized ||
        s.authorizationStatus == AuthorizationStatus.provisional;
  }

  // getToken/onTokenRefresh restent utilisés : le jeton d'enregistrement
  // classique est la cible documentée de l'API HTTP v1 (`message.token`)
  // utilisée par la fonction Edge send-push.
  @override
  // ignore: deprecated_member_use
  Future<String?> token() async {
    if (!_ready) return null;
    if (kIsWeb) {
      // Service de notifications dans son propre dossier (portée limitée,
      // indépendante de l'application).
      // ignore: deprecated_member_use
      return FirebaseMessaging.instance.getToken(
        vapidKey: _vapidKey,
        serviceWorkerScriptPath: '${_webBase}push/firebase-messaging-sw.js',
      );
    }
    // ignore: deprecated_member_use
    return FirebaseMessaging.instance.getToken();
  }

  @override
  Stream<String> get onTokenRefresh => _ready
      // ignore: deprecated_member_use
      ? FirebaseMessaging.instance.onTokenRefresh
      : const Stream.empty();

  @override
  Stream<String> get onOpenRoute => _ready && !kIsWeb
      ? FirebaseMessaging.onMessageOpenedApp
            .map((m) => m.data['route'] as String?)
            .where((r) => r != null && r.startsWith('/'))
            .cast<String>()
      : const Stream.empty();

  @override
  Future<String?> initialRoute() async {
    // Web : le lien de la notification ouvre directement le bon écran.
    if (!_ready || kIsWeb) return null;
    final m = await FirebaseMessaging.instance.getInitialMessage();
    final route = m?.data['route'] as String?;
    return route != null && route.startsWith('/') ? route : null;
  }

  @override
  String get platform => kIsWeb
      ? 'web'
      : defaultTargetPlatform == TargetPlatform.iOS
      ? 'ios'
      : 'android';
}

final pushMessagingProvider = Provider<PushMessaging>(
  (ref) => FirebasePushMessaging(),
);

/// Enregistre le téléphone auprès du serveur pour le compte connecté, le
/// désinscrit à la déconnexion, et ouvre l'écran d'une notification touchée.
class PushRegistrar {
  PushRegistrar(this._ref);

  final Ref _ref;
  String? _token;
  String? _registeredFor;
  final _subs = <StreamSubscription<Object?>>[];

  SupabaseClient? get _client => _ref.read(supabaseClientProvider);

  Future<void> start() async {
    final push = _ref.read(pushMessagingProvider);
    if (!await push.init()) return;
    _subs
      ..add(
        push.onTokenRefresh.listen((t) {
          _token = t;
          _registeredFor = null;
          _sync();
        }),
      )
      ..add(push.onOpenRoute.listen(_open));
    _ref.listen<String?>(currentUserIdProvider, (_, _) => _sync());
    final initial = await push.initialRoute();
    if (initial != null) {
      // Laisser le routeur et la session se mettre en place.
      WidgetsBinding.instance.addPostFrameCallback((_) => _open(initial));
    }
    await _sync();
  }

  void _open(String route) {
    try {
      unawaited(_ref.read(routerProvider).push(route));
    } catch (_) {}
  }

  Future<void> _sync() async {
    final push = _ref.read(pushMessagingProvider);
    try {
      final user = _ref.read(currentUserIdProvider);
      final client = _client;
      if (client == null) return;
      if (user == null) {
        _registeredFor = null;
        return;
      }
      if (_registeredFor == user) return;
      await push.requestPermission();
      _token ??= await push.token();
      final token = _token;
      if (token == null) return;
      await client.rpc<void>(
        'register_push_token',
        params: {'p_token': token, 'p_platform': push.platform},
      );
      _registeredFor = user;
    } catch (error) {
      debugPrint('[Push] enregistrement impossible : $error');
    }
  }

  /// Activation demandée par un geste (bouton) : nécessaire sur certains
  /// navigateurs (Safari / iPhone) pour afficher la demande d'autorisation.
  /// Retourne null si ce navigateur ou ce téléphone est bien enregistré,
  /// sinon la raison de l'échec (affichée pour le diagnostic).
  Future<PushEnableFailure?> enable() async {
    final push = _ref.read(pushMessagingProvider);
    if (!await push.init()) return const PushEnableFailure.unavailable();
    if (_ref.read(currentUserIdProvider) == null || _client == null) {
      return const PushEnableFailure.error('session');
    }
    try {
      if (!await push.requestPermission()) {
        return const PushEnableFailure.permission();
      }
      _token ??= await push.token();
      if (_token == null) return const PushEnableFailure.error('token');
    } catch (error) {
      debugPrint('[Push] activation impossible : $error');
      return PushEnableFailure.error(_short(error));
    }
    _registeredFor = null;
    await _sync();
    return _registeredFor != null
        ? null
        : const PushEnableFailure.error('register');
  }

  static String _short(Object error) {
    final text = error.toString().replaceAll(RegExp(r'\s+'), ' ');
    return text.length > 160 ? '${text.substring(0, 160)}…' : text;
  }

  /// À appeler AVANT la déconnexion (le serveur exige la session).
  Future<void> unregister() async {
    final token = _token;
    if (token == null) return;
    try {
      final client = _client;
      if (client == null) return;
      await client.rpc<void>(
        'unregister_push_token',
        params: {'p_token': token},
      );
    } catch (_) {}
    _registeredFor = null;
  }

  void dispose() {
    for (final s in _subs) {
      unawaited(s.cancel());
    }
  }
}

final pushRegistrarProvider = Provider<PushRegistrar>((ref) {
  final r = PushRegistrar(ref);
  ref.onDispose(r.dispose);
  return r;
});

/// Raison d'un échec d'activation des notifications.
class PushEnableFailure {
  const PushEnableFailure.unavailable() : kind = 'unavailable', detail = null;
  const PushEnableFailure.permission() : kind = 'permission', detail = null;
  const PushEnableFailure.error(String this.detail) : kind = 'error';

  final String kind;
  final String? detail;
}
