import 'package:flutter/material.dart';

import '../../l10n/generated/app_localizations.dart';

/// Signature de l'entreprise qui a développé l'application : « by OpenSphere ».
/// Affichée au lancement (écran de connexion) et dans « À propos ».
class DeveloperSignature extends StatelessWidget {
  const DeveloperSignature({super.key, this.onDark = true});

  /// Sur fond sombre ou orange (écran de connexion) : texte blanc.
  final bool onDark;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final color = onDark ? Colors.white : const Color(0xFF14285A);
    final parts = l10n.openSphereSignature.split(' ');
    return Semantics(
      label: l10n.openSphereSignature,
      child: ExcludeSemantics(
        child: Row(
          key: const Key('developer-signature'),
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.public, size: 18, color: color.withValues(alpha: 0.9)),
            const SizedBox(width: 6),
            Text(
              '${parts.first} ',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: color.withValues(alpha: 0.8),
              ),
            ),
            Text(
              parts.skip(1).join(' '),
              style: theme.textTheme.bodyMedium?.copyWith(
                color: color,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.3,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
