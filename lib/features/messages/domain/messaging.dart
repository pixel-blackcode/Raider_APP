/// Messagerie (Mission 07) : conversations privées, de groupe et de balade.
library;

import 'dart:typed_data';

enum ConversationKind {
  direct,
  group,
  ride,
  club;

  static ConversationKind parse(String? v) =>
      values.firstWhere((k) => k.name == v, orElse: () => direct);
}

class ConversationSummary {
  const ConversationSummary({
    required this.id,
    required this.kind,
    required this.title,
    this.rideId,
    this.otherUserId,
    this.otherAvatar,
    this.lastMessage,
    this.lastMessageAt,
    this.unreadCount = 0,
    this.blocked = false,
    this.rideCover,
    this.lastIsPhoto = false,
    this.clubId,
    this.clubLogo,
  });

  factory ConversationSummary.fromJson(Map<String, dynamic> j) =>
      ConversationSummary(
        id: j['id'] as String,
        kind: ConversationKind.parse(j['kind'] as String?),
        title: (j['title'] as String?) ?? '',
        rideId: j['ride_id'] as String?,
        otherUserId: j['other_user_id'] as String?,
        otherAvatar: j['other_avatar'] as String?,
        lastMessage: j['last_message'] as String?,
        lastMessageAt: j['last_message_at'] == null
            ? null
            : DateTime.parse(j['last_message_at'] as String).toUtc(),
        unreadCount: (j['unread_count'] as num?)?.toInt() ?? 0,
        blocked: (j['blocked'] as bool?) ?? false,
        rideCover: j['ride_cover'] as String?,
        lastIsPhoto: (j['last_is_photo'] as bool?) ?? false,
        clubId: j['club_id'] as String?,
        clubLogo: j['club_logo'] as String?,
      );

  final String id;
  final ConversationKind kind;
  final String title;
  final String? rideId;
  final String? otherUserId;
  final String? otherAvatar;
  final String? lastMessage;
  final DateTime? lastMessageAt;
  final int unreadCount;

  /// Conversation privée avec un motard bloqué (dans un sens ou l'autre).
  final bool blocked;

  /// Photo de couverture de la balade (conversation de balade).
  final String? rideCover;

  /// Le dernier message est une photo.
  final bool lastIsPhoto;

  /// Conversation de club : le club et son logo (bucket `club-media`).
  final String? clubId;
  final String? clubLogo;
}

class ChatMessage {
  const ChatMessage({
    required this.id,
    required this.conversationId,
    required this.body,
    required this.clientRef,
    required this.createdAt,
    this.senderId,
    this.senderName,
    this.hidden = false,
    this.deleted = false,
    this.mediaPath,
    this.senderAvatar,
  });

  factory ChatMessage.fromJson(Map<String, dynamic> j) => ChatMessage(
    id: j['id'] as String,
    conversationId: j['conversation_id'] as String,
    senderId: j['sender_id'] as String?,
    senderName: j['sender_name'] as String?,
    body: (j['body'] as String?) ?? '',
    clientRef: j['client_ref'] as String,
    hidden: j['moderation'] == 'hidden',
    deleted: j['deleted_at'] != null,
    createdAt: DateTime.parse(j['created_at'] as String).toUtc(),
    mediaPath: j['media_path'] as String?,
    senderAvatar: j['sender_avatar'] as String?,
  );

  final String id;
  final String conversationId;
  final String? senderId;
  final String? senderName;
  final String body;
  final String clientRef;
  final bool hidden;
  final bool deleted;
  final DateTime createdAt;

  /// Photo jointe (bucket `message-media`).
  final String? mediaPath;
  final String? senderAvatar;
}

/// Message que J'envoie : jamais affiché « envoyé » sans réponse du serveur.
enum OutgoingState { sending, failed, sent }

class OutgoingMessage {
  const OutgoingMessage({
    required this.clientRef,
    required this.conversationId,
    required this.body,
    required this.state,
    required this.createdAt,
    this.error,
    this.message,
    this.mediaPath,
    this.preview,
  });

  final String clientRef;
  final String conversationId;
  final String body;
  final OutgoingState state;
  final DateTime createdAt;
  final Object? error;

  /// Message enregistré par le serveur (état `sent` uniquement).
  final ChatMessage? message;

  /// Photo déjà envoyée dans le stockage, et son aperçu local.
  final String? mediaPath;
  final Uint8List? preview;

  OutgoingMessage copyWith({
    OutgoingState? state,
    Object? error,
    ChatMessage? message,
  }) => OutgoingMessage(
    clientRef: clientRef,
    conversationId: conversationId,
    body: body,
    state: state ?? this.state,
    createdAt: createdAt,
    error: error,
    message: message ?? this.message,
    mediaPath: mediaPath,
    preview: preview,
  );
}
