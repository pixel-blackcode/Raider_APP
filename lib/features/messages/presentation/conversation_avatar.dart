import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/media/media_repository.dart';
import '../../../core/widgets/remote_avatar.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../domain/messaging.dart';

/// Image d'une conversation : photo du motard (privée), photo de la balade
/// avec la mention « Balade », logo du club avec la mention « Club », ou
/// icône de groupe avec la mention « Groupe ».
class ConversationAvatar extends ConsumerWidget {
  const ConversationAvatar({super.key, required this.c, this.radius = 24});

  final ConversationSummary c;
  final double radius;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final media = ref.watch(mediaRepositoryProvider);
    final size = radius * 2;
    final Widget image = switch (c.kind) {
      ConversationKind.direct => RemoteAvatar(
        label: c.title,
        radius: radius,
        image: media?.imageProvider(MediaBucket.avatars, c.otherAvatar),
      ),
      ConversationKind.ride => ClipRRect(
        borderRadius: BorderRadius.circular(radius * 0.5),
        child: SizedBox.square(
          dimension: size,
          child: switch (media?.imageProvider(
            MediaBucket.rideMedia,
            c.rideCover,
          )) {
            final ImageProvider img => Image(image: img, fit: BoxFit.cover),
            null => ColoredBox(
              color: theme.colorScheme.primaryContainer,
              child: Icon(
                Icons.route,
                color: theme.colorScheme.onPrimaryContainer,
              ),
            ),
          },
        ),
      ),
      ConversationKind.club => RemoteAvatar(
        label: c.title,
        radius: radius,
        image: media?.imageProvider(MediaBucket.clubMedia, c.clubLogo),
      ),
      ConversationKind.group => CircleAvatar(
        radius: radius,
        backgroundColor: theme.colorScheme.secondaryContainer,
        child: Icon(
          Icons.groups,
          color: theme.colorScheme.onSecondaryContainer,
        ),
      ),
    };
    final badge = switch (c.kind) {
      ConversationKind.ride => l10n.chatBadgeRide,
      ConversationKind.group => l10n.chatBadgeGroup,
      ConversationKind.club => l10n.chatBadgeClub,
      ConversationKind.direct => null,
    };
    if (badge == null) return image;
    return SizedBox(
      width: size + 8,
      height: size + 6,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          image,
          Positioned(
            right: 0,
            bottom: 0,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
              decoration: BoxDecoration(
                color: theme.colorScheme.primary,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: theme.colorScheme.surface,
                  width: 1.5,
                ),
              ),
              child: Text(
                badge,
                style: TextStyle(
                  fontSize: radius < 20 ? 8 : 9,
                  fontWeight: FontWeight.w800,
                  color: theme.colorScheme.onPrimary,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
