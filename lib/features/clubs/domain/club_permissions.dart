import 'club.dart';

/// Permissions d'un membre, utilisées UNIQUEMENT pour adapter l'interface.
///
/// L'autorité reste le serveur (RLS + fonctions SQL) : ces règles en sont le
/// miroir, afin de ne pas proposer d'actions vouées à l'échec.
class ClubPermissions {
  const ClubPermissions(this.role);

  /// Rôle de l'utilisateur dans le club ; `null` s'il n'est pas membre.
  final ClubRole? role;

  int get _rank => role?.rank ?? 0;

  bool get isMember => role != null;

  /// Description, règlement, ville, nom.
  bool get canEditDetails => _rank >= ClubRole.admin.rank;

  /// Visibilité, référencement, mode d'adhésion.
  bool get canChangeSettings => role == ClubRole.owner;

  bool get canInvite => _rank >= ClubRole.admin.rank;

  bool get canReviewRequests => _rank >= ClubRole.admin.rank;

  /// Propriétaire ou administrateur du club.
  bool get canRequestVerification =>
      role == ClubRole.owner || role == ClubRole.admin;

  bool get canDeleteClub => role == ClubRole.owner;

  bool get canLeave => isMember && role != ClubRole.owner;

  /// Retrait et bannissement : propriétaire ou administrateur, et rang
  /// strictement supérieur (les modérateurs gèrent le contenu, pas les
  /// membres).
  bool canRemove(ClubMember target) =>
      _rank >= ClubRole.admin.rank && _rank > target.role.rank;

  bool canBan(ClubMember target) => canRemove(target);

  /// Liste des bannis, levée d'un bannissement.
  bool get canManageBans => _rank >= ClubRole.admin.rank;

  /// Logo et photo de couverture.
  bool get canEditImages => _rank >= ClubRole.admin.rank;

  /// Rôles qu'on peut attribuer à [target] (hors propriété).
  List<ClubRole> assignableRoles(ClubMember target) {
    if (_rank <= target.role.rank) return const [];
    return [
      for (final r in [ClubRole.admin, ClubRole.moderator, ClubRole.member])
        if (r.rank < _rank && r != target.role) r,
    ];
  }
}
