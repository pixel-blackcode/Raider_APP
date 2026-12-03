/// Visibilité d'un club.
enum ClubVisibility {
  public('public'),
  private('private');

  const ClubVisibility(this.dbValue);

  final String dbValue;

  static ClubVisibility parse(String value) =>
      values.firstWhere((v) => v.dbValue == value);
}

/// Conditions d'adhésion.
enum ClubJoinPolicy {
  open('open'),
  approval('approval'),
  inviteOnly('invite_only');

  const ClubJoinPolicy(this.dbValue);

  final String dbValue;

  static ClubJoinPolicy parse(String value) =>
      values.firstWhere((v) => v.dbValue == value);

  /// Modes autorisés selon la visibilité (miroir de la contrainte SQL
  /// `clubs_policy_consistency`).
  static List<ClubJoinPolicy> allowedFor(ClubVisibility visibility) =>
      switch (visibility) {
        ClubVisibility.public => const [open, approval],
        ClubVisibility.private => const [approval, inviteOnly],
      };
}

/// Responsabilité d'un membre au sein d'un club.
enum ClubRole {
  owner('owner', 4),
  admin('admin', 3),
  moderator('moderator', 2),
  member('member', 1);

  const ClubRole(this.dbValue, this.rank);

  final String dbValue;

  /// Rang hiérarchique (miroir de `private.club_role_rank`).
  final int rank;

  static ClubRole parse(String value) =>
      values.firstWhere((v) => v.dbValue == value);
}

/// Résultat d'une demande d'adhésion.
enum JoinOutcome { joined, requested }

class Club {
  const Club({
    required this.id,
    required this.name,
    required this.city,
    required this.visibility,
    required this.joinPolicy,
    required this.ownerId,
    this.description = '',
    this.rules = '',
    this.countryCode = 'CD',
    this.isListed = true,
    this.memberCount = 0,
    this.verifiedAt,
    this.verifiedUntil,
    this.suspendedAt,
    this.createdAt,
    this.logoPath,
    this.coverPath,
    this.isRegroupement = false,
  });

  factory Club.fromJson(Map<String, dynamic> json) => Club(
    id: json['id'] as String,
    name: json['name'] as String,
    description: (json['description'] as String?) ?? '',
    rules: (json['rules'] as String?) ?? '',
    city: json['city'] as String,
    countryCode: (json['country_code'] as String?) ?? 'CD',
    visibility: ClubVisibility.parse(json['visibility'] as String),
    isListed: (json['is_listed'] as bool?) ?? true,
    joinPolicy: ClubJoinPolicy.parse(json['join_policy'] as String),
    ownerId: json['owner_id'] as String,
    memberCount: (json['member_count'] as num?)?.toInt() ?? 0,
    verifiedAt: _date(json['verified_at']),
    verifiedUntil: _date(json['verified_until']),
    suspendedAt: _date(json['suspended_at']),
    createdAt: _date(json['created_at']),
    logoPath: json['logo_path'] as String?,
    coverPath: json['cover_path'] as String?,
    isRegroupement: json['kind'] == 'regroupement',
  );

  final String id;
  final String name;
  final String description;
  final String rules;
  final String city;
  final String countryCode;
  final ClubVisibility visibility;
  final bool isListed;
  final ClubJoinPolicy joinPolicy;
  final String ownerId;
  final int memberCount;
  final DateTime? verifiedAt;

  /// Fin de validité du badge (null : sans échéance).
  final DateTime? verifiedUntil;
  final DateTime? suspendedAt;
  final DateTime? createdAt;

  /// Chemins dans le bucket privé `club-media` (`<id>/<fichier>`).
  final String? logoPath;
  final String? coverPath;

  /// Regroupement de motards (D-54) plutôt que club ; fixé à la création.
  final bool isRegroupement;

  bool get isVerified =>
      verifiedAt != null &&
      (verifiedUntil == null || verifiedUntil!.isAfter(DateTime.now()));

  /// Renouvellement possible dans les 30 derniers jours de validité.
  bool get canRenewVerification =>
      isVerified &&
      verifiedUntil != null &&
      verifiedUntil!.difference(DateTime.now()).inDays <= 30;
  bool get isSuspended => suspendedAt != null;
  bool get isPrivate => visibility == ClubVisibility.private;
}

/// Image d'un club.
enum ClubImageKind {
  logo('logo', 'logo_path'),
  cover('cover', 'cover_path');

  const ClubImageKind(this.fileBaseName, this.column);

  final String fileBaseName;
  final String column;
}

class ClubMember {
  const ClubMember({
    required this.userId,
    required this.role,
    required this.username,
    required this.displayName,
    this.avatarPath,
    this.joinedAt,
  });

  factory ClubMember.fromJson(Map<String, dynamic> json) {
    final profile = (json['profiles'] as Map<String, dynamic>?) ?? const {};
    return ClubMember(
      userId: json['user_id'] as String,
      role: ClubRole.parse(json['role'] as String),
      username: (profile['username'] as String?) ?? '',
      displayName: (profile['display_name'] as String?) ?? '',
      avatarPath: profile['avatar_path'] as String?,
      joinedAt: _date(json['joined_at']),
    );
  }

  final String userId;
  final ClubRole role;
  final String username;

  /// Vide si le profil n'est pas visible (préférences de confidentialité).
  final String displayName;
  final String? avatarPath;
  final DateTime? joinedAt;
}

/// Motard banni d'un club (visible des responsables seulement).
class ClubBan {
  const ClubBan({
    required this.userId,
    required this.displayName,
    required this.username,
    this.avatarPath,
    this.reason,
    this.bannedAt,
    this.bannedByName,
  });

  factory ClubBan.fromJson(Map<String, dynamic> json) => ClubBan(
    userId: json['user_id'] as String,
    displayName: (json['display_name'] as String?) ?? '',
    username: (json['username'] as String?) ?? '',
    avatarPath: json['avatar_path'] as String?,
    reason: json['reason'] as String?,
    bannedAt: _date(json['banned_at']),
    bannedByName: json['banned_by_name'] as String?,
  );

  final String userId;
  final String displayName;
  final String username;
  final String? avatarPath;
  final String? reason;
  final DateTime? bannedAt;
  final String? bannedByName;
}

/// Un club dont l'utilisateur est membre, avec son rôle.
class ClubMembership {
  const ClubMembership({required this.club, required this.role});

  final Club club;
  final ClubRole role;
}

class ClubJoinRequest {
  const ClubJoinRequest({
    required this.id,
    required this.clubId,
    required this.userId,
    this.username = '',
    this.displayName = '',
    this.message,
    this.createdAt,
  });

  factory ClubJoinRequest.fromJson(Map<String, dynamic> json) {
    final profile = (json['requester'] as Map<String, dynamic>?) ?? const {};
    return ClubJoinRequest(
      id: json['id'] as String,
      clubId: json['club_id'] as String,
      userId: json['user_id'] as String,
      username: (profile['username'] as String?) ?? '',
      displayName: (profile['display_name'] as String?) ?? '',
      message: json['message'] as String?,
      createdAt: _date(json['created_at']),
    );
  }

  final String id;
  final String clubId;
  final String userId;
  final String username;
  final String displayName;
  final String? message;
  final DateTime? createdAt;
}

class ClubInvitation {
  const ClubInvitation({
    required this.id,
    required this.clubId,
    required this.clubName,
    this.clubCity = '',
    this.inviterName,
  });

  factory ClubInvitation.fromJson(Map<String, dynamic> json) {
    final club = (json['clubs'] as Map<String, dynamic>?) ?? const {};
    final inviter = json['inviter'] as Map<String, dynamic>?;
    return ClubInvitation(
      id: json['id'] as String,
      clubId: json['club_id'] as String,
      clubName: (club['name'] as String?) ?? '',
      clubCity: (club['city'] as String?) ?? '',
      inviterName: inviter?['display_name'] as String?,
    );
  }

  final String id;
  final String clubId;
  final String clubName;
  final String clubCity;
  final String? inviterName;
}

enum VerificationStatus {
  pending('pending'),
  approved('approved'),
  rejected('rejected');

  const VerificationStatus(this.dbValue);

  final String dbValue;

  static VerificationStatus parse(String value) =>
      values.firstWhere((v) => v.dbValue == value);
}

class ClubVerificationRequest {
  const ClubVerificationRequest({
    required this.id,
    required this.status,
    this.reviewNote,
  });

  factory ClubVerificationRequest.fromJson(Map<String, dynamic> json) =>
      ClubVerificationRequest(
        id: json['id'] as String,
        status: VerificationStatus.parse(json['status'] as String),
        reviewNote: json['review_note'] as String?,
      );

  final String id;
  final VerificationStatus status;
  final String? reviewNote;
}

DateTime? _date(Object? value) =>
    value is String ? DateTime.tryParse(value) : null;

/// Formulaire de demande de vérification (aucun prix, aucun paiement).
class VerificationForm {
  const VerificationForm({
    required this.officialName,
    required this.contactName,
    required this.contactPhone,
    this.message,
    this.documentPaths = const [],
  });

  final String officialName;
  final String contactName;

  /// Numéro WhatsApp : l'équipe contacte le club hors de l'application.
  final String contactPhone;
  final String? message;
  final List<String> documentPaths;
}

/// Demande vue par l'équipe Rider Group.
class VerificationQueueItem {
  const VerificationQueueItem({
    required this.requestId,
    required this.clubId,
    required this.clubName,
    required this.clubCity,
    required this.officialName,
    required this.contactName,
    required this.contactPhone,
    required this.status,
    required this.createdAt,
    this.requesterName,
    this.message,
    this.documentPaths = const [],
  });

  factory VerificationQueueItem.fromJson(Map<String, dynamic> j) =>
      VerificationQueueItem(
        requestId: j['request_id'] as String,
        clubId: j['club_id'] as String,
        clubName: j['club_name'] as String,
        clubCity: (j['club_city'] as String?) ?? '',
        requesterName: j['requester_name'] as String?,
        officialName: (j['official_name'] as String?) ?? '',
        contactName: (j['contact_name'] as String?) ?? '',
        contactPhone: (j['contact_phone'] as String?) ?? '',
        message: j['message'] as String?,
        documentPaths: [
          for (final p in (j['document_paths'] as List?) ?? const [])
            p as String,
        ],
        status: VerificationStatus.parse(j['status'] as String),
        createdAt: DateTime.parse(j['created_at'] as String).toUtc(),
      );

  final String requestId;
  final String clubId;
  final String clubName;
  final String clubCity;
  final String? requesterName;
  final String officialName;
  final String contactName;
  final String contactPhone;
  final String? message;
  final List<String> documentPaths;
  final VerificationStatus status;
  final DateTime createdAt;
}

/// Demande de vérification d'un motard (nom réel, WhatsApp, pièce facultative).
class RiderVerificationForm {
  const RiderVerificationForm({
    required this.realName,
    required this.contactPhone,
    this.message,
    this.documentPaths = const [],
  });

  final String realName;
  final String contactPhone;
  final String? message;
  final List<String> documentPaths;
}

/// Demande d'un motard vue par l'équipe Rider Group.
class RiderVerificationQueueItem {
  const RiderVerificationQueueItem({
    required this.requestId,
    required this.userId,
    required this.username,
    required this.displayName,
    required this.realName,
    required this.contactPhone,
    required this.createdAt,
    this.message,
    this.documentPaths = const [],
  });

  factory RiderVerificationQueueItem.fromJson(Map<String, dynamic> j) =>
      RiderVerificationQueueItem(
        requestId: j['request_id'] as String,
        userId: j['user_id'] as String,
        username: (j['username'] as String?) ?? '',
        displayName: (j['display_name'] as String?) ?? '',
        realName: (j['real_name'] as String?) ?? '',
        contactPhone: (j['contact_phone'] as String?) ?? '',
        message: j['message'] as String?,
        documentPaths: [
          for (final p in (j['document_paths'] as List?) ?? const [])
            p as String,
        ],
        createdAt: DateTime.parse(j['created_at'] as String).toUtc(),
      );

  final String requestId;
  final String userId;
  final String username;
  final String displayName;
  final String realName;
  final String contactPhone;
  final String? message;
  final List<String> documentPaths;
  final DateTime createdAt;
}

/// Demande de suppression d'un club vérifié (D-63) : examinée par l'équipe,
/// automatique après 15 jours sans décision.
class ClubDeletionRequest {
  const ClubDeletionRequest({
    required this.id,
    required this.reason,
    required this.dueAt,
    required this.createdAt,
  });

  factory ClubDeletionRequest.fromJson(Map<String, dynamic> j) =>
      ClubDeletionRequest(
        id: j['id'] as String,
        reason: (j['reason'] as String?) ?? '',
        dueAt: DateTime.parse(j['due_at'] as String).toUtc(),
        createdAt: DateTime.parse(j['created_at'] as String).toUtc(),
      );

  final String id;
  final String reason;
  final DateTime dueAt;
  final DateTime createdAt;
}

/// Demande de suppression vue par l'équipe.
class DeletionQueueItem {
  const DeletionQueueItem({
    required this.requestId,
    required this.clubName,
    required this.reason,
    required this.dueAt,
    this.clubId,
    this.clubCity = '',
    this.memberCount = 0,
    this.isRegroupement = false,
    this.requesterId,
    this.requesterName,
  });

  factory DeletionQueueItem.fromJson(Map<String, dynamic> j) =>
      DeletionQueueItem(
        requestId: j['request_id'] as String,
        clubId: j['club_id'] as String?,
        clubName: (j['club_name'] as String?) ?? '',
        clubCity: (j['club_city'] as String?) ?? '',
        memberCount: (j['member_count'] as num?)?.toInt() ?? 0,
        isRegroupement: (j['is_regroupement'] as bool?) ?? false,
        requesterId: j['requester_id'] as String?,
        requesterName: j['requester_name'] as String?,
        reason: (j['reason'] as String?) ?? '',
        dueAt: DateTime.parse(j['due_at'] as String).toUtc(),
      );

  final String requestId;
  final String? clubId;
  final String clubName;
  final String clubCity;
  final int memberCount;
  final bool isRegroupement;
  final String? requesterId;
  final String? requesterName;
  final String reason;
  final DateTime dueAt;
}
