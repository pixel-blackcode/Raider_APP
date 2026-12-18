import 'dart:async';

import 'package:app_links/app_links.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/router/app_router.dart';
import 'share_links.dart';

/// Ouvre l'écran d'un lien partagé (https://go.ridergroup.app/…) reçu par
/// l'application Android (App Links, D-84). Les liens d'authentification
/// restent traités par supabase_flutter ; sur le web, l'adresse de la page
/// suffit.
final incomingLinksProvider = Provider<IncomingLinks>((ref) {
  final links = IncomingLinks(
    open: (route) => unawaited(ref.read(routerProvider).push(route)),
  );
  ref.onDispose(links.stop);
  return links;
});

class IncomingLinks {
  IncomingLinks({required this.open});

  /// Navigation vers un écran de l'application.
  final void Function(String route) open;

  StreamSubscription<Uri>? _sub;

  /// [source] : flux de liens (tests) ; par défaut app_links, qui émet aussi
  /// le lien ayant lancé l'application.
  void start({Stream<Uri>? source}) {
    if (_sub != null) return;
    if (source == null && kIsWeb) return;
    final stream = source ?? AppLinks().uriLinkStream;
    _sub = stream.listen(handle, onError: (Object _) {});
  }

  /// Retourne true si le lien a été reconnu et ouvert.
  bool handle(Uri uri) {
    final route = ShareLinks.routeFor(uri);
    if (route == null) return false;
    open(route);
    return true;
  }

  void stop() {
    _sub?.cancel();
    _sub = null;
  }
}
