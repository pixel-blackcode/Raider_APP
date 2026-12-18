import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router/app_routes.dart';
import '../../../core/errors/app_exception.dart';
import '../../../core/errors/error_messages.dart';
import '../../../core/media/media_repository.dart';
import '../../../core/share/share_links.dart';
import '../../../core/share/share_sheet.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/widgets/async_value_view.dart';
import '../../../core/widgets/dialogs.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/info_card.dart';
import '../../../core/widgets/photo_viewer.dart';
import '../../../core/widgets/remote_avatar.dart';
import '../../../core/widgets/section_header.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../auth/data/auth_providers.dart';
import '../../community/presentation/post_feed.dart';
import '../../events/data/events_repository.dart';
import '../../events/presentation/events_ui.dart';
import '../../messages/data/messaging_providers.dart';
import '../../messages/data/messaging_repository.dart';
import '../../profile/data/profile_repository.dart';
import '../../rides/data/rides_providers.dart';
import '../../rides/presentation/widgets/ride_card.dart';
import '../data/clubs_providers.dart';
import '../data/clubs_repository.dart';
import '../data/verification_admin_repository.dart';
import '../domain/club.dart';
import '../domain/club_permissions.dart';
import 'club_form_screen.dart';
import 'widgets/club_card.dart';
import 'widgets/club_labels.dart';
import 'widgets/verified_badge.dart';

class ClubDetailScreen extends ConsumerWidget {
  const ClubDetailScreen({super.key, required this.clubId});

  final String clubId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final detail = ref.watch(clubDetailProvider(clubId));
    final value = detail.value;
    final permissions = ClubPermissions(value?.myRole);

    return Scaffold(
      appBar: AppBar(
        title: Text(value?.club.name ?? l10n.clubsTitle),
        actions: [
          if (value != null)
            Builder(
              builder: (context) => IconButton(
                key: const Key('club-share'),
                tooltip: l10n.shareAction,
                icon: const Icon(Icons.share_outlined),
                onPressed: () => shareContent(
                  context,
                  kind: ShareKind.club,
                  id: clubId,
                  message: l10n.shareClubMessage(value.club.name),
                ),
              ),
            ),
          if (value != null && permissions.canEditDetails)
            IconButton(
              key: const Key('club-edit'),
              tooltip: l10n.clubEdit,
              icon: const Icon(Icons.edit_outlined),
              onPressed: () => context.push(AppRoutes.editClub(clubId)),
            ),
          if (value != null &&
              permissions.canDeleteClub &&
              value.pendingDeletion == null)
            PopupMenuButton<String>(
              key: const Key('club-menu'),
              onSelected: (_) => _confirmDelete(context, ref, value.club),
              itemBuilder: (_) => [
                PopupMenuItem(
                  key: const Key('club-menu-delete'),
                  value: 'delete',
                  child: Text(l10n.clubDelete),
                ),
              ],
            ),
        ],
      ),
      body: AsyncValueView(
        value: detail,
        onRetry: () => ref.invalidate(clubDetailProvider(clubId)),
        data: (detail) => detail == null
            ? EmptyState(
                icon: Icons.search_off,
                title: l10n.errorClubNotFound,
                message: l10n.clubNotFoundBody,
              )
            : RefreshIndicator(
                onRefresh: () async => ref.refreshClubs(clubId),
                child: _ClubDetailBody(detail: detail),
              ),
      ),
    );
  }

  Future<void> _confirmDelete(
    BuildContext context,
    WidgetRef ref,
    Club club,
  ) async {
    final l10n = AppLocalizations.of(context);
    if (club.isVerified) {
      // D-63 : club vérifié → demande motivée, examen par l'équipe.
      final reason = await showTextPrompt(
        context,
        title: l10n.clubDeletionRequestTitle,
        label: l10n.clubDeletionReason,
        confirmLabel: l10n.clubDeletionSend,
        maxLength: 1000,
      );
      if (reason == null || !context.mounted) return;
      if (reason.trim().length < 10) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(l10n.validationTooShort(10))));
        return;
      }
      await runClubAction(
        context,
        ref,
        (repo) => repo.requestDeletion(club.id, reason),
        clubId: club.id,
        successMessage: l10n.clubDeletionSent,
      );
      return;
    }
    final confirmed = await showConfirmDialog(
      context,
      title: l10n.clubDelete,
      message: l10n.clubDeleteConfirm(club.name),
      confirmLabel: l10n.actionDelete,
    );
    if (!confirmed || !context.mounted) return;
    final ok = await runClubAction(
      context,
      ref,
      (repo) => repo.deleteClub(club.id),
    );
    if (ok && context.mounted) {
      ref.refreshClubs();
      context.go(AppRoutes.clubs);
    }
  }
}

/// Exécute une action sur les clubs, affiche l'erreur éventuelle et
/// rafraîchit les vues. Retourne `true` si l'action a réussi.
Future<bool> runClubAction(
  BuildContext context,
  WidgetRef ref,
  Future<void> Function(ClubsRepository repository) action, {
  String? clubId,
  String? successMessage,
}) async {
  final messenger = ScaffoldMessenger.of(context);
  final repository = ref.read(clubsRepositoryProvider);
  try {
    if (repository == null) {
      throw const AppException(AppException.backendUnavailable);
    }
    await action(repository);
    ref.refreshClubs(clubId);
    if (successMessage != null) {
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(successMessage)));
    }
    return true;
  } catch (error) {
    if (context.mounted) {
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(describeError(context, error))));
    }
    return false;
  }
}

class _ClubDetailBody extends ConsumerWidget {
  const _ClubDetailBody({required this.detail});

  final ClubDetail detail;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final club = detail.club;
    final permissions = ClubPermissions(detail.myRole);

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.md),
      children: [
        _ClubHeader(club: club, canEdit: permissions.canEditImages),
        const SizedBox(height: AppSpacing.md),
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    club.name,
                    key: const Key('club-detail-name'),
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  if (club.isRegroupement)
                    Text(
                      l10n.groupKindRegroupement,
                      key: const Key('club-kind-regroupement'),
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: theme.colorScheme.primary,
                      ),
                    ),
                  if (club.isVerified) ...[
                    const SizedBox(height: AppSpacing.xs),
                    const VerifiedBadge(key: Key('club-verified-badge')),
                  ],
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    '${club.city} · ${l10n.clubMemberCount(club.memberCount)}',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.xs,
          children: [
            Chip(
              avatar: Icon(
                club.isPrivate ? Icons.lock_outline : Icons.public,
                size: 18,
              ),
              label: Text(club.visibility.label(l10n)),
            ),
            Chip(label: Text(club.joinPolicy.label(l10n))),
            if (detail.myRole != null)
              Chip(
                key: const Key('club-my-role'),
                avatar: const Icon(Icons.badge_outlined, size: 18),
                label: Text(detail.myRole!.label(l10n)),
              ),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        _MembershipActions(detail: detail),
        if (club.description.isNotEmpty) ...[
          SectionHeader(title: l10n.clubFieldDescription),
          Text(club.description),
        ],
        if (club.rules.isNotEmpty) ...[
          SectionHeader(title: l10n.clubFieldRules),
          Text(club.rules),
        ],
        _ClubRidesSection(detail: detail),
        _ClubEventsSection(detail: detail),
        _ClubPostsSection(detail: detail),
        if (detail.pendingDeletion != null) _DeletionBanner(detail: detail),
        if (permissions.canReviewRequests) _AdminSection(detail: detail),
        SectionHeader(title: l10n.clubMembersTitle),
        if (detail.members.isEmpty)
          InfoCard(
            icon: Icons.lock_outline,
            message: club.isPrivate
                ? l10n.clubMembersPrivate
                : l10n.clubMembersEmpty,
          )
        else
          for (final member in detail.members)
            _MemberTile(club: club, member: member, permissions: permissions),
        const SizedBox(height: AppSpacing.xl),
      ],
    );
  }
}

class _MembershipActions extends ConsumerWidget {
  const _MembershipActions({required this.detail});

  final ClubDetail detail;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final club = detail.club;
    final permissions = ClubPermissions(detail.myRole);

    if (club.isSuspended) {
      return InfoCard(icon: Icons.block, message: l10n.errorClubSuspended);
    }

    if (permissions.isMember) {
      final chat = FilledButton.icon(
        key: const Key('club-chat'),
        onPressed: () => openClubChat(context, ref, club.id),
        icon: const Icon(Icons.forum_outlined),
        label: Text(l10n.clubChat),
      );
      if (!permissions.canLeave) return chat;
      return Row(
        children: [
          Expanded(flex: 3, child: chat),
          const SizedBox(width: AppSpacing.sm),
          Expanded(flex: 2, child: _LeaveButton(club: club)),
        ],
      );
    }
    return _JoinActions(detail: detail);
  }
}

class _LeaveButton extends ConsumerWidget {
  const _LeaveButton({required this.club});

  final Club club;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    return OutlinedButton.icon(
      key: const Key('club-leave'),
      onPressed: () async {
        final confirmed = await showConfirmDialog(
          context,
          title: l10n.clubLeave,
          message: l10n.clubLeaveConfirm(club.name),
          confirmLabel: l10n.clubLeave,
        );
        if (confirmed && context.mounted) {
          await runClubAction(
            context,
            ref,
            (repo) => repo.leaveClub(club.id),
            clubId: club.id,
          );
        }
      },
      icon: const Icon(Icons.logout),
      label: Text(l10n.clubLeave),
    );
  }
}

class _JoinActions extends ConsumerWidget {
  const _JoinActions({required this.detail});

  final ClubDetail detail;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final club = detail.club;
    final pending = detail.myPendingRequest;
    if (pending != null) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          InfoCard(
            key: const Key('club-request-pending'),
            icon: Icons.hourglass_top,
            message: l10n.clubRequestPending,
          ),
          TextButton(
            onPressed: () => runClubAction(
              context,
              ref,
              (repo) => repo.cancelJoinRequest(pending.id),
              clubId: club.id,
            ),
            child: Text(l10n.clubRequestCancel),
          ),
        ],
      );
    }

    switch (club.joinPolicy) {
      case ClubJoinPolicy.open:
        return FilledButton.icon(
          key: const Key('club-join'),
          onPressed: () => runClubAction(
            context,
            ref,
            (repo) => repo.joinClub(club.id),
            clubId: club.id,
            successMessage: l10n.clubJoined,
          ),
          icon: const Icon(Icons.group_add),
          label: Text(l10n.clubJoin),
        );
      case ClubJoinPolicy.approval:
        return FilledButton.icon(
          key: const Key('club-request'),
          onPressed: () async {
            final message = await showTextPrompt(
              context,
              title: l10n.clubRequestJoin,
              label: l10n.clubRequestMessage,
              confirmLabel: l10n.clubRequestSend,
            );
            if (message == null || !context.mounted) return;
            await runClubAction(
              context,
              ref,
              (repo) => repo.joinClub(
                club.id,
                message: message.isEmpty ? null : message,
              ),
              clubId: club.id,
              successMessage: l10n.clubRequestSent,
            );
          },
          icon: const Icon(Icons.how_to_reg_outlined),
          label: Text(l10n.clubRequestJoin),
        );
      case ClubJoinPolicy.inviteOnly:
        return InfoCard(
          key: const Key('club-invite-only'),
          icon: Icons.mail_lock_outlined,
          message: l10n.clubInviteOnlyNotice,
        );
    }
  }
}

class _AdminSection extends ConsumerWidget {
  const _AdminSection({required this.detail});

  final ClubDetail detail;

  Future<void> _invite(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final username = await showTextPrompt(
      context,
      title: l10n.clubInvite,
      label: l10n.fieldUsername,
      confirmLabel: l10n.clubInviteSend,
      maxLength: 30,
      prefix: '@',
    );
    if (username == null || username.isEmpty || !context.mounted) return;
    final profiles = ref.read(profileRepositoryProvider);
    try {
      final profile = await profiles?.findByUsername(username);
      if (profile == null) {
        messenger
          ..hideCurrentSnackBar()
          ..showSnackBar(SnackBar(content: Text(l10n.errorUserNotFound)));
        return;
      }
      if (!context.mounted) return;
      await runClubAction(
        context,
        ref,
        (repo) => repo.invite(detail.club.id, profile.id),
        clubId: detail.club.id,
        successMessage: l10n.clubInviteSent(profile.displayName),
      );
    } catch (error) {
      if (context.mounted) {
        messenger
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(content: Text(describeError(context, error))),
          );
      }
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final club = detail.club;
    final permissions = ClubPermissions(detail.myRole);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionHeader(title: l10n.clubAdminTitle),
        OutlinedButton.icon(
          key: const Key('club-invite'),
          onPressed: () => _invite(context, ref),
          icon: const Icon(Icons.person_add_alt),
          label: Text(l10n.clubInvite),
        ),
        const SizedBox(height: AppSpacing.sm),
        if (detail.pendingRequests.isEmpty)
          InfoCard(icon: Icons.inbox_outlined, message: l10n.clubRequestsNone)
        else
          for (final request in detail.pendingRequests)
            Card(
              key: Key('club-request-${request.id}'),
              margin: const EdgeInsets.only(bottom: AppSpacing.sm),
              child: ListTile(
                title: Text(request.displayName),
                subtitle: Text(
                  [
                    '@${request.username}',
                    if (request.message != null) '« ${request.message} »',
                  ].join('\n'),
                ),
                isThreeLine: request.message != null,
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      tooltip: l10n.actionDecline,
                      icon: const Icon(Icons.close),
                      onPressed: () => runClubAction(
                        context,
                        ref,
                        (repo) =>
                            repo.decideJoinRequest(request.id, approve: false),
                        clubId: club.id,
                      ),
                    ),
                    IconButton(
                      key: Key('club-request-approve-${request.id}'),
                      tooltip: l10n.actionAccept,
                      icon: const Icon(Icons.check),
                      onPressed: () => runClubAction(
                        context,
                        ref,
                        (repo) =>
                            repo.decideJoinRequest(request.id, approve: true),
                        clubId: club.id,
                      ),
                    ),
                  ],
                ),
              ),
            ),
        if (permissions.canManageBans) _BansTile(clubId: club.id),
        if (permissions.canRequestVerification &&
            (!club.isVerified || club.canRenewVerification))
          _VerificationTile(detail: detail),
        _AdminVerificationTile(club: club),
      ],
    );
  }
}

class _VerificationTile extends ConsumerWidget {
  const _VerificationTile({required this.detail});

  final ClubDetail detail;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final request = detail.verificationRequest;

    if (request?.status == VerificationStatus.pending) {
      return InfoCard(
        key: const Key('club-verification-pending'),
        icon: Icons.hourglass_top,
        message: l10n.clubVerificationPending,
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (request?.status == VerificationStatus.rejected)
          InfoCard(
            icon: Icons.info_outline,
            message: [
              l10n.clubVerificationRejected,
              if (request?.reviewNote != null) request!.reviewNote!,
            ].join('\n'),
          ),
        const SizedBox(height: AppSpacing.sm),
        if (detail.club.canRenewVerification)
          InfoCard(
            icon: Icons.event_repeat,
            message: l10n.verificationExpiresOn(
              _day(detail.club.verifiedUntil!),
            ),
          ),
        OutlinedButton.icon(
          key: const Key('club-request-verification'),
          onPressed: () =>
              context.push(AppRoutes.clubVerification(detail.club.id)),
          icon: const Icon(Icons.verified_outlined),
          label: Text(
            detail.club.canRenewVerification
                ? l10n.verificationRenew
                : l10n.clubVerificationRequest,
          ),
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          l10n.clubVerificationHelp,
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }
}

class _MemberTile extends ConsumerWidget {
  const _MemberTile({
    required this.club,
    required this.member,
    required this.permissions,
  });

  final Club club;
  final ClubMember member;
  final ClubPermissions permissions;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final isMe = ref.watch(currentUserIdProvider) == member.userId;
    final roles = isMe
        ? const <ClubRole>[]
        : permissions.assignableRoles(member);
    final canRemove = !isMe && permissions.canRemove(member);
    final canBan = !isMe && permissions.canBan(member);
    final canTransfer = !isMe && permissions.role == ClubRole.owner;
    final hasActions = roles.isNotEmpty || canRemove || canBan || canTransfer;

    final hidden = member.displayName.isEmpty;
    return ListTile(
      key: Key('club-member-${member.userId}'),
      contentPadding: EdgeInsets.zero,
      leading: RemoteAvatar(
        label: member.displayName,
        image: ref
            .watch(mediaRepositoryProvider)
            ?.imageProvider(MediaBucket.avatars, member.avatarPath),
      ),
      title: Text(hidden ? l10n.profileHidden : member.displayName),
      subtitle: Text(
        hidden
            ? member.role.label(l10n)
            : '@${member.username} · ${member.role.label(l10n)}',
      ),
      trailing: !hasActions
          ? null
          : PopupMenuButton<String>(
              key: Key('club-member-menu-${member.userId}'),
              onSelected: (action) =>
                  _onAction(context, ref, action, roles: roles),
              itemBuilder: (_) => [
                for (final role in roles)
                  PopupMenuItem(
                    value: 'role:${role.dbValue}',
                    child: Text(l10n.clubSetRole(role.label(l10n))),
                  ),
                if (canTransfer)
                  PopupMenuItem(
                    value: 'transfer',
                    child: Text(l10n.clubTransferOwnership),
                  ),
                if (canRemove)
                  PopupMenuItem(
                    value: 'remove',
                    child: Text(l10n.clubRemoveMember),
                  ),
                if (canBan)
                  PopupMenuItem(
                    key: Key('club-member-ban-${member.userId}'),
                    value: 'ban',
                    child: Text(
                      l10n.clubBanMember,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.error,
                      ),
                    ),
                  ),
              ],
            ),
    );
  }

  Future<void> _onAction(
    BuildContext context,
    WidgetRef ref,
    String action, {
    required List<ClubRole> roles,
  }) async {
    final l10n = AppLocalizations.of(context);
    if (action.startsWith('role:')) {
      final role = ClubRole.parse(action.substring(5));
      await runClubAction(
        context,
        ref,
        (repo) => repo.setMemberRole(club.id, member.userId, role),
        clubId: club.id,
      );
    } else if (action == 'remove') {
      final confirmed = await showConfirmDialog(
        context,
        title: l10n.clubRemoveMember,
        message: l10n.clubRemoveConfirm(member.displayName),
        confirmLabel: l10n.clubRemoveMember,
      );
      if (confirmed && context.mounted) {
        await runClubAction(
          context,
          ref,
          (repo) => repo.removeMember(club.id, member.userId),
          clubId: club.id,
        );
      }
    } else if (action == 'ban') {
      final reason = await showTextPrompt(
        context,
        title: l10n.clubBanTitle(member.displayName),
        label: l10n.clubBanReason,
        confirmLabel: l10n.clubBanConfirm,
      );
      if (reason == null || !context.mounted) return;
      await runClubAction(
        context,
        ref,
        (repo) => repo.banMember(
          club.id,
          member.userId,
          reason: reason.trim().isEmpty ? null : reason.trim(),
        ),
        clubId: club.id,
        successMessage: l10n.clubBanDone(member.displayName),
      );
    } else if (action == 'transfer') {
      final confirmed = await showConfirmDialog(
        context,
        title: l10n.clubTransferOwnership,
        message: l10n.clubTransferConfirm(member.displayName),
        confirmLabel: l10n.clubTransferOwnership,
      );
      if (confirmed && context.mounted) {
        await runClubAction(
          context,
          ref,
          (repo) => repo.transferOwnership(club.id, member.userId),
          clubId: club.id,
        );
      }
    }
  }
}

/// Événements moto du club (organisés ou co-organisés). Création réservée
/// aux responsables d'un club ou regroupement vérifié (D-56).
class _ClubEventsSection extends ConsumerWidget {
  const _ClubEventsSection({required this.detail});

  final ClubDetail detail;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final canCreate =
        ClubPermissions(detail.myRole).canRequestVerification &&
        detail.club.isVerified;
    final events =
        ref.watch(upcomingEventsProvider(detail.club.id)).value ?? const [];
    if (events.isEmpty && !canCreate) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionHeader(title: l10n.eventsTitle),
        for (final e in events)
          EventCard(event: e, onTap: () => context.push(AppRoutes.event(e.id))),
        if (canCreate)
          OutlinedButton.icon(
            key: const Key('club-create-event'),
            onPressed: () => context.push(AppRoutes.newEvent(detail.club.id)),
            icon: const Icon(Icons.celebration_outlined),
            label: Text(l10n.eventCreate),
          ),
      ],
    );
  }
}

/// Balades à venir du club, et création réservée aux owner / admin.
class _ClubRidesSection extends ConsumerWidget {
  const _ClubRidesSection({required this.detail});

  final ClubDetail detail;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final permissions = ClubPermissions(detail.myRole);
    final rides =
        ref.watch(clubRidesProvider(detail.club.id)).value ?? const [];
    if (rides.isEmpty && !permissions.canEditDetails) {
      return const SizedBox.shrink();
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionHeader(title: l10n.clubRidesTitle),
        if (rides.isEmpty)
          InfoCard(icon: Icons.route_outlined, message: l10n.clubRidesEmpty)
        else
          for (final ride in rides)
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.sm),
              child: RideCard(
                ride: ride,
                onTap: () => context.push(AppRoutes.ride(ride.id)),
              ),
            ),
        if (permissions.canEditDetails)
          OutlinedButton.icon(
            key: const Key('club-organize-ride'),
            onPressed: () =>
                context.push(AppRoutes.newRide(clubId: detail.club.id)),
            icon: const Icon(Icons.add_road),
            label: Text(l10n.clubOrganizeRide),
          ),
      ],
    );
  }
}

/// Espace de publication du club : publications des membres et bouton
/// « Publier dans le club » réservé aux membres.
class _ClubPostsSection extends ConsumerWidget {
  const _ClubPostsSection({required this.detail});

  final ClubDetail detail;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final isMember = ClubPermissions(detail.myRole).isMember;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionHeader(title: l10n.clubPostsTitle),
        if (isMember)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.sm),
            child: _ClubComposerCard(clubId: detail.club.id),
          ),
        PostFeed(
          query: (clubId: detail.club.id, authorId: null),
          emptyMessage: l10n.clubPostsEmpty,
        ),
      ],
    );
  }
}

String _day(DateTime d) {
  final l = d.toLocal();
  String two(int v) => v.toString().padLeft(2, '0');
  return '${two(l.day)}/${two(l.month)}/${l.year}';
}

/// Équipe Rider Group : date de fin du badge et retrait (litige, erreur).
class _AdminVerificationTile extends ConsumerWidget {
  const _AdminVerificationTile({required this.club});

  final Club club;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final isAdmin = ref.watch(amIPlatformAdminProvider).value ?? false;
    if (!isAdmin || !club.isVerified) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.sm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (club.verifiedUntil != null)
            Text(l10n.verificationValidUntil(_day(club.verifiedUntil!))),
          OutlinedButton.icon(
            key: const Key('club-revoke-verification'),
            onPressed: () async {
              final note = await showTextPrompt(
                context,
                title: l10n.verificationRevoke,
                label: l10n.verificationNote,
                confirmLabel: l10n.verificationRevoke,
                maxLength: 1000,
              );
              if (note == null || !context.mounted) return;
              try {
                await ref
                    .read(verificationAdminRepositoryProvider)!
                    .revoke(club.id, note: note.isEmpty ? null : note);
                ref.invalidate(clubDetailProvider(club.id));
              } catch (error) {
                if (context.mounted) {
                  ScaffoldMessenger.of(context)
                    ..hideCurrentSnackBar()
                    ..showSnackBar(
                      SnackBar(content: Text(describeError(context, error))),
                    );
                }
              }
            },
            icon: const Icon(Icons.remove_moderator_outlined),
            label: Text(l10n.verificationRevoke),
          ),
        ],
      ),
    );
  }
}

/// Suppression demandée (club vérifié) : raison, date de suppression
/// automatique, annulation par le propriétaire.
class _DeletionBanner extends ConsumerWidget {
  const _DeletionBanner({required this.detail});

  final ClubDetail detail;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final d = detail.pendingDeletion!;
    final m = MaterialLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.md),
      child: Card(
        key: const Key('club-deletion-pending'),
        color: theme.colorScheme.errorContainer,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                l10n.clubDeletionPendingTitle,
                style: theme.textTheme.titleMedium?.copyWith(
                  color: theme.colorScheme.onErrorContainer,
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                l10n.clubDeletionPendingBody(
                  m.formatMediumDate(d.dueAt.toLocal()),
                ),
                style: TextStyle(color: theme.colorScheme.onErrorContainer),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                '« ${d.reason} »',
                style: TextStyle(color: theme.colorScheme.onErrorContainer),
              ),
              if (detail.myRole == ClubRole.owner) ...[
                const SizedBox(height: AppSpacing.sm),
                OutlinedButton(
                  key: const Key('club-deletion-cancel'),
                  onPressed: () => runClubAction(
                    context,
                    ref,
                    (repo) => repo.cancelDeletion(detail.club.id),
                    clubId: detail.club.id,
                    successMessage: l10n.clubDeletionCancelled,
                  ),
                  child: Text(l10n.clubDeletionCancel),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Ouvre (ou crée) la conversation du club et l'affiche.
Future<void> openClubChat(
  BuildContext context,
  WidgetRef ref,
  String clubId,
) async {
  final messenger = ScaffoldMessenger.of(context);
  try {
    final repo = ref.read(messagingRepositoryProvider);
    if (repo == null) {
      throw const AppException(AppException.backendUnavailable);
    }
    final id = await repo.openClub(clubId);
    ref.invalidate(inboxProvider);
    if (context.mounted) await context.push(AppRoutes.chat(id));
  } catch (error) {
    if (context.mounted) {
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(describeError(context, error))));
    }
  }
}

/// Couverture (pleine largeur) et logo du club. Toucher une image l'ouvre
/// en grand ; le propriétaire et les administrateurs la changent avec le
/// bouton appareil photo.
class _ClubHeader extends ConsumerStatefulWidget {
  const _ClubHeader({required this.club, required this.canEdit});

  final Club club;
  final bool canEdit;

  @override
  ConsumerState<_ClubHeader> createState() => _ClubHeaderState();
}

class _ClubHeaderState extends ConsumerState<_ClubHeader> {
  ClubImageKind? _busy;

  Future<void> _change(ClubImageKind kind) async {
    setState(() => _busy = kind);
    try {
      await changeClubImage(context, ref, widget.club, kind);
    } finally {
      if (mounted) setState(() => _busy = null);
    }
  }

  Widget _cameraButton(Key key, ClubImageKind kind, String tooltip) {
    final scheme = Theme.of(context).colorScheme;
    return Material(
      color: scheme.primary,
      shape: CircleBorder(side: BorderSide(color: scheme.surface, width: 2)),
      elevation: 2,
      child: InkWell(
        key: key,
        customBorder: const CircleBorder(),
        onTap: _busy == null ? () => _change(kind) : null,
        child: Tooltip(
          message: tooltip,
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: _busy == kind
                ? SizedBox.square(
                    dimension: 18,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: scheme.onPrimary,
                    ),
                  )
                : Icon(Icons.photo_camera, size: 18, color: scheme.onPrimary),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final media = ref.watch(mediaRepositoryProvider);
    final club = widget.club;
    final cover = media?.imageProvider(MediaBucket.clubMedia, club.coverPath);
    final logo = media?.imageProvider(MediaBucket.clubMedia, club.logoPath);
    const logoRadius = 42.0;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: logoRadius),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: AspectRatio(
              aspectRatio: 16 / 7,
              child: GestureDetector(
                key: const Key('club-cover-tap'),
                onTap: cover == null
                    ? null
                    : () => openPhotoViewer(context, images: [cover]),
                child: cover == null
                    ? DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [scheme.primary, scheme.tertiary],
                          ),
                        ),
                        child: Center(
                          child: Icon(
                            club.isRegroupement
                                ? Icons.diversity_3
                                : Icons.two_wheeler,
                            size: 56,
                            color: scheme.onPrimary.withValues(alpha: 0.5),
                          ),
                        ),
                      )
                    : Image(
                        key: const Key('club-cover'),
                        image: cover,
                        fit: BoxFit.cover,
                        errorBuilder: (_, _, _) =>
                            ColoredBox(color: scheme.surfaceContainerHighest),
                      ),
              ),
            ),
          ),
        ),
        if (widget.canEdit)
          Positioned(
            top: AppSpacing.sm,
            right: AppSpacing.sm,
            child: _cameraButton(
              const Key('club-change-cover'),
              ClubImageKind.cover,
              l10n.clubCoverChange,
            ),
          ),
        Positioned(
          left: AppSpacing.md,
          bottom: 0,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              GestureDetector(
                key: const Key('club-logo-tap'),
                onTap: logo == null
                    ? null
                    : () => openPhotoViewer(context, images: [logo]),
                child: Container(
                  padding: const EdgeInsets.all(3),
                  decoration: BoxDecoration(
                    color: scheme.surface,
                    shape: BoxShape.circle,
                    boxShadow: const [
                      BoxShadow(blurRadius: 8, color: Colors.black26),
                    ],
                  ),
                  child: ClubAvatar(club: club, radius: logoRadius),
                ),
              ),
              if (widget.canEdit)
                Positioned(
                  right: -4,
                  bottom: -2,
                  child: _cameraButton(
                    const Key('club-change-logo'),
                    ClubImageKind.logo,
                    l10n.clubLogoChange,
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

/// « Publier dans le club » : carte bien visible façon champ de saisie.
class _ClubComposerCard extends ConsumerWidget {
  const _ClubComposerCard({required this.clubId});

  final String clubId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    void open() => context.push(AppRoutes.newPost(clubId: clubId));
    return Card(
      key: const Key('club-new-post'),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: open,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Row(
            children: [
              CircleAvatar(
                backgroundColor: scheme.primary,
                child: Icon(Icons.edit, color: scheme.onPrimary),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: scheme.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Text(
                    l10n.clubNewPostHint,
                    style: TextStyle(color: scheme.onSurfaceVariant),
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              FilledButton(onPressed: open, child: Text(l10n.clubNewPostShort)),
            ],
          ),
        ),
      ),
    );
  }
}

/// Motards bannis : liste et levée du bannissement (responsables).
class _BansTile extends ConsumerWidget {
  const _BansTile({required this.clubId});

  final String clubId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final bans = ref.watch(clubBansProvider(clubId)).value ?? const [];
    final media = ref.watch(mediaRepositoryProvider);
    return Card(
      key: const Key('club-bans'),
      margin: const EdgeInsets.only(top: AppSpacing.sm),
      child: ExpansionTile(
        leading: const Icon(Icons.block),
        title: Text(l10n.clubBansTitle(bans.length)),
        subtitle: Text(l10n.clubBansHelp),
        children: [
          if (bans.isEmpty)
            Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Text(l10n.clubBansEmpty),
            ),
          for (final b in bans)
            ListTile(
              key: Key('club-ban-${b.userId}'),
              leading: RemoteAvatar(
                label: b.displayName,
                image: media?.imageProvider(MediaBucket.avatars, b.avatarPath),
              ),
              title: Text(b.displayName),
              subtitle: Text(
                [
                  '@${b.username}',
                  if (b.reason != null) '« ${b.reason} »',
                ].join(' · '),
              ),
              trailing: TextButton(
                key: Key('club-unban-${b.userId}'),
                onPressed: () => runClubAction(
                  context,
                  ref,
                  (repo) => repo.unbanMember(clubId, b.userId),
                  clubId: clubId,
                  successMessage: l10n.clubUnbanDone(b.displayName),
                ),
                child: Text(l10n.clubUnban),
              ),
            ),
        ],
      ),
    );
  }
}
