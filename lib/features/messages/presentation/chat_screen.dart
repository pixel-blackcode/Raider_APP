import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router/app_routes.dart';
import '../../../core/errors/error_messages.dart';
import '../../../core/media/media_repository.dart';
import '../../../core/media/photo_picker.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/widgets/dialogs.dart';
import '../../../core/widgets/photo_viewer.dart';
import '../../../core/widgets/remote_avatar.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../auth/data/auth_providers.dart';
import '../../community/domain/community.dart';
import '../../community/presentation/community_ui.dart';
import '../data/chat_wallpaper.dart';
import '../data/messaging_providers.dart';
import '../data/messaging_repository.dart';
import '../domain/messaging.dart';
import 'conversation_avatar.dart';

/// Une conversation. Un message n'est affiché « envoyé » qu'après réponse
/// du serveur ; un échec reste visible avec « Réessayer ».
class ChatScreen extends ConsumerStatefulWidget {
  const ChatScreen({super.key, required this.conversationId, this.initialText});

  final String conversationId;

  /// Brouillon proposé (ex. « À propos de votre annonce… »), jamais envoyé
  /// sans action du motard.
  final String? initialText;

  @override
  ConsumerState<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends ConsumerState<ChatScreen> {
  late final _text = TextEditingController(text: widget.initialText);
  int _seen = -1;
  var _uploading = false;
  var _hasText = false;

  @override
  void initState() {
    super.initState();
    _hasText = _text.text.trim().isNotEmpty;
    _text.addListener(() {
      final has = _text.text.trim().isNotEmpty;
      if (has != _hasText) setState(() => _hasText = has);
    });
  }

  /// Photo (avec le texte saisi comme légende) : envoyée dans le stockage de
  /// la conversation, puis comme message.
  Future<void> _sendPhoto() async {
    final media = ref.read(mediaRepositoryProvider);
    if (media == null || _uploading) return;
    try {
      final image = await ref
          .read(photoPickerProvider)
          .pick(maxDimension: 1600);
      if (image == null) return;
      setState(() => _uploading = true);
      final path = await media.upload(
        MediaBucket.messageMedia,
        folder: widget.conversationId,
        baseName: 'photo',
        image: image,
      );
      final caption = _text.text.trim();
      _text.clear();
      await ref
          .read(chatOutboxProvider.notifier)
          .send(
            widget.conversationId,
            caption,
            mediaPath: path,
            preview: image.bytes,
          );
    } catch (error) {
      if (mounted) showSnack(context, describeError(context, error));
    } finally {
      if (mounted) setState(() => _uploading = false);
    }
  }

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  Future<void> _markRead() async {
    try {
      await ref
          .read(messagingRepositoryProvider)
          ?.markRead(widget.conversationId);
      ref.invalidate(inboxProvider);
    } catch (_) {}
  }

  Future<void> _send() async {
    final body = _text.text.trim();
    if (body.isEmpty) return;
    _text.clear();
    await ref
        .read(chatOutboxProvider.notifier)
        .send(widget.conversationId, body);
  }

  Future<void> _pickWallpaper() async {
    final l10n = AppLocalizations.of(context);
    final ctrl = ref.read(chatWallpaperProvider.notifier);
    final choice = await showModalBottomSheet<Object>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                l10n.chatWallpaper,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              Text(l10n.chatWallpaperHelp),
              const SizedBox(height: AppSpacing.md),
              Wrap(
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.sm,
                children: [
                  for (final p in ChatWallpaperPreset.values)
                    InkWell(
                      key: Key('wallpaper-${p.name}'),
                      borderRadius: BorderRadius.circular(16),
                      onTap: () => Navigator.pop(context, p),
                      child: Container(
                        width: 72,
                        height: 96,
                        decoration:
                            (p.decoration() as BoxDecoration?)?.copyWith(
                              borderRadius: BorderRadius.circular(16),
                            ) ??
                            BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: Theme.of(context).colorScheme.outline,
                              ),
                            ),
                        child: p == ChatWallpaperPreset.none
                            ? const Icon(Icons.block)
                            : null,
                      ),
                    ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              OutlinedButton.icon(
                key: const Key('wallpaper-photo'),
                onPressed: () => Navigator.pop(context, 'photo'),
                icon: const Icon(Icons.photo_library_outlined),
                label: Text(l10n.chatWallpaperPhoto),
              ),
            ],
          ),
        ),
      ),
    );
    if (choice is ChatWallpaperPreset) {
      await ctrl.set(widget.conversationId, PresetWallpaper(choice));
    } else if (choice == 'photo') {
      try {
        final image = await ref
            .read(photoPickerProvider)
            .pick(maxDimension: 1080);
        if (image == null) return;
        await ctrl.set(widget.conversationId, PhotoWallpaper(image.bytes));
      } catch (error) {
        if (mounted) showSnack(context, describeError(context, error));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final me = ref.watch(currentUserIdProvider);
    ConversationSummary? summary;
    for (final c
        in ref.watch(inboxProvider).value ?? const <ConversationSummary>[]) {
      if (c.id == widget.conversationId) summary = c;
    }
    final server =
        ref.watch(conversationMessagesProvider(widget.conversationId)).value ??
        const <ChatMessage>[];
    final outbox = ref
        .watch(chatOutboxProvider)
        .values
        .where((m) => m.conversationId == widget.conversationId)
        .toList();
    final serverRefs = {for (final m in server) m.clientRef};

    // Messages du serveur + envois en cours / échoués + envoyés pas encore
    // reçus par le flux temps réel.
    final items = <_Item>[
      for (final m in server) _Item.server(m),
      for (final o in outbox)
        if (!serverRefs.contains(o.clientRef))
          o.state == OutgoingState.sent && o.message != null
              ? _Item.server(o.message!)
              : _Item.outgoing(o),
    ]..sort((a, b) => a.at.compareTo(b.at));

    if (server.length != _seen) {
      _seen = server.length;
      WidgetsBinding.instance.addPostFrameCallback((_) => _markRead());
    }

    final kind = summary?.kind;
    final showNames = kind != ConversationKind.direct;
    final blocked = summary?.blocked ?? false;

    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        title: InkWell(
          key: const Key('chat-header'),
          borderRadius: BorderRadius.circular(12),
          onTap: summary == null
              ? null
              : switch (summary.kind) {
                  ConversationKind.direct when summary.otherUserId != null =>
                    () => context.push(AppRoutes.rider(summary!.otherUserId!)),
                  ConversationKind.ride when summary.rideId != null =>
                    () => context.push(AppRoutes.ride(summary!.rideId!)),
                  ConversationKind.club when summary.clubId != null =>
                    () => context.push(AppRoutes.club(summary!.clubId!)),
                  _ => null,
                },
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Row(
              children: [
                if (summary != null) ...[
                  ConversationAvatar(c: summary, radius: 18),
                  const SizedBox(width: AppSpacing.sm),
                ],
                Expanded(
                  child: Text(
                    (summary?.title.isNotEmpty ?? false)
                        ? summary!.title
                        : l10n.chatTitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        ),
        actions: [
          if (summary != null)
            PopupMenuButton<String>(
              key: const Key('chat-menu'),
              onSelected: (a) async {
                switch (a) {
                  case 'wallpaper':
                    await _pickWallpaper();
                  case 'profile':
                    await context.push(AppRoutes.rider(summary!.otherUserId!));
                  case 'ride':
                    await context.push(AppRoutes.ride(summary!.rideId!));
                  case 'club':
                    await context.push(AppRoutes.club(summary!.clubId!));
                  case 'leave':
                    final ok = await showConfirmDialog(
                      context,
                      title: l10n.chatLeaveTitle,
                      message: l10n.chatLeaveBody,
                      confirmLabel: l10n.chatLeave,
                    );
                    if (!ok || me == null) return;
                    try {
                      await ref
                          .read(messagingRepositoryProvider)!
                          .removeMember(widget.conversationId, me);
                      ref.invalidate(inboxProvider);
                      if (context.mounted) context.pop();
                    } catch (error) {
                      if (context.mounted) {
                        showSnack(context, describeError(context, error));
                      }
                    }
                }
              },
              itemBuilder: (_) => [
                PopupMenuItem(
                  key: const Key('chat-wallpaper-menu'),
                  value: 'wallpaper',
                  child: Text(l10n.chatWallpaper),
                ),
                if (summary!.kind == ConversationKind.direct &&
                    summary.otherUserId != null)
                  PopupMenuItem(
                    value: 'profile',
                    child: Text(l10n.chatSeeProfile),
                  ),
                if (summary.kind == ConversationKind.ride)
                  PopupMenuItem(value: 'ride', child: Text(l10n.chatSeeRide)),
                if (summary.kind == ConversationKind.club &&
                    summary.clubId != null)
                  PopupMenuItem(value: 'club', child: Text(l10n.chatSeeClub)),
                if (summary.kind == ConversationKind.group)
                  PopupMenuItem(
                    key: const Key('chat-leave'),
                    value: 'leave',
                    child: Text(l10n.chatLeave),
                  ),
              ],
            ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ChatWallpaperBackground(
              conversationId: widget.conversationId,
              child: items.isEmpty
                  ? Center(child: Text(l10n.chatNoMessages))
                  : ListView.builder(
                      reverse: true,
                      padding: const EdgeInsets.all(AppSpacing.sm),
                      itemCount: items.length,
                      itemBuilder: (context, i) {
                        final item = items[items.length - 1 - i];
                        return _Bubble(
                          item: item,
                          mine: item.isOutgoing || item.message?.senderId == me,
                          showName: showNames,
                        );
                      },
                    ),
            ),
          ),
          if (blocked)
            Container(
              key: const Key('chat-blocked'),
              width: double.infinity,
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Text(l10n.chatBlockedNotice, textAlign: TextAlign.center),
            )
          else
            SafeArea(
              top: false,
              child: _Composer(
                controller: _text,
                uploading: _uploading,
                hasText: _hasText,
                onSend: _send,
                onPhoto: _sendPhoto,
              ),
            ),
        ],
      ),
    );
  }
}

class _Item {
  _Item.server(ChatMessage this.message) : outgoing = null;
  _Item.outgoing(OutgoingMessage this.outgoing) : message = null;

  final ChatMessage? message;
  final OutgoingMessage? outgoing;

  bool get isOutgoing => outgoing != null;
  DateTime get at => message?.createdAt ?? outgoing!.createdAt;
}

class _Bubble extends ConsumerWidget {
  const _Bubble({
    required this.item,
    required this.mine,
    required this.showName,
  });

  final _Item item;
  final bool mine;
  final bool showName;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final colors = theme.extension<RiderColors>()!;
    final m = item.message;
    final o = item.outgoing;
    final failed = o?.state == OutgoingState.failed;
    final bg = failed
        ? colors.sos.withValues(alpha: 0.12)
        : mine
        ? theme.colorScheme.primary
        : theme.colorScheme.surfaceContainerHighest;
    final fg = failed
        ? theme.colorScheme.onSurface
        : mine
        ? theme.colorScheme.onPrimary
        : theme.colorScheme.onSurface;

    String text;
    FontStyle? style;
    if (m != null && m.deleted) {
      text = l10n.chatDeleted;
      style = FontStyle.italic;
    } else if (m != null && m.hidden) {
      text = l10n.chatHiddenNotice;
      style = FontStyle.italic;
    } else {
      text = m?.body ?? o!.body;
    }
    final media = ref.watch(mediaRepositoryProvider);
    final hasPhoto =
        !(m?.deleted ?? false) &&
        !(m?.hidden ?? false) &&
        ((m?.mediaPath ?? o?.mediaPath) != null);
    final ImageProvider? photo = !hasPhoto
        ? null
        : o?.preview != null
        ? MemoryImage(o!.preview!)
        : media?.imageProvider(
            MediaBucket.messageMedia,
            m?.mediaPath ?? o?.mediaPath,
          );

    String time(DateTime t) {
      final l = t.toLocal();
      return '${l.hour.toString().padLeft(2, '0')}:'
          '${l.minute.toString().padLeft(2, '0')}';
    }

    Future<void> longPress() async {
      if (m == null || m.deleted) return;
      if (mine) {
        final ok = await showConfirmDialog(
          context,
          title: l10n.chatDeleteTitle,
          message: l10n.chatDeleteBody,
          confirmLabel: l10n.actionDelete,
        );
        if (!ok) return;
        try {
          final file = await ref
              .read(messagingRepositoryProvider)!
              .deleteMessage(m.id);
          if (file != null) {
            await ref.read(mediaRepositoryProvider)?.remove(
              MediaBucket.messageMedia,
              [file],
            );
          }
        } catch (error) {
          if (context.mounted) {
            showSnack(context, describeError(context, error));
          }
        }
      } else {
        await showReportDialog(context, ref, ReportTarget.message, m.id);
      }
    }

    final bubble = GestureDetector(
      key: Key(m != null ? 'msg-${m.id}' : 'msg-out-${o!.clientRef}'),
      onLongPress: longPress,
      onTap: failed
          ? () => ref.read(chatOutboxProvider.notifier).retry(o!.clientRef)
          : null,
      child: Container(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.sizeOf(context).width * 0.78,
        ),
        margin: const EdgeInsets.symmetric(vertical: 3),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: bg,
          border: failed ? Border.all(color: colors.sos, width: 1.5) : null,
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(18),
            topRight: const Radius.circular(18),
            bottomLeft: Radius.circular(mine ? 18 : 4),
            bottomRight: Radius.circular(mine ? 4 : 18),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            if (showName && !mine && m?.senderName != null)
              Text(
                m!.senderName!,
                style: theme.textTheme.labelLarge?.copyWith(
                  color: theme.colorScheme.primary,
                  fontWeight: FontWeight.w800,
                ),
              ),
            if (photo != null)
              Padding(
                padding: EdgeInsets.only(bottom: text.isEmpty ? 0 : 6),
                child: GestureDetector(
                  key: Key('msg-photo-${m?.id ?? o!.clientRef}'),
                  onTap: () => openPhotoViewer(context, images: [photo]),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(
                        maxHeight: 280,
                        minWidth: 160,
                      ),
                      child: Image(image: photo, fit: BoxFit.cover),
                    ),
                  ),
                ),
              ),
            if (text.isNotEmpty)
              Text(
                text,
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: fg,
                  fontStyle: style,
                ),
              ),
            const SizedBox(height: 2),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (o != null && o.state == OutgoingState.sending) ...[
                  Icon(Icons.schedule, size: 14, color: fg),
                  const SizedBox(width: 4),
                  Text(
                    l10n.chatSending,
                    key: Key('msg-sending-${o.clientRef}'),
                    style: TextStyle(fontSize: 12, color: fg),
                  ),
                ] else if (failed) ...[
                  Icon(Icons.error_outline, size: 14, color: colors.sos),
                  const SizedBox(width: 4),
                  Text(
                    l10n.chatFailed,
                    key: Key('msg-failed-${o!.clientRef}'),
                    style: TextStyle(
                      fontSize: 12,
                      color: colors.sos,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ] else
                  Text(
                    time(item.at),
                    style: TextStyle(
                      fontSize: 12,
                      color: fg.withValues(alpha: 0.8),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
    final sender = (showName && !mine) ? m : null;
    return Align(
      alignment: mine ? Alignment.centerRight : Alignment.centerLeft,
      child: sender?.senderId != null
          ? Row(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                GestureDetector(
                  onTap: () => context.push(AppRoutes.rider(sender.senderId!)),
                  child: RemoteAvatar(
                    label: sender!.senderName ?? '?',
                    radius: 14,
                    image: media?.imageProvider(
                      MediaBucket.avatars,
                      sender.senderAvatar,
                    ),
                  ),
                ),
                const SizedBox(width: 6),
                Flexible(child: bubble),
              ],
            )
          : bubble,
    );
  }
}

/// Barre de saisie souple : champ arrondi qui grandit avec le texte,
/// bouton photo, bouton d'envoi qui n'apparaît qu'avec du texte.
class _Composer extends StatelessWidget {
  const _Composer({
    required this.controller,
    required this.uploading,
    required this.hasText,
    required this.onSend,
    required this.onPhoto,
  });

  final TextEditingController controller;
  final bool uploading;
  final bool hasText;
  final VoidCallback onSend;
  final VoidCallback onPhoto;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.sm,
        AppSpacing.xs,
        AppSpacing.sm,
        AppSpacing.sm,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: scheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(26),
              ),
              padding: const EdgeInsets.only(left: 4, right: 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  IconButton(
                    key: const Key('chat-photo'),
                    tooltip: l10n.chatAddPhoto,
                    onPressed: uploading ? null : onPhoto,
                    icon: uploading
                        ? const SizedBox.square(
                            dimension: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : Icon(
                            Icons.photo_camera_outlined,
                            color: scheme.onSurfaceVariant,
                          ),
                  ),
                  Expanded(
                    child: TextField(
                      key: const Key('chat-field'),
                      controller: controller,
                      minLines: 1,
                      maxLines: 6,
                      maxLength: 2000,
                      textCapitalization: TextCapitalization.sentences,
                      keyboardType: TextInputType.multiline,
                      style: theme.textTheme.bodyLarge,
                      decoration: InputDecoration(
                        hintText: uploading
                            ? l10n.chatPhotoSending
                            : l10n.chatHint,
                        counterText: '',
                        isCollapsed: true,
                        filled: false,
                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 14,
                        ),
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.xs),
          AnimatedScale(
            scale: hasText ? 1 : 0.85,
            duration: const Duration(milliseconds: 150),
            child: IconButton.filled(
              key: const Key('chat-send'),
              tooltip: l10n.chatSend,
              iconSize: 24,
              constraints: const BoxConstraints(minWidth: 50, minHeight: 50),
              style: IconButton.styleFrom(
                backgroundColor: hasText
                    ? scheme.primary
                    : scheme.surfaceContainerHighest,
                foregroundColor: hasText
                    ? scheme.onPrimary
                    : scheme.onSurfaceVariant,
              ),
              onPressed: onSend,
              icon: const Icon(Icons.send_rounded),
            ),
          ),
        ],
      ),
    );
  }
}
