import '../../app/router/app_routes.dart';
import '../config/app_config.dart';

/// Contenus qu'on peut partager hors de l'application (D-84).
enum ShareKind {
  club('c'),
  ride('b'),
  post('p');

  const ShareKind(this.letter);

  /// Lettre du chemin court : `https://go.ridergroup.app/<lettre>/<id>`.
  final String letter;

  String route(String id) => switch (this) {
    ShareKind.club => AppRoutes.club(id),
    ShareKind.ride => AppRoutes.ride(id),
    ShareKind.post => AppRoutes.post(id),
  };
}

/// Construction et lecture des liens partagés.
abstract final class ShareLinks {
  static final _uuid = RegExp(
    r'^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$',
    caseSensitive: false,
  );

  /// Lien public d'un contenu.
  static Uri link(
    ShareKind kind,
    String id, {
    String base = AppConfig.shareBaseUrl,
  }) {
    final root = base.replaceAll(RegExp(r'/+$'), '');
    return Uri.parse('$root/${kind.letter}/$id');
  }

  /// Écran de l'application pour un lien reçu, ou null s'il ne s'agit pas
  /// d'un lien partagé de Rider Group.
  static String? routeFor(Uri uri, {String base = AppConfig.shareBaseUrl}) {
    final expected = Uri.tryParse(base);
    if (expected == null || uri.scheme != 'https') return null;
    if (uri.host.toLowerCase() != expected.host.toLowerCase()) return null;
    final parts = uri.pathSegments.where((s) => s.isNotEmpty).toList();
    if (parts.length != 2 || !_uuid.hasMatch(parts[1])) return null;
    for (final kind in ShareKind.values) {
      if (kind.letter == parts[0]) return kind.route(parts[1].toLowerCase());
    }
    return null;
  }
}
