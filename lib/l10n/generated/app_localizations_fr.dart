// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Rider Group';

  @override
  String get navHome => 'Accueil';

  @override
  String get navRides => 'Balades';

  @override
  String get navClubs => 'Clubs';

  @override
  String get navMessages => 'Messages';

  @override
  String get navProfile => 'Profil';

  @override
  String get comingSoon => 'Bientôt disponible';

  @override
  String get homeWelcomeTitle => 'Bienvenue sur Rider Group';

  @override
  String get homeWelcomeBody =>
      'La communauté des motards de la RDC : clubs, balades, entraide et passion.';

  @override
  String get homeUpcomingRides => 'Prochaines balades';

  @override
  String get homeClubs => 'Clubs à découvrir';

  @override
  String get homeCommunity => 'Fil de la communauté';

  @override
  String get homeShortcuts => 'Accès rapides';

  @override
  String get homeNoRides => 'Aucune balade à venir pour le moment.';

  @override
  String get homeNoClubs => 'Aucun club à afficher pour le moment.';

  @override
  String get homeNoPosts => 'Aucune publication pour le moment.';

  @override
  String get garageTitle => 'Mon garage';

  @override
  String get garageSubtitle => 'Vos motos et leur entretien';

  @override
  String get garageEmptyTitle => 'Votre garage est vide';

  @override
  String get garageEmptyBody =>
      'Ajoutez votre moto pour suivre son kilométrage, son entretien et recevoir des rappels. Ces informations restent privées.';

  @override
  String get marketplaceTitle => 'Marketplace';

  @override
  String get marketplaceSubtitle => 'Motos, pièces et équipements';

  @override
  String get marketplaceEmptyTitle => 'Aucune annonce';

  @override
  String get marketplaceEmptyBody =>
      'Aucune annonce ne correspond. Touchez « Vendre » pour publier la vôtre.';

  @override
  String get ridesTitle => 'Balades';

  @override
  String get ridesEmptyTitle => 'Aucune balade pour le moment';

  @override
  String get ridesEmptyBody =>
      'Vous pourrez bientôt créer, rechercher et rejoindre des balades, seul ou avec votre club.';

  @override
  String get clubsTitle => 'Clubs';

  @override
  String get clubsEmptyTitle => 'Aucun club pour le moment';

  @override
  String get clubsEmptyBody =>
      'Vous pourrez bientôt créer un club ou rejoindre des clubs publics et privés.';

  @override
  String get messagesTitle => 'Messages';

  @override
  String get messagesEmptyTitle => 'Aucune conversation';

  @override
  String get messagesEmptyBody =>
      'La messagerie privée, les groupes et les discussions de balade arrivent bientôt.';

  @override
  String get profileTitle => 'Profil';

  @override
  String get profileSignedOutTitle => 'Vous n\'êtes pas connecté';

  @override
  String get profileSignedOutBody =>
      'Connectez-vous pour accéder à votre profil.';

  @override
  String get settingsTitle => 'Paramètres';

  @override
  String get settingsAppearance => 'Apparence';

  @override
  String get settingsThemeSystem => 'Système';

  @override
  String get settingsThemeLight => 'Clair';

  @override
  String get settingsThemeDark => 'Sombre';

  @override
  String get settingsServer => 'Serveur';

  @override
  String get settingsAbout => 'À propos';

  @override
  String get settingsAboutBody =>
      'Rider Group — application communautaire pour motards.';

  @override
  String environmentLabel(String environment) {
    return 'Environnement : $environment';
  }

  @override
  String get backendNotConfiguredTitle => 'Serveur non configuré';

  @override
  String get backendNotConfiguredBody =>
      'Aucune donnée n\'est synchronisée : les identifiants Supabase n\'ont pas été fournis à cette version de l\'application.';

  @override
  String get backendReadyTitle => 'Client Supabase initialisé';

  @override
  String get backendReadyBody =>
      'La configuration du serveur est chargée. La disponibilité réelle du serveur sera vérifiée lors des premières requêtes.';

  @override
  String get backendFailedTitle => 'Échec d\'initialisation du serveur';

  @override
  String get backendFailedBody =>
      'La configuration du serveur n\'a pas pu être chargée. Les fonctionnalités en ligne sont indisponibles.';

  @override
  String get safetyNotice =>
      'Ne manipulez jamais votre téléphone en roulant. Arrêtez-vous en lieu sûr avant d\'utiliser l\'application.';

  @override
  String get notFoundTitle => 'Page introuvable';

  @override
  String get notFoundBody => 'La page demandée n\'existe pas.';

  @override
  String get backToHome => 'Retour à l\'accueil';

  @override
  String get actionAccept => 'Accepter';

  @override
  String get actionCancel => 'Annuler';

  @override
  String get actionDecline => 'Refuser';

  @override
  String get actionDelete => 'Supprimer';

  @override
  String get actionSave => 'Enregistrer';

  @override
  String get actionRetry => 'Réessayer';

  @override
  String get errorTitle => 'Une erreur est survenue';

  @override
  String get signInTitle => 'Connexion';

  @override
  String get signInSubtitle => 'Retrouvez votre communauté de motards.';

  @override
  String get signInAction => 'Se connecter';

  @override
  String get signInNoAccount => 'Pas encore de compte ? Créer un compte';

  @override
  String get signUpTitle => 'Créer un compte';

  @override
  String get signUpSubtitle =>
      'Un seul compte, même si vous rejoignez plusieurs clubs.';

  @override
  String get signUpAction => 'Créer mon compte';

  @override
  String get signUpHaveAccount => 'Déjà inscrit ? Se connecter';

  @override
  String get signUpCheckEmail =>
      'Compte créé. Confirmez votre adresse e-mail grâce au lien reçu, puis connectez-vous.';

  @override
  String get signOutAction => 'Se déconnecter';

  @override
  String get fieldEmail => 'Adresse e-mail';

  @override
  String get fieldPassword => 'Mot de passe';

  @override
  String get fieldPasswordHelp =>
      '8 caractères minimum, dont une lettre et un chiffre';

  @override
  String get fieldPasswordConfirm => 'Confirmer le mot de passe';

  @override
  String get fieldDisplayName => 'Nom affiché';

  @override
  String get fieldUsername => 'Pseudonyme';

  @override
  String get fieldUsernameHelp => '3 à 30 caractères : minuscules, chiffres, _';

  @override
  String get fieldCity => 'Ville';

  @override
  String get fieldBio => 'Présentation';

  @override
  String get validationRequired => 'Champ obligatoire';

  @override
  String get validationEmail => 'Adresse e-mail invalide';

  @override
  String get validationPassword =>
      '8 caractères minimum, dont une lettre et un chiffre';

  @override
  String get validationPasswordMismatch =>
      'Les mots de passe ne correspondent pas';

  @override
  String get validationDisplayName => 'Entre 1 et 60 caractères';

  @override
  String get validationUsername =>
      '3 à 30 caractères : lettres minuscules, chiffres ou _';

  @override
  String get validationClubName => 'Entre 3 et 80 caractères';

  @override
  String get validationCity => 'Entre 2 et 80 caractères';

  @override
  String get profileEdit => 'Modifier le profil';

  @override
  String get profileMissingTitle => 'Profil introuvable';

  @override
  String get profileMissingBody =>
      'Votre profil n\'a pas pu être chargé. Réessayez dans un instant.';

  @override
  String get clubsOfflineBody =>
      'Les clubs nécessitent une connexion au serveur Rider Group.';

  @override
  String get clubsTabMine => 'Mes clubs';

  @override
  String get clubsTabDiscover => 'Découvrir';

  @override
  String get clubsMineEmptyTitle => 'Vous n\'avez rejoint aucun club';

  @override
  String get clubsMineEmptyBody =>
      'Découvrez les clubs de votre ville ou créez le vôtre.';

  @override
  String get clubsSearchHint => 'Rechercher un club ou une ville';

  @override
  String get clubsDiscoverEmptyTitle => 'Aucun club trouvé';

  @override
  String get clubsDiscoverEmptyBody =>
      'Essayez un autre nom ou une autre ville, ou créez le premier club.';

  @override
  String get clubCreate => 'Créer un club';

  @override
  String get clubEdit => 'Modifier le club';

  @override
  String get clubEditNotAllowed =>
      'Seuls le propriétaire et les administrateurs peuvent modifier ce club.';

  @override
  String get clubDelete => 'Supprimer le club';

  @override
  String clubDeleteConfirm(String name) {
    return 'Supprimer définitivement « $name » ? Les membres, demandes et invitations seront supprimés.';
  }

  @override
  String get clubNotFoundBody =>
      'Ce club n\'existe pas ou n\'est pas accessible.';

  @override
  String get clubFieldName => 'Nom du club';

  @override
  String get clubFieldDescription => 'Description';

  @override
  String get clubFieldRules => 'Règlement';

  @override
  String get clubSectionAccess => 'Visibilité et adhésion';

  @override
  String get clubSettingsOwnerOnly =>
      'Seul le propriétaire peut modifier ces réglages.';

  @override
  String get clubVisibilityPublic => 'Public';

  @override
  String get clubVisibilityPrivate => 'Privé';

  @override
  String get clubVisibilityPublicHelp =>
      'Le club et sa liste de membres sont visibles par tous les motards connectés.';

  @override
  String get clubVisibilityPrivateHelp =>
      'La liste des membres est réservée aux membres. Vous choisissez si le club apparaît dans la recherche.';

  @override
  String get clubFieldListed => 'Apparaître dans la recherche';

  @override
  String get clubFieldListedHelp =>
      'Si désactivé, seuls les membres et les personnes invitées voient le club.';

  @override
  String get clubFieldJoinPolicy => 'Conditions d\'adhésion';

  @override
  String get clubJoinOpen => 'Adhésion libre';

  @override
  String get clubJoinApproval => 'Sur approbation';

  @override
  String get clubJoinInviteOnly => 'Sur invitation uniquement';

  @override
  String get clubRoleOwner => 'Propriétaire';

  @override
  String get clubRoleAdmin => 'Administrateur';

  @override
  String get clubRoleModerator => 'Modérateur';

  @override
  String get clubRoleMember => 'Membre';

  @override
  String get clubVerified => 'Vérifié';

  @override
  String get clubMembersTitle => 'Membres';

  @override
  String get clubMembersPrivate =>
      'La liste des membres est réservée aux membres du club.';

  @override
  String get clubMembersEmpty => 'Aucun membre à afficher.';

  @override
  String get clubJoin => 'Rejoindre le club';

  @override
  String get clubJoined => 'Bienvenue dans le club !';

  @override
  String get clubRequestJoin => 'Demander à rejoindre';

  @override
  String get clubRequestMessage => 'Message (facultatif)';

  @override
  String get clubRequestSend => 'Envoyer';

  @override
  String get clubRequestSent => 'Demande envoyée';

  @override
  String get clubRequestPending =>
      'Votre demande d\'adhésion est en attente de validation.';

  @override
  String get clubRequestCancel => 'Annuler ma demande';

  @override
  String get clubInviteOnlyNotice =>
      'Ce club accepte uniquement les membres invités.';

  @override
  String get clubLeave => 'Quitter le club';

  @override
  String clubLeaveConfirm(String name) {
    return 'Quitter « $name » ?';
  }

  @override
  String get clubAdminTitle => 'Administration du club';

  @override
  String get clubInvite => 'Inviter un motard';

  @override
  String get clubInviteSend => 'Inviter';

  @override
  String clubInviteSent(String name) {
    return 'Invitation envoyée à $name';
  }

  @override
  String get clubRequestsNone => 'Aucune demande d\'adhésion en attente.';

  @override
  String clubInvitationTitle(String club) {
    return 'Invitation à rejoindre « $club »';
  }

  @override
  String clubInvitationFrom(String name) {
    return 'De la part de $name';
  }

  @override
  String clubSetRole(String role) {
    return 'Nommer $role';
  }

  @override
  String get clubRemoveMember => 'Retirer du club';

  @override
  String clubRemoveConfirm(String name) {
    return 'Retirer $name du club ?';
  }

  @override
  String get clubTransferOwnership => 'Transférer la propriété';

  @override
  String clubTransferConfirm(String name) {
    return 'Faire de $name le propriétaire du club ? Vous deviendrez administrateur.';
  }

  @override
  String get clubVerificationRequest => 'Demander la vérification';

  @override
  String get clubVerificationMessage =>
      'Présentez votre club (ancienneté, références…)';

  @override
  String get clubVerificationSent => 'Demande de vérification envoyée';

  @override
  String get clubVerificationPending =>
      'Demande de vérification en cours d\'examen par l\'équipe Rider Group.';

  @override
  String get clubVerificationRejected =>
      'La précédente demande de vérification a été refusée.';

  @override
  String get clubVerificationHelp =>
      'Le badge est facultatif et accordé après examen par l\'équipe Rider Group.';

  @override
  String get errorNetwork =>
      'Connexion impossible. Vérifiez votre accès Internet et réessayez.';

  @override
  String get errorBackendUnavailable =>
      'Le serveur n\'est pas configuré sur cette version de l\'application.';

  @override
  String get errorNotAuthenticated =>
      'Votre session a expiré. Reconnectez-vous.';

  @override
  String get errorNotAllowed => 'Action non autorisée';

  @override
  String get errorInvalidInput => 'Données invalides';

  @override
  String get errorAlreadyExists => 'Cette valeur est déjà utilisée.';

  @override
  String get errorInvalidCredentials =>
      'Adresse e-mail ou mot de passe incorrect.';

  @override
  String get errorEmailNotConfirmed =>
      'Confirmez votre adresse e-mail avant de vous connecter.';

  @override
  String get errorUserAlreadyExists =>
      'Un compte existe déjà avec cette adresse e-mail.';

  @override
  String get errorWeakPassword => 'Mot de passe trop faible.';

  @override
  String get errorRateLimited => 'Trop de tentatives. Réessayez plus tard.';

  @override
  String get errorClubNotFound => 'Club introuvable';

  @override
  String get errorClubNameTaken => 'Ce nom de club est déjà pris.';

  @override
  String get errorClubSuspended => 'Ce club est suspendu.';

  @override
  String get errorAlreadyMember => 'Vous êtes déjà membre de ce club.';

  @override
  String get errorNotMember => 'Cette personne n\'est pas membre du club.';

  @override
  String get errorInvitationRequired =>
      'Ce club n\'accepte que les membres invités.';

  @override
  String get errorRequestNotFound => 'Cette demande n\'existe plus.';

  @override
  String get errorInvitationNotFound => 'Cette invitation n\'est plus valide.';

  @override
  String get errorOwnerCannotLeave =>
      'Le propriétaire doit transférer la propriété avant de quitter le club.';

  @override
  String get errorUseTransferOwnership => 'Utilisez le transfert de propriété.';

  @override
  String get errorUserNotFound => 'Aucun motard trouvé avec ce pseudonyme.';

  @override
  String get errorAlreadyVerified => 'Ce club est déjà vérifié.';

  @override
  String get errorVerificationPending =>
      'Une demande de vérification est déjà en cours.';

  @override
  String get errorUnknown => 'Une erreur inattendue est survenue.';

  @override
  String clubMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count membres',
      one: '1 membre',
      zero: 'Aucun membre',
    );
    return '$_temp0';
  }

  @override
  String get homeSeeAll => 'Tout voir';

  @override
  String get signInForgotPassword => 'Mot de passe oublié ?';

  @override
  String get forgotPasswordTitle => 'Mot de passe oublié';

  @override
  String get forgotPasswordSubtitle =>
      'Indiquez votre adresse e-mail : vous recevrez un lien pour choisir un nouveau mot de passe.';

  @override
  String get forgotPasswordAction => 'Envoyer le lien';

  @override
  String get forgotPasswordSent =>
      'Si un compte correspond à cette adresse, un e-mail vient d\'être envoyé. Ouvrez le lien depuis ce téléphone.';

  @override
  String get backToSignIn => 'Retour à la connexion';

  @override
  String get newPasswordTitle => 'Nouveau mot de passe';

  @override
  String get newPasswordSubtitle =>
      'Choisissez un mot de passe que vous n\'utilisez nulle part ailleurs.';

  @override
  String get fieldNewPassword => 'Nouveau mot de passe';

  @override
  String get newPasswordSaved => 'Mot de passe mis à jour.';

  @override
  String get profileHidden => 'Profil masqué';

  @override
  String get profilePhotoChange => 'Changer la photo';

  @override
  String get profilePhotoRemove => 'Retirer la photo';

  @override
  String get profileAccountSection => 'Compte';

  @override
  String get profileChangePassword => 'Changer de mot de passe';

  @override
  String get privacyTitle => 'Confidentialité';

  @override
  String get privacyDiscoverable => 'Profil visible par tous les motards';

  @override
  String get privacyDiscoverableHelp =>
      'Si désactivé, seuls les membres de vos clubs voient votre profil, et personne ne peut vous trouver par pseudonyme.';

  @override
  String get privacyInvitations => 'Accepter les invitations de clubs';

  @override
  String get privacyInvitationsHelp =>
      'Si désactivé, aucun club ne peut vous inviter. Vous pouvez toujours demander à rejoindre un club.';

  @override
  String get privacyEmailNotice =>
      'Votre adresse e-mail n\'est jamais visible par les autres utilisateurs.';

  @override
  String get deleteAccountTitle => 'Supprimer mon compte';

  @override
  String get deleteAccountIntro =>
      'La suppression de votre compte est définitive.';

  @override
  String get deleteAccountConsequences =>
      'Votre profil, votre photo, vos adhésions, vos participations, vos demandes et vos invitations seront supprimés. Les balades terminées que vous avez organisées restent dans l\'historique des participants, sans votre nom. Cette action est irréversible.';

  @override
  String deleteAccountSoloClubs(String clubs) {
    return 'Ces clubs, dont vous êtes le seul membre, seront supprimés : $clubs';
  }

  @override
  String get deleteAccountBlockedTitle => 'Transférez d\'abord vos clubs';

  @override
  String deleteAccountBlockedBody(String clubs) {
    return 'Vous êtes propriétaire de clubs qui comptent d\'autres membres : $clubs. Transférez-en la propriété depuis la fiche du club avant de supprimer votre compte.';
  }

  @override
  String deleteAccountTypeToConfirm(String word) {
    return 'Tapez $word pour confirmer';
  }

  @override
  String get deleteAccountAction => 'Supprimer définitivement';

  @override
  String get deleteAccountDone => 'Votre compte a été supprimé.';

  @override
  String get clubImagesTitle => 'Logo et couverture';

  @override
  String get clubLogo => 'Logo';

  @override
  String get clubCover => 'Image de couverture';

  @override
  String get clubImageNone => 'Aucune image';

  @override
  String get clubImageSet => 'Image enregistrée';

  @override
  String get clubImageChange => 'Choisir';

  @override
  String get errorInvitationsDisabled =>
      'Ce motard n\'accepte pas les invitations de clubs.';

  @override
  String get errorOwnsClubsWithMembers =>
      'Transférez d\'abord la propriété de vos clubs qui comptent d\'autres membres.';

  @override
  String get errorSamePassword =>
      'Le nouveau mot de passe doit être différent de l\'ancien.';

  @override
  String get errorUnsupportedImage =>
      'Format d\'image non pris en charge (JPEG, PNG ou WebP).';

  @override
  String get errorImageTooLarge => 'Image trop volumineuse.';

  @override
  String get bikeAny => 'Toutes motos';

  @override
  String get bikeScooter => 'Scooter';

  @override
  String get bikeRoadster => 'Roadster';

  @override
  String get bikeSport => 'Sportive';

  @override
  String get bikeTrail => 'Trail';

  @override
  String get bikeEnduro => 'Enduro / tout-terrain';

  @override
  String get bikeCustom => 'Custom';

  @override
  String get bikeTouring => 'Routière';

  @override
  String get bikeQuad => 'Quad';

  @override
  String get clubRidesTitle => 'Balades du club';

  @override
  String get clubRidesEmpty => 'Aucune balade du club à venir.';

  @override
  String get clubOrganizeRide => 'Organiser une balade du club';

  @override
  String get errorRideNotFound => 'Balade introuvable';

  @override
  String get errorRideNotEditable => 'Cette balade ne peut plus être modifiée.';

  @override
  String get errorRideNotJoinable =>
      'Les inscriptions à cette balade sont fermées.';

  @override
  String get errorRideFull => 'Cette balade est complète.';

  @override
  String get errorInvalidTransition =>
      'Ce changement de statut n\'est pas possible.';

  @override
  String get errorAlreadyParticipant => 'Vous participez déjà à cette balade.';

  @override
  String get errorNotParticipant =>
      'Cette personne ne participe pas à la balade.';

  @override
  String get errorRemovedFromRide =>
      'Vous avez été retiré de cette balade par l\'organisateur.';

  @override
  String get errorOrganizerCannotLeave =>
      'L\'organisateur ne peut pas quitter sa balade : annulez-la si nécessaire.';

  @override
  String get errorClubMembersOnly => 'Balade réservée aux membres du club.';

  @override
  String get errorStartInPast => 'La date de départ doit être dans le futur.';

  @override
  String get errorCapacityBelowParticipants =>
      'Le nombre maximal ne peut pas être inférieur au nombre de participants inscrits.';

  @override
  String get privacyRideInvitations => 'Accepter les invitations aux balades';

  @override
  String get privacyRideInvitationsHelp =>
      'Si désactivé, aucun organisateur ne peut vous inviter à une balade.';

  @override
  String get ridesOfflineBody =>
      'Les balades nécessitent une connexion au serveur Rider Group.';

  @override
  String get ridesTabUpcoming => 'À venir';

  @override
  String get ridesTabMine => 'Mes balades';

  @override
  String get ridesSearchHint => 'Rechercher : titre, ville, lieu';

  @override
  String get ridesUpcomingEmptyTitle => 'Aucune balade à venir';

  @override
  String get ridesUpcomingEmptyBody =>
      'Organisez la première balade de votre ville !';

  @override
  String get ridesMineEmptyTitle => 'Aucune balade pour vous';

  @override
  String get ridesMineEmptyBody =>
      'Rejoignez une balade ou organisez la vôtre.';

  @override
  String get ridesSectionUpcoming => 'À venir et en cours';

  @override
  String get ridesSectionDrafts => 'Brouillons';

  @override
  String get ridesSectionPast => 'Terminées ou annulées';

  @override
  String get rideCreate => 'Organiser une balade';

  @override
  String get rideEdit => 'Modifier la balade';

  @override
  String get rideEditNotAllowed =>
      'Seul l\'organisateur (ou un administrateur du club) peut modifier cette balade avant son départ.';

  @override
  String get rideNotFoundBody =>
      'Cette balade n\'existe pas ou ne vous est pas accessible.';

  @override
  String get rideDeleteDraft => 'Supprimer le brouillon';

  @override
  String get rideDeleteDraftConfirm =>
      'Supprimer définitivement ce brouillon ?';

  @override
  String get rideFieldTitle => 'Titre de la balade';

  @override
  String get rideSectionWhen => 'Date et heure';

  @override
  String get rideFieldTimezone => 'Fuseau horaire';

  @override
  String get timezoneKinshasa => 'Heure de Kinshasa (UTC+1)';

  @override
  String get timezoneLubumbashi => 'Heure de Lubumbashi (UTC+2)';

  @override
  String get rideSectionWhere => 'Itinéraire';

  @override
  String get rideFieldStart => 'Point de départ';

  @override
  String get rideFieldDestination => 'Destination';

  @override
  String get rideFieldItinerary => 'Étapes et pauses';

  @override
  String get rideFieldItineraryHelp =>
      'Ex. : départ 8 h, pause carburant à Maluku, déjeuner à Kinkole.';

  @override
  String get rideSectionRiders => 'Participants';

  @override
  String get rideFieldDifficulty => 'Niveau de difficulté';

  @override
  String get rideDifficultyEasy => 'Facile';

  @override
  String get rideDifficultyModerate => 'Intermédiaire';

  @override
  String get rideDifficultyHard => 'Difficile';

  @override
  String get rideDifficultyExpert => 'Expert';

  @override
  String get rideFieldBikeTypes => 'Motos recommandées';

  @override
  String get rideFieldMaxParticipants => 'Nombre maximal de participants';

  @override
  String get rideFieldMaxParticipantsHelp =>
      'Facultatif, organisateur compris (2 à 500).';

  @override
  String get rideFieldConditions => 'Conditions de participation';

  @override
  String get rideFieldConditionsHelp =>
      'Ex. : casque et gants obligatoires, permis valide, réservoir plein au départ.';

  @override
  String get rideFieldOrganizedBy => 'Organisée par';

  @override
  String get rideOrganizedByMe => 'Moi (balade personnelle)';

  @override
  String get rideFieldOpenToNonMembers => 'Ouverte aux motards hors du club';

  @override
  String get rideFieldOpenToNonMembersHelp =>
      'Si désactivé, seuls les membres du club voient la balade et peuvent la rejoindre.';

  @override
  String get rideFieldJoinPolicy => 'Mode d\'adhésion';

  @override
  String get rideJoinOpen => 'Participation libre';

  @override
  String get rideJoinApproval => 'Sur approbation de l\'organisateur';

  @override
  String get rideJoinInviteOnly => 'Sur invitation uniquement';

  @override
  String get rideSaveDraft => 'Enregistrer en brouillon';

  @override
  String get rideVisibilityPublic => 'Publique';

  @override
  String get rideVisibilityPrivate => 'Privée';

  @override
  String get rideVisibilityClub => 'Balade de club';

  @override
  String get rideOpenToAll => 'ouverte à tous';

  @override
  String get rideStatusDraft => 'Brouillon';

  @override
  String get rideStatusPublished => 'Inscriptions ouvertes';

  @override
  String get rideStatusLocked => 'Verrouillée';

  @override
  String get rideStatusInProgress => 'En cours';

  @override
  String get rideStatusFinished => 'Terminée';

  @override
  String get rideStatusCancelled => 'Annulée';

  @override
  String get rideJoinsClosed => 'inscriptions fermées';

  @override
  String get rideActionPublish => 'Publier';

  @override
  String get rideActionLock => 'Verrouiller';

  @override
  String get rideActionUnlock => 'Déverrouiller';

  @override
  String get rideActionStart => 'Démarrer';

  @override
  String get rideActionFinish => 'Terminer';

  @override
  String get rideActionCancel => 'Annuler la balade';

  @override
  String get rideCancelReason => 'Motif (facultatif, visible des participants)';

  @override
  String get rideCancelledNoReason => 'Aucun motif indiqué.';

  @override
  String get rideStartConfirm =>
      'Démarrer la balade maintenant ? Les participants verront qu\'elle est en cours.';

  @override
  String get rideFinishConfirm =>
      'Marquer la balade comme terminée ? Cette action est définitive.';

  @override
  String rideClubLabel(String club) {
    return 'Club : $club';
  }

  @override
  String rideOrganizerLabel(String name) {
    return 'Organisateur : $name';
  }

  @override
  String get rideOrganizerRole => 'Organisateur';

  @override
  String rideParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count participants',
      one: '1 participant',
    );
    return '$_temp0';
  }

  @override
  String rideParticipantCapacity(int count, int max) {
    return '$count / $max participants';
  }

  @override
  String get rideDraftNotice =>
      'Brouillon : visible uniquement par vous. Publiez-le pour ouvrir les inscriptions.';

  @override
  String get rideYouOrganize => 'Vous organisez cette balade.';

  @override
  String get rideYouParticipate => 'Vous participez à cette balade.';

  @override
  String get rideRemovedNotice =>
      'L\'organisateur vous a retiré de cette balade.';

  @override
  String get rideRequestPending =>
      'Votre demande de participation attend la décision de l\'organisateur.';

  @override
  String get rideRequestPendingShort => 'Demande envoyée';

  @override
  String get rideJoinsClosedNotice =>
      'Les inscriptions sont fermées (balade verrouillée par l\'organisateur).';

  @override
  String get rideJoin => 'Participer';

  @override
  String get rideJoined => 'Vous participez à la balade !';

  @override
  String get rideRequestJoin => 'Demander à participer';

  @override
  String get rideInviteOnlyNotice =>
      'Cette balade accepte uniquement les motards invités par l\'organisateur.';

  @override
  String get rideLeave => 'Quitter la balade';

  @override
  String rideLeaveConfirm(String title) {
    return 'Ne plus participer à « $title » ?';
  }

  @override
  String get rideManageTitle => 'Gestion de la balade';

  @override
  String get rideNoMoreActions =>
      'La balade est close : plus aucune action n\'est possible.';

  @override
  String get rideLockedHelp =>
      'Verrouillée : aucune nouvelle inscription (y compris par invitation ou approbation). Les participants inscrits restent.';

  @override
  String get rideInvite => 'Inviter un motard';

  @override
  String get rideRequestsTitle => 'Demandes de participation';

  @override
  String get rideParticipantsTitle => 'Participants';

  @override
  String get rideParticipantsHidden =>
      'La liste des participants est réservée aux participants de cette balade.';

  @override
  String get rideRemoveParticipant => 'Retirer de la balade';

  @override
  String rideRemoveConfirm(String name) {
    return 'Retirer $name de la balade ? Cette personne ne pourra pas revenir d\'elle-même.';
  }

  @override
  String rideInvitationTitle(String title) {
    return 'Invitation à la balade « $title »';
  }

  @override
  String get validationRideTitle => 'Entre 3 et 100 caractères';

  @override
  String get validationRidePlace => 'Entre 2 et 120 caractères';

  @override
  String get validationMaxParticipants => 'Entre 2 et 500, ou laisser vide';

  @override
  String get validationBikeTypes => 'Choisissez au moins un type de moto.';

  @override
  String get rideOrganizerDeleted => 'compte supprimé';

  @override
  String get errorOrganizesActiveRides =>
      'Annulez d\'abord les balades que vous organisez et qui comptent d\'autres inscrits.';

  @override
  String get deleteAccountBlockedRidesTitle =>
      'Annulez d\'abord vos balades actives';

  @override
  String deleteAccountBlockedRidesBody(String rides) {
    return 'Vous organisez des balades qui comptent d\'autres inscrits : $rides. Annulez-les depuis leur fiche avant de supprimer votre compte.';
  }

  @override
  String get errorSignupDisabled =>
      'Les inscriptions par e-mail sont désactivées sur le serveur. Contactez l\'administrateur de Rider Group.';

  @override
  String get convoyTitle => 'Mode Convoi';

  @override
  String get convoyOpen => 'Ouvrir le mode Convoi';

  @override
  String get convoySafety =>
      'Ne manipulez pas le téléphone en roulant : arrêtez-vous en lieu sûr.';

  @override
  String get convoyStartSharing => 'Partager ma position';

  @override
  String get convoyStopSharing => 'Arrêter le partage';

  @override
  String get convoySharingOff => 'Votre position n\'est pas partagée.';

  @override
  String get convoySharingStarting => 'Activation du partage…';

  @override
  String get convoyWaitingFix => 'Partage actif — recherche du signal GPS…';

  @override
  String convoyLastSent(String time) {
    return 'Partage actif — dernière position envoyée à $time. Il s\'arrête si vous quittez cet écran.';
  }

  @override
  String get convoyNotSent =>
      'Position NON transmise (réseau ?). Nouvel essai automatique.';

  @override
  String get convoyLocationOff =>
      'La localisation du téléphone est désactivée. Activez-la dans les réglages.';

  @override
  String get convoyLocationDenied =>
      'Rider Group n\'a pas l\'autorisation d\'utiliser votre position.';

  @override
  String get convoyLocationDeniedForever =>
      'Autorisation refusée définitivement : modifiez-la dans les réglages du téléphone.';

  @override
  String get convoyNotRunningTitle => 'La balade n\'est pas en cours';

  @override
  String get convoyNotRunningBody =>
      'Le mode Convoi est disponible uniquement pendant la balade.';

  @override
  String get convoyParticipantsOnly =>
      'Le mode Convoi est réservé aux participants confirmés.';

  @override
  String get convoyYou => 'Vous';

  @override
  String get convoyRoleLeader => 'chef de convoi';

  @override
  String get convoyRoleSweeper => 'serre-file';

  @override
  String get convoyNotSharing => 'Ne partage pas sa position';

  @override
  String get convoyLive => 'Position à jour';

  @override
  String get convoyAging => 'Position de plus d\'une minute';

  @override
  String convoyStale(int minutes) {
    return 'Position ancienne ($minutes min) : réseau absent ou arrêt — à vérifier';
  }

  @override
  String convoySeparated(String km) {
    return 'À $km km du chef de convoi — peut-être séparé';
  }

  @override
  String get convoyAssignRole => 'Rôle de convoi';

  @override
  String get convoyMakeLeader => 'Nommer chef de convoi';

  @override
  String get convoyMakeSweeper => 'Nommer serre-file';

  @override
  String get convoyClearRole => 'Retirer le rôle de convoi';

  @override
  String get errorRideNotInProgress =>
      'La balade n\'est pas en cours : le partage de position est arrêté.';

  @override
  String get errorSharingDisabled => 'Le partage de position est désactivé.';

  @override
  String get errorAlertClosed => 'Cette alerte est déjà close.';

  @override
  String get errorOwnAlert =>
      'Vous ne pouvez pas accuser réception de votre propre alerte.';

  @override
  String get sosTitle => 'SOS et assistance';

  @override
  String get sosOpen => 'SOS';

  @override
  String get sosDisclaimer =>
      'Rider Group prévient les participants de la balade. Ce n\'est pas un service de secours : en cas de danger, appelez les secours.';

  @override
  String sosCall(String number) {
    return 'Appeler le $number';
  }

  @override
  String sosCallFailed(String number) {
    return 'Impossible d\'ouvrir le téléphone. Composez le $number vous-même.';
  }

  @override
  String get sosChooseKind => 'Que se passe-t-il ?';

  @override
  String get sosKindBreakdown => 'Panne';

  @override
  String get sosKindAccident => 'Accident';

  @override
  String get sosKindAssistance => 'Besoin d\'aide';

  @override
  String get sosKindDelay => 'Je suis en retard';

  @override
  String sosConfirmTitle(String kind) {
    return 'Envoyer l\'alerte « $kind » ?';
  }

  @override
  String get sosConfirmBody =>
      'Les participants de la balade recevront votre alerte et votre dernière position connue.';

  @override
  String get sosConfirmSend => 'Envoyer l\'alerte';

  @override
  String get sosSending =>
      'Envoi en cours… L\'alerte n\'est PAS encore transmise.';

  @override
  String get sosFailedTitle => 'ALERTE NON TRANSMISE';

  @override
  String get sosFailedBody =>
      'Personne n\'a été prévenu. Réessayez ou appelez directement.';

  @override
  String get sosRetry => 'Réessayer l\'envoi';

  @override
  String get sosAbandon => 'Abandonner';

  @override
  String sosSentTitle(String time) {
    return 'Alerte transmise à $time';
  }

  @override
  String get sosNoAckYet => 'Pas encore d\'accusé de réception.';

  @override
  String sosAckedBy(String names) {
    return 'Vu par : $names';
  }

  @override
  String get sosPositionDevice => 'Position GPS envoyée';

  @override
  String get sosPositionConvoy => 'Dernière position du mode Convoi envoyée';

  @override
  String get sosPositionNone => 'Aucune position disponible';

  @override
  String get sosCancelMine => 'Annuler (fausse alerte)';

  @override
  String get sosResolveMine => 'Problème résolu';

  @override
  String get sosIncomingTitle => 'Alertes en cours';

  @override
  String sosIncomingFrom(String kind, String name) {
    return '$kind — $name';
  }

  @override
  String sosSince(String time) {
    return 'Depuis $time';
  }

  @override
  String get sosAck => 'J\'ai vu, je m\'en occupe';

  @override
  String get sosAcked => 'Vous avez accusé réception';

  @override
  String get sosOpenMap => 'Voir sur la carte';

  @override
  String get sosResolveByManager => 'Marquer comme résolue';

  @override
  String get sosClosedResolved => 'Alerte résolue';

  @override
  String get sosClosedCancelled => 'Alerte annulée';

  @override
  String get sosParticipantsOnly =>
      'Le SOS est réservé aux participants de la balade en cours.';

  @override
  String get sosNotRunningBody =>
      'Le SOS est disponible pendant une balade en cours. En dehors, appelez directement les secours.';

  @override
  String sosBanner(String kind) {
    return 'SOS : $kind dans votre balade';
  }

  @override
  String sosBannerMore(int count) {
    return '+$count autre(s)';
  }

  @override
  String get sosBannerView => 'Voir';

  @override
  String get sosBannerDismiss => 'Masquer';

  @override
  String get settingsSafety => 'Sécurité';

  @override
  String get settingsEmergencyNumber => 'Numéro d\'appel d\'urgence';

  @override
  String get settingsEmergencyNumberHint =>
      'Proposé sur l\'écran SOS. Sa disponibilité dépend du pays et de l\'opérateur.';

  @override
  String get settingsEmergencyNumberInvalid =>
      'Numéro invalide (chiffres uniquement, + autorisé au début).';

  @override
  String blockAction(String name) {
    return 'Bloquer $name';
  }

  @override
  String get blockShort => 'Bloquer';

  @override
  String blockTitle(String name) {
    return 'Bloquer $name ?';
  }

  @override
  String get blockBody =>
      'Vous ne verrez plus ses publications ni ses commentaires, et vous ne pourrez plus vous écrire. Cette personne n\'est pas prévenue. Vous pourrez débloquer à tout moment depuis votre profil.';

  @override
  String get blockConfirm => 'Bloquer';

  @override
  String blockDone(String name) {
    return '$name est bloqué.';
  }

  @override
  String get unblockAction => 'Débloquer';

  @override
  String get blockedUsersTitle => 'Motards bloqués';

  @override
  String get blockedUsersEmptyTitle => 'Aucun motard bloqué';

  @override
  String get blockedUsersEmptyBody =>
      'Depuis une publication ou un profil, le menu permet de bloquer un motard.';

  @override
  String get chatTitle => 'Conversation';

  @override
  String get chatHint => 'Votre message';

  @override
  String get chatSend => 'Envoyer';

  @override
  String get chatSending => 'Envoi…';

  @override
  String get chatFailed => 'Non envoyé — touchez pour réessayer';

  @override
  String get chatDeleted => 'Message supprimé';

  @override
  String get chatHiddenNotice => 'Message masqué par la modération';

  @override
  String get chatNoMessages => 'Aucun message pour l\'instant';

  @override
  String get chatBlockedNotice =>
      'Vous ne pouvez pas écrire dans cette conversation (motard bloqué).';

  @override
  String get chatDeleteTitle => 'Supprimer ce message ?';

  @override
  String get chatDeleteBody =>
      'Il sera remplacé par « Message supprimé » pour tout le monde.';

  @override
  String get chatLeave => 'Quitter le groupe';

  @override
  String get chatLeaveTitle => 'Quitter ce groupe ?';

  @override
  String get chatLeaveBody => 'Vous ne recevrez plus ses messages.';

  @override
  String get chatSeeProfile => 'Voir le profil';

  @override
  String get chatSeeRide => 'Voir la balade';

  @override
  String get clubPostsTitle => 'Publications du club';

  @override
  String get clubNewPost => 'Publier dans le club';

  @override
  String get clubPostsEmpty =>
      'Aucune publication dans ce club pour l\'instant.';

  @override
  String get commentsTitle => 'Commentaires';

  @override
  String get commentsEmpty => 'Aucun commentaire. Soyez le premier !';

  @override
  String get commentHint => 'Votre commentaire';

  @override
  String get commentSend => 'Envoyer le commentaire';

  @override
  String get commentNotSent => 'Commentaire non envoyé.';

  @override
  String get commentHiddenNotice => 'Commentaire masqué par la modération';

  @override
  String get errorBlocked =>
      'Action impossible : l\'un de vous a bloqué l\'autre.';

  @override
  String get errorContentHidden => 'Ce contenu est masqué par la modération.';

  @override
  String get errorConversationNotFound =>
      'Cette conversation n\'existe pas ou ne vous est plus accessible.';

  @override
  String get feedLoadError =>
      'Impossible de charger les publications. Vérifiez votre connexion.';

  @override
  String get messagesNew => 'Nouveau message';

  @override
  String get moderationTitle => 'Modération';

  @override
  String get moderationEmptyTitle => 'Rien à traiter';

  @override
  String get moderationEmptyBody => 'Aucun signalement en attente.';

  @override
  String moderationReports(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count signalements',
      one: '1 signalement',
    );
    return '$_temp0';
  }

  @override
  String moderationAuthor(String name) {
    return 'Auteur : $name';
  }

  @override
  String get moderationCurrentlyHidden => 'Actuellement masqué';

  @override
  String get moderationHide => 'Masquer';

  @override
  String get moderationRestore => 'Rétablir';

  @override
  String get moderationDismiss => 'Classer sans suite';

  @override
  String get moderationDone => 'Décision enregistrée.';

  @override
  String get newConvDirect => 'Privée';

  @override
  String get newConvGroup => 'Groupe';

  @override
  String get newConvUsername => 'Pseudonyme du motard';

  @override
  String get newConvOpen => 'Écrire';

  @override
  String get newConvGroupTitle => 'Nom du groupe';

  @override
  String get newConvAddMember => 'Ajouter ce motard';

  @override
  String get newConvCreateGroup => 'Créer le groupe';

  @override
  String get newConvUserNotFound => 'Aucun motard visible avec ce pseudonyme.';

  @override
  String get postTitle => 'Publication';

  @override
  String get postNewTitle => 'Nouvelle publication';

  @override
  String get postNewClubTitle => 'Publier dans le club';

  @override
  String get postPublish => 'Publier';

  @override
  String get postBodyHint => 'Partagez une sortie, une photo, un conseil…';

  @override
  String get postEmpty => 'Écrivez un texte ou ajoutez une photo.';

  @override
  String get postNotSent => 'Publication NON envoyée.';

  @override
  String get postPublished => 'Publication partagée.';

  @override
  String get postGuidelines =>
      'Restez respectueux. Les contenus signalés par plusieurs motards sont masqués en attendant la modération.';

  @override
  String get postAudiencePublic => 'Tous les motards';

  @override
  String get postAudienceClub => 'Membres du club';

  @override
  String get postAudienceClubShort => 'membres';

  @override
  String get postHiddenNotice =>
      'Masquée par la modération : visible seulement par vous et les modérateurs.';

  @override
  String get postDeleteTitle => 'Supprimer cette publication ?';

  @override
  String get postDeleteBody =>
      'La publication, ses photos et ses commentaires seront supprimés.';

  @override
  String get postDeleted => 'Publication supprimée.';

  @override
  String get postNotFoundTitle => 'Publication introuvable';

  @override
  String get postNotFoundBody =>
      'Elle a été supprimée, masquée, ou ne vous est pas accessible.';

  @override
  String get reactionLike => 'J\'aime';

  @override
  String get reactionFire => 'En feu';

  @override
  String get reactionRespect => 'Respect';

  @override
  String get reportAction => 'Signaler';

  @override
  String reportTitle(String target) {
    return 'Signaler : $target';
  }

  @override
  String get reportDetails => 'Précisions (facultatif)';

  @override
  String get reportSend => 'Envoyer le signalement';

  @override
  String get reportSent => 'Signalement envoyé. Merci.';

  @override
  String get reportTargetPost => 'publication';

  @override
  String get reportTargetComment => 'commentaire';

  @override
  String get reportTargetMessage => 'message';

  @override
  String get reportTargetUser => 'motard';

  @override
  String get reportReasonSpam => 'Spam ou publicité';

  @override
  String get reportReasonHarassment => 'Harcèlement ou insulte';

  @override
  String get reportReasonHate => 'Haine ou discrimination';

  @override
  String get reportReasonViolence => 'Violence ou danger';

  @override
  String get reportReasonNudity => 'Nudité ou contenu sexuel';

  @override
  String get reportReasonScam => 'Arnaque';

  @override
  String get reportReasonOther => 'Autre';

  @override
  String get rideOpenChat => 'Discussion de la balade';

  @override
  String get riderProfileTitle => 'Motard';

  @override
  String get riderSendMessage => 'Message';

  @override
  String get riderPostsTitle => 'Publications';

  @override
  String get riderNoPosts => 'Aucune publication visible.';

  @override
  String get riderBlockedNotice => 'Vous avez bloqué ce motard.';

  @override
  String get riderNotVisibleTitle => 'Profil non visible';

  @override
  String get riderNotVisibleBody =>
      'Ce motard a choisi de limiter la visibilité de son profil.';

  @override
  String get timeJustNow => 'à l\'instant';

  @override
  String timeMinutesAgo(int minutes) {
    return 'il y a $minutes min';
  }

  @override
  String timeHoursAgo(int hours) {
    return 'il y a $hours h';
  }

  @override
  String buildLabel(String build) {
    return 'Version : $build';
  }

  @override
  String get convoyRoleButton => 'Rôle';

  @override
  String get actionClose => 'Fermer';

  @override
  String get actionEdit => 'Modifier';

  @override
  String validationTooShort(int min) {
    return 'Au moins $min caractères';
  }

  @override
  String get marketSell => 'Vendre';

  @override
  String get marketSearchHint => 'Rechercher : casque, Honda, pneu…';

  @override
  String get marketFilters => 'Filtres';

  @override
  String get marketMaxPrice => 'Prix maximum';

  @override
  String get marketAnyCurrency => 'Toutes';

  @override
  String get marketApplyFilters => 'Appliquer';

  @override
  String get marketAll => 'Toutes';

  @override
  String get marketMine => 'Mes annonces';

  @override
  String get marketFavorites => 'Favoris';

  @override
  String get marketSafety =>
      'Aucun paiement dans Rider Group : la vente se conclut directement entre vous. Voyez l\'article avant de payer et méfiez-vous des demandes d\'avance.';

  @override
  String get listingCatMotorcycle => 'Motos';

  @override
  String get listingCatParts => 'Pièces';

  @override
  String get listingCatHelmet => 'Casques';

  @override
  String get listingCatProtection => 'Protections';

  @override
  String get listingCatAccessories => 'Accessoires';

  @override
  String get listingCatOther => 'Autres';

  @override
  String get listingCondNew => 'Neuf';

  @override
  String get listingCondLikeNew => 'Comme neuf';

  @override
  String get listingCondGood => 'Bon état';

  @override
  String get listingCondFair => 'État correct';

  @override
  String get listingCondForParts => 'Pour pièces';

  @override
  String get listingStatusAvailable => 'Disponible';

  @override
  String get listingStatusReserved => 'Réservé';

  @override
  String get listingStatusSold => 'Vendu';

  @override
  String get listingStatusTitle => 'Statut de l\'annonce';

  @override
  String get listingPriceOnRequest => 'Prix à discuter';

  @override
  String get listingTitle => 'Annonce';

  @override
  String get listingNewTitle => 'Nouvelle annonce';

  @override
  String get listingEditTitle => 'Modifier l\'annonce';

  @override
  String get listingTitleField => 'Titre';

  @override
  String get listingCategory => 'Catégorie';

  @override
  String get listingCondition => 'État';

  @override
  String get listingPriceField => 'Prix indicatif';

  @override
  String get listingPriceHelper => 'Vide : prix à discuter';

  @override
  String get listingPriceInvalid => 'Prix invalide';

  @override
  String get listingCity => 'Ville';

  @override
  String get listingArea => 'Quartier ou commune (facultatif)';

  @override
  String get listingAreaHelper => 'Jamais d\'adresse exacte';

  @override
  String listingPhotos(int count) {
    return 'Photos ($count/10)';
  }

  @override
  String get listingPublish => 'Publier l\'annonce';

  @override
  String get listingPublishedDone => 'Annonce publiée.';

  @override
  String get listingSaved => 'Annonce enregistrée.';

  @override
  String get listingNotSent => 'Annonce NON envoyée.';

  @override
  String get listingNoPayment =>
      'Le prix est indicatif : aucun paiement ne passe par l\'application.';

  @override
  String listingPublished(String time) {
    return 'Publiée $time';
  }

  @override
  String get listingSeller => 'Vendeur';

  @override
  String get listingContact => 'Contacter le vendeur';

  @override
  String listingContactDraft(String title) {
    return 'Bonjour, votre annonce « $title » est-elle toujours disponible ?';
  }

  @override
  String get listingHiddenNotice =>
      'Masquée par la modération : visible seulement par vous.';

  @override
  String get listingNotFoundTitle => 'Annonce introuvable';

  @override
  String get listingNotFoundBody =>
      'Elle a été supprimée, masquée, ou ne vous est pas accessible.';

  @override
  String get listingDeleteTitle => 'Supprimer cette annonce ?';

  @override
  String get listingDeleteBody => 'L\'annonce et ses photos seront supprimées.';

  @override
  String get listingDeleted => 'Annonce supprimée.';

  @override
  String get reportTargetListing => 'annonce';

  @override
  String get mapMyPosition => 'Ma position';

  @override
  String get rideMapPointSet => 'Point pointé sur la carte ✓ (modifier)';

  @override
  String get rideMapClear => 'Retirer le point';

  @override
  String rideDistance(String distance) {
    return '≈ $distance à vol d\'oiseau';
  }

  @override
  String get rideSeeStart => 'Voir le départ';

  @override
  String get rideSeeDestination => 'Voir l\'arrivée';

  @override
  String get rideCoverAdd => 'Ajouter une photo de couverture (facultatif)';

  @override
  String get rideCoverNotSaved =>
      'Balade enregistrée, mais la photo n\'a pas pu être envoyée. Réessayez depuis « Modifier ».';

  @override
  String convoyTrailInfo(String time) {
    return 'Itinéraire du chef de convoi · dernier point à $time';
  }

  @override
  String get convoyTrailJoin => 'Rejoindre';

  @override
  String get notificationsTitle => 'Notifications';

  @override
  String get notificationsReadAll => 'Tout lire';

  @override
  String get notificationsEmptyTitle => 'Aucune notification';

  @override
  String get notificationsEmptyBody =>
      'Les demandes, invitations, réactions et changements de balade apparaîtront ici.';

  @override
  String get notificationsDone => 'C\'est fait.';

  @override
  String get notifApprove => 'Approuver';

  @override
  String get notifReject => 'Refuser';

  @override
  String get notifAccept => 'Accepter';

  @override
  String get notifDecline => 'Décliner';

  @override
  String notifRideJoinRequest(String who, String ride) {
    return '$who demande à rejoindre « $ride »';
  }

  @override
  String notifRideJoined(String who, String ride) {
    return '$who a rejoint « $ride »';
  }

  @override
  String notifRideRequestApproved(String ride) {
    return 'Votre demande pour « $ride » est acceptée';
  }

  @override
  String notifRideRequestRejected(String ride) {
    return 'Votre demande pour « $ride » n\'a pas été retenue';
  }

  @override
  String notifRideRemoved(String ride) {
    return 'Vous avez été retiré de « $ride »';
  }

  @override
  String notifRideInvitation(String who, String ride) {
    return '$who vous invite à « $ride »';
  }

  @override
  String notifRideLocked(String ride) {
    return 'Les inscriptions à « $ride » sont fermées';
  }

  @override
  String notifRideStarted(String ride) {
    return '« $ride » a démarré : ouvrez le mode Convoi';
  }

  @override
  String notifRideFinished(String ride) {
    return '« $ride » est terminée';
  }

  @override
  String notifRideCancelled(String ride) {
    return '« $ride » est annulée';
  }

  @override
  String notifClubJoinRequest(String who, String club) {
    return '$who demande à rejoindre $club';
  }

  @override
  String notifClubRequestApproved(String club) {
    return 'Bienvenue dans $club : votre demande est acceptée';
  }

  @override
  String notifClubRequestRejected(String club) {
    return 'Votre demande pour $club n\'a pas été retenue';
  }

  @override
  String notifClubInvitation(String who, String club) {
    return '$who vous invite à rejoindre $club';
  }

  @override
  String notifPostComment(String who) {
    return '$who a commenté votre publication';
  }

  @override
  String notifPostReaction(String who) {
    return '$who a réagi à votre publication';
  }

  @override
  String get settingsNotifications => 'Notifications';

  @override
  String get settingsSounds => 'Sons des notifications et messages';

  @override
  String get settingsSoundsHint =>
      'Quand l\'application est ouverte. Les alertes SOS sonnent toujours.';

  @override
  String get verificationTitle => 'Vérification du club';

  @override
  String get verificationAdvantagesTitle =>
      'Pourquoi faire vérifier votre club ?';

  @override
  String get verificationAdvantageBadge =>
      'Le badge « Vérifié » s\'affiche sur la fiche du club et dans la liste des clubs.';

  @override
  String get verificationAdvantageTrust =>
      'Les motards savent que votre club a été contrôlé par l\'équipe Rider Group.';

  @override
  String get verificationAdvantageName =>
      'Votre nom est protégé : en cas de litige sur le nom d\'un club, l\'équipe tranche en faveur du club vérifié.';

  @override
  String get verificationAdvantageRenewal =>
      'Le badge est valable pour une durée définie et se renouvelle sur demande.';

  @override
  String get verificationProcess =>
      'L\'équipe Rider Group examine votre demande et peut vous contacter au numéro indiqué. Vous êtes prévenu dans l\'application dès qu\'une décision est prise.';

  @override
  String get verificationOfficialName => 'Nom officiel du club';

  @override
  String get verificationContactName => 'Nom du responsable';

  @override
  String get verificationPhone => 'Numéro WhatsApp du responsable';

  @override
  String get verificationPhoneHelp =>
      'Format international, ex. +243 81 234 5678';

  @override
  String get verificationPhoneInvalid =>
      'Numéro invalide (8 à 15 chiffres, + autorisé au début)';

  @override
  String verificationDocuments(int count) {
    return 'Documents justificatifs ($count/5)';
  }

  @override
  String get verificationDocumentsHelp =>
      'Facultatif : statuts, récépissé, pièce d\'identité du responsable. Visibles uniquement par votre club et l\'équipe Rider Group.';

  @override
  String get verificationAddDocument => 'Ajouter un document';

  @override
  String verificationDocumentN(int n) {
    return 'Document $n';
  }

  @override
  String get verificationSubmit => 'Envoyer la demande';

  @override
  String get verificationRenew => 'Renouveler la vérification';

  @override
  String verificationExpiresOn(String date) {
    return 'Votre vérification expire le $date.';
  }

  @override
  String verificationValidUntil(String date) {
    return 'Vérifié jusqu\'au $date';
  }

  @override
  String get verificationRevoke => 'Retirer la vérification';

  @override
  String get verificationAdminTitle => 'Vérifications (équipe)';

  @override
  String get verificationAdminEmptyTitle => 'Aucune demande en attente';

  @override
  String get verificationAdminEmptyBody =>
      'Les nouvelles demandes de vérification apparaîtront ici.';

  @override
  String verificationOfficialNameValue(String name) {
    return 'Nom officiel : $name';
  }

  @override
  String verificationContactValue(String name) {
    return 'Responsable : $name';
  }

  @override
  String verificationRequester(String name) {
    return 'Demande envoyée par $name';
  }

  @override
  String verificationContactWhatsApp(String phone) {
    return 'WhatsApp $phone';
  }

  @override
  String get verificationApprove => 'Valider';

  @override
  String get verificationReject => 'Refuser';

  @override
  String get verificationNote => 'Note (facultative)';

  @override
  String get verificationDuration => 'Durée de la vérification';

  @override
  String verificationMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mois',
      one: '1 mois',
    );
    return '$_temp0';
  }

  @override
  String notifVerificationApproved(String club) {
    return 'Votre club $club est maintenant vérifié';
  }

  @override
  String notifVerificationRejected(String club) {
    return 'La demande de vérification de $club n\'a pas été retenue';
  }

  @override
  String notifVerificationExpiring(String club) {
    return 'La vérification de $club expire bientôt. Contactez l\'équipe Rider Group pour la renouveler.';
  }

  @override
  String notifVerificationExpired(String club) {
    return 'La vérification de $club a expiré';
  }

  @override
  String get verificationOneYear => '1 an';

  @override
  String get sosMute => 'Couper le son';

  @override
  String get mapStepStart => '1/2 · Lieu de départ';

  @override
  String get mapStepDestination => '2/2 · Lieu d\'arrivée';

  @override
  String get mapConfirmStart => 'Valider le départ';

  @override
  String get mapConfirmDestination => 'Valider l\'arrivée';

  @override
  String get mapNoDestination => 'Sans lieu d\'arrivée';

  @override
  String get rideMapPickRoute =>
      'Pointer départ et arrivée sur la carte (facultatif)';

  @override
  String get groupKindClub => 'Club';

  @override
  String get groupKindRegroupement => 'Regroupement';

  @override
  String get groupKindClubHelp =>
      'Un club : une équipe de motards avec son nom, ses règles et ses responsables.';

  @override
  String get groupKindRegroupementHelp =>
      'Un regroupement : des motards de clubs différents ou sans club qui roulent ensemble.';

  @override
  String get regroupementCreate => 'Créer le regroupement';

  @override
  String get riderVerificationCta => 'Faire vérifier mon profil';

  @override
  String get riderVerificationRenew => 'Renouveler la vérification';

  @override
  String get riderVerificationSubtitle =>
      'Badge bleu après examen par l\'équipe Rider Group';

  @override
  String get riderVerificationPending => 'Demande en cours d\'examen';

  @override
  String get riderVerificationRejected =>
      'Demande refusée : vous pouvez en faire une nouvelle';

  @override
  String get riderVerificationRealName => 'Nom réel';

  @override
  String get riderVerificationDocumentsHelp =>
      'Facultatif : une pièce d\'identité (3 photos au plus), visible seulement par l\'équipe.';

  @override
  String get riderVerificationAdvantageBadge =>
      'Un badge bleu à côté de votre nom';

  @override
  String get riderVerificationAdvantageTrust =>
      'Les autres motards savent que votre profil est authentique';

  @override
  String get verificationTabClubs => 'Clubs et regroupements';

  @override
  String get verificationTabRiders => 'Motards';

  @override
  String verificationRealNameValue(String name) {
    return 'Nom réel : $name';
  }

  @override
  String get notifRiderVerificationApproved => 'Votre profil est vérifié';

  @override
  String get notifRiderVerificationRejected =>
      'Votre demande de vérification n\'a pas été acceptée';

  @override
  String get notifRiderVerificationExpiring =>
      'La vérification de votre profil arrive bientôt à échéance';

  @override
  String get notifRiderVerificationExpired =>
      'La vérification de votre profil a pris fin';

  @override
  String get actionSearch => 'Rechercher';

  @override
  String get errorVerificationRequired => 'Réservé aux comptes vérifiés.';

  @override
  String get errorAlreadyInvited => 'Ce club est déjà invité.';

  @override
  String get errorInvalidState => 'Cette action n\'est plus possible.';

  @override
  String get eventsTitle => 'Événements moto';

  @override
  String get eventsEmptyTitle => 'Aucun événement à venir';

  @override
  String get eventsEmptyBody =>
      'Les clubs et regroupements vérifiés publient ici leurs rassemblements et sorties officielles.';

  @override
  String eventByOrganizer(String name) {
    return 'Par $name';
  }

  @override
  String eventGoingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count motards y vont',
      one: '1 motard y va',
      zero: 'Personne n\'a encore confirmé',
    );
    return '$_temp0';
  }

  @override
  String get eventNewTitle => 'Nouvel événement';

  @override
  String get eventEditTitle => 'Modifier l\'événement';

  @override
  String get eventTitle => 'Événement';

  @override
  String get eventCreate => 'Créer un événement';

  @override
  String get eventFieldTitle => 'Titre';

  @override
  String get eventFieldPlace => 'Lieu';

  @override
  String get eventFieldCity => 'Ville';

  @override
  String get eventFieldStart => 'Début';

  @override
  String get eventFieldEnd => 'Fin (facultatif)';

  @override
  String get eventNoEnd => 'Non précisée';

  @override
  String get eventFieldDescription => 'Description';

  @override
  String get eventEndBeforeStart => 'La fin doit être après le début.';

  @override
  String eventUntil(String date) {
    return 'Jusqu\'au $date';
  }

  @override
  String get eventOrganizer => 'Organisateur';

  @override
  String get eventCoOrganizer => 'Co-organisateur';

  @override
  String get eventGoing => 'J\'y vais';

  @override
  String get eventIAmGoing => 'J\'y vais ✓ (toucher pour annuler)';

  @override
  String get eventCancelled => 'Cet événement est annulé.';

  @override
  String get eventCancel => 'Annuler l\'événement';

  @override
  String get eventCancelTitle => 'Annuler l\'événement ?';

  @override
  String get eventCancelBody =>
      'Les motards inscrits seront prévenus. Cette action est définitive.';

  @override
  String get eventCover => 'Photo de couverture';

  @override
  String get eventInviteCoOrganizer => 'Inviter un co-organisateur';

  @override
  String get eventInviteSearch => 'Nom du club ou du regroupement vérifié';

  @override
  String get eventInviteNoVerified =>
      'Aucun club ou regroupement vérifié trouvé.';

  @override
  String get eventInviteSent => 'Invitation envoyée';

  @override
  String get eventInvitations => 'Invitations de co-organisation';

  @override
  String get eventInvitationPending => 'En attente de réponse';

  @override
  String get eventInvitationDeclined => 'Refusée';

  @override
  String get eventNotFound => 'Événement introuvable';

  @override
  String notifEventCoOrganizerInvitation(
    String who,
    String club,
    String title,
  ) {
    return '$who invite $club à co-organiser « $title »';
  }

  @override
  String notifEventCoOrganizerAccepted(String club, String title) {
    return '$club co-organise « $title »';
  }

  @override
  String notifEventCoOrganizerDeclined(String club, String title) {
    return '$club a décliné la co-organisation de « $title »';
  }

  @override
  String notifEventCancelled(String title) {
    return 'L\'événement « $title » est annulé';
  }

  @override
  String get listingBump => 'Réactualiser l\'annonce';

  @override
  String get listingBumpHelp =>
      'Remonte votre annonce en tête du marketplace (une fois par 24 h).';

  @override
  String get listingBumpWait =>
      'Déjà réactualisée : de nouveau possible 24 h après.';

  @override
  String get listingBumped => 'Annonce remontée en tête';

  @override
  String get errorShopNameTaken => 'Ce nom de boutique est déjà utilisé.';

  @override
  String get shopsTitle => 'Boutiques';

  @override
  String get shopsSearch => 'Rechercher une boutique (nom, ville)';

  @override
  String get shopsEmptyTitle => 'Aucune boutique';

  @override
  String get shopsEmptyBody =>
      'Les motards vérifiés peuvent ouvrir une boutique pour regrouper leurs annonces.';

  @override
  String shopListingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count annonces',
      one: '1 annonce',
      zero: 'Aucune annonce',
    );
    return '$_temp0';
  }

  @override
  String get shopTitle => 'Boutique';

  @override
  String get shopNotFound => 'Boutique introuvable';

  @override
  String shopOwner(String name) {
    return 'Tenue par $name';
  }

  @override
  String get shopInactive =>
      'Votre boutique n\'est pas visible des autres motards : votre vérification a pris fin ou l\'équipe l\'a suspendue.';

  @override
  String get shopEdit => 'Modifier ma boutique';

  @override
  String get shopWhatsApp => 'WhatsApp';

  @override
  String get shopMessage => 'Écrire';

  @override
  String get shopMine => 'Ma boutique';

  @override
  String get shopMineSubtitle => 'Regroupez vos annonces sous votre enseigne';

  @override
  String get shopVerifiedOnlyTitle => 'Réservé aux motards vérifiés';

  @override
  String get shopVerifiedOnlyBody =>
      'Faites d\'abord vérifier votre profil : après examen par l\'équipe Rider Group, vous pourrez ouvrir votre boutique.';

  @override
  String get shopIntro =>
      'Votre boutique présente toutes vos annonces du marketplace sous votre enseigne. Les acheteurs vous contactent directement : rien ne se paie dans l\'application.';

  @override
  String get shopLogo => 'Logo (toucher pour changer)';

  @override
  String get shopFieldName => 'Nom de la boutique';

  @override
  String get shopFieldArea => 'Quartier (facultatif)';

  @override
  String get shopFieldPhone => 'Numéro WhatsApp (facultatif)';

  @override
  String get shopFieldPhoneHelp => 'Affiché aux acheteurs pour vous contacter';

  @override
  String get shopOpen => 'Ouvrir ma boutique';

  @override
  String get shopSaved => 'Boutique enregistrée';

  @override
  String get shopDelete => 'Fermer ma boutique';

  @override
  String get shopDeleteTitle => 'Fermer la boutique ?';

  @override
  String get shopDeleteBody => 'Vos annonces restent sur le marketplace.';

  @override
  String get shopSee => 'Voir sa boutique';

  @override
  String get chatWallpaper => 'Fond d\'écran';

  @override
  String get chatWallpaperHelp => 'Seulement pour vous, sur ce téléphone.';

  @override
  String get chatWallpaperPhoto => 'Choisir une photo';

  @override
  String get privacyAvatarTitle => 'Qui voit ma photo de profil';

  @override
  String get privacyAvatarEveryone => 'Tous';

  @override
  String get privacyAvatarClubs => 'Mes clubs';

  @override
  String get privacyAvatarNobody => 'Personne';

  @override
  String get privacyAvatarHelp =>
      'Les autres voient votre initiale à la place. L\'équipe Rider Group peut la voir pour la modération.';

  @override
  String get feedbackSection => 'Aide';

  @override
  String get feedbackTitle => 'Signaler un problème ou une suggestion';

  @override
  String get feedbackSubtitle =>
      'Votre message va directement à l\'équipe Rider Group';

  @override
  String get feedbackIntro =>
      'Un bug, un écran qui plante, une idée pour améliorer Rider Group ? Écrivez-nous : l\'équipe lit chaque message.';

  @override
  String get feedbackProblem => 'Problème';

  @override
  String get feedbackSuggestion => 'Suggestion';

  @override
  String get feedbackProblemHint => 'Que s\'est-il passé ? Sur quel écran ?';

  @override
  String get feedbackSuggestionHint => 'Votre idée';

  @override
  String feedbackVersionNote(String version) {
    return 'La version de l\'application ($version) est jointe pour nous aider.';
  }

  @override
  String get feedbackSend => 'Envoyer';

  @override
  String get feedbackSent => 'Merci ! Message envoyé à l\'équipe.';

  @override
  String get feedbackTab => 'Retours';

  @override
  String get feedbackEmpty => 'Aucun message en attente';

  @override
  String get feedbackHandled => 'Traité';

  @override
  String homeHello(String name) {
    return 'Salut, $name 👋';
  }

  @override
  String get homeTagline => 'Prêt pour la prochaine sortie ?';

  @override
  String get homeHeroCta => 'Trouver une balade';

  @override
  String get riderVerificationTitle => 'Vérification de mon profil';

  @override
  String get regroupementVerificationTitle => 'Vérification du regroupement';

  @override
  String get riderVerificationAdvantagesTitle =>
      'Pourquoi faire vérifier votre profil ?';

  @override
  String get regroupementVerificationAdvantagesTitle =>
      'Pourquoi faire vérifier votre regroupement ?';

  @override
  String get riderVerificationAdvantageGroups =>
      'Vous pouvez créer un club ou un regroupement';

  @override
  String get riderVerificationAdvantageShop =>
      'Vous pouvez ouvrir une boutique et réactualiser vos annonces';

  @override
  String get riderVerificationProcess =>
      'Cette vérification concerne VOTRE personne, pas un club. L\'équipe Rider Group confirme votre identité et peut vous contacter sur WhatsApp. Vous êtes prévenu dans l\'application dès qu\'une décision est prise.';

  @override
  String get riderVerificationSent =>
      'Demande de vérification de votre profil envoyée';

  @override
  String get riderVerificationForGroup =>
      'Pour créer un club ou un regroupement, faites d\'abord vérifier votre profil. Cela confirme votre identité et empêche quiconque d\'usurper le nom d\'un club ou d\'un regroupement existant.';

  @override
  String get groupCreateVerifiedOnlyTitle => 'Profil vérifié requis';

  @override
  String get groupCreateVerifiedOnlyBody =>
      'Seuls les motards vérifiés peuvent créer un club ou un regroupement : cela confirme l\'identité du fondateur et protège les groupes existants contre l\'usurpation.';

  @override
  String get errorDeletionReviewRequired =>
      'Un club vérifié ne se supprime qu\'après examen par l\'équipe.';

  @override
  String get errorDeletionPending =>
      'Une demande de suppression est déjà en cours.';

  @override
  String get clubDeletionRequestTitle => 'Demander la suppression';

  @override
  String get clubDeletionReason => 'Pourquoi voulez-vous supprimer ce groupe ?';

  @override
  String get clubDeletionSend => 'Envoyer la demande';

  @override
  String get clubDeletionSent =>
      'Demande envoyée : l\'équipe Rider Group va l\'examiner.';

  @override
  String get clubDeletionPendingTitle => 'Suppression demandée';

  @override
  String clubDeletionPendingBody(String date) {
    return 'L\'équipe Rider Group examine la demande. Sans décision, le groupe sera supprimé automatiquement le $date.';
  }

  @override
  String get clubDeletionCancel => 'Annuler la demande';

  @override
  String get clubDeletionCancelled => 'Demande de suppression annulée';

  @override
  String get deletionTab => 'Suppressions';

  @override
  String get deletionEmpty => 'Aucune demande de suppression';

  @override
  String get deletionReasonLabel => 'Raison donnée :';

  @override
  String deletionAutoOn(String date) {
    return 'Suppression automatique le $date sans décision';
  }

  @override
  String get deletionApprove => 'Supprimer';

  @override
  String get deletionReject => 'Refuser';

  @override
  String notifClubDeletionRequested(String who, String club, String reason) {
    return '$who demande la suppression de $club : « $reason »';
  }

  @override
  String notifClubDeletionApproved(String club) {
    return 'Le groupe $club a été supprimé après examen';
  }

  @override
  String notifClubDeletionRejected(String club) {
    return 'La suppression de $club a été refusée par l\'équipe';
  }

  @override
  String notifClubDeletionAuto(String club) {
    return 'Le groupe $club a été supprimé (15 jours sans décision)';
  }

  @override
  String get mapStepPlace => 'Lieu de l\'événement';

  @override
  String get mapConfirmPlace => 'Valider ce lieu';

  @override
  String get eventPointOnMap => 'Pointer le lieu sur la carte';

  @override
  String get eventPointPicked => 'Lieu pointé sur la carte ✓';

  @override
  String get eventPointHelp =>
      'Facultatif : les motards pourront ouvrir l\'itinéraire';

  @override
  String get eventSeeOnMap => 'Carte';

  @override
  String get shopSuspend => 'Suspendre la boutique';

  @override
  String get shopRestore => 'Rétablir la boutique';

  @override
  String get shopSuspendReason => 'Raison (envoyée au propriétaire)';

  @override
  String get shopSuspendedDone => 'Boutique suspendue';

  @override
  String get shopRestored => 'Boutique rétablie';

  @override
  String get shopSuspendedNotice =>
      'Cette boutique est suspendue par l\'équipe Rider Group : seuls son propriétaire et l\'équipe la voient.';

  @override
  String notifShopSuspended(String name, String note) {
    return 'Votre boutique $name a été suspendue par l\'équipe. $note';
  }

  @override
  String notifShopRestored(String name) {
    return 'Votre boutique $name est de nouveau visible';
  }

  @override
  String get garageKindOil => 'Vidange';

  @override
  String get garageKindTires => 'Pneus';

  @override
  String get garageKindBrakes => 'Freins';

  @override
  String get garageKindChain => 'Chaîne';

  @override
  String get garageKindService => 'Révision';

  @override
  String get garageKindBattery => 'Batterie';

  @override
  String get garageKindInsurance => 'Assurance';

  @override
  String get garageKindInspection => 'Contrôle technique';

  @override
  String get garageKindOther => 'Autre';

  @override
  String garageKmLeft(String km) {
    return 'dans $km';
  }

  @override
  String get garageKmOverdue => 'kilométrage dépassé';

  @override
  String garageDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'dans $count jours',
      one: 'demain',
      zero: 'aujourd\'hui',
    );
    return '$_temp0';
  }

  @override
  String get garageDaysOverdue => 'date dépassée';

  @override
  String get garageReminders => 'Rappels';

  @override
  String get garageAddMoto => 'Ajouter une moto';

  @override
  String get garageEditMoto => 'Modifier la moto';

  @override
  String garageSummary(int motos, int due) {
    String _temp0 = intl.Intl.pluralLogic(
      motos,
      locale: localeName,
      other: '$motos motos',
      one: '1 moto',
    );
    String _temp1 = intl.Intl.pluralLogic(
      due,
      locale: localeName,
      other: '$due rappels à traiter',
      one: '1 rappel à traiter',
      zero: 'aucun rappel à traiter',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get garagePrimary => 'Moto principale';

  @override
  String get garagePrimaryHelp => 'Celle que vous utilisez le plus';

  @override
  String garagePlateValue(String plate) {
    return 'Plaque $plate';
  }

  @override
  String garageReminderCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rappels',
      one: '1 rappel',
    );
    return '$_temp0';
  }

  @override
  String get garageAddPhoto => 'Ajouter une photo';

  @override
  String get garageBrand => 'Marque';

  @override
  String get garageModel => 'Modèle';

  @override
  String get garageYear => 'Année';

  @override
  String get garageYearShort => 'année';

  @override
  String get garageCc => 'Cylindrée (cm³)';

  @override
  String get garageColor => 'Couleur';

  @override
  String get garagePlate => 'Plaque';

  @override
  String get garageOdometer => 'Kilométrage';

  @override
  String get garageShowInSos => 'Montrer dans mes alertes SOS';

  @override
  String get garageShowInSosHelp =>
      'Modèle, couleur, plaque et photo, pour vous retrouver';

  @override
  String get garagePrivacyNote =>
      'Votre garage est privé. Seule votre moto principale, si vous l\'acceptez, est montrée aux motards de votre balade, et seulement pendant une alerte SOS.';

  @override
  String get garageSaveMoto => 'Enregistrer la moto';

  @override
  String get garageMotoNotFound => 'Moto introuvable';

  @override
  String get garageDeleteMotoTitle => 'Supprimer la moto ?';

  @override
  String garageDeleteMotoBody(String name) {
    return '$name, son historique d\'entretien et ses rappels seront supprimés.';
  }

  @override
  String get garageNextReminders => 'Prochains rappels';

  @override
  String get garageNoReminders => 'Aucun rappel';

  @override
  String get garageHistory => 'Historique d\'entretien';

  @override
  String get garageNoHistory => 'Aucun entretien enregistré';

  @override
  String get garageDeleteRecord => 'Supprimer cet entretien ?';

  @override
  String get garageAddMaintenance => 'Ajouter un entretien';

  @override
  String get garageNewMaintenance => 'Nouvel entretien';

  @override
  String get garageMaintenanceType => 'Type d\'entretien';

  @override
  String get garageDate => 'Date';

  @override
  String garageCurrentKm(String km) {
    return 'Compteur actuel : $km';
  }

  @override
  String get garageCost => 'Coût (facultatif)';

  @override
  String get garageGarage => 'Garage ou mécanicien (facultatif)';

  @override
  String get garageNote => 'Note (facultatif)';

  @override
  String garageRemindNext(String kind) {
    return 'Me rappeler : $kind';
  }

  @override
  String get garageRemindNextHelp =>
      'Le prochain rappel est créé avec l\'intervalle habituel';

  @override
  String get garageAddInvoice => 'Ajouter la photo de la facture';

  @override
  String get garageInvoiceAdded => 'Facture ajoutée';

  @override
  String get garageSaveMaintenance => 'Enregistrer l\'entretien';

  @override
  String get garageAddReminder => 'Ajouter un rappel';

  @override
  String get garageRemindersHelp =>
      'Vous recevez une notification 7 jours avant une date, ou quand le kilométrage approche du seuil.';

  @override
  String get garageDueSoon => 'À traiter bientôt';

  @override
  String get garageUpcoming => 'À venir';

  @override
  String get garageDone => 'C\'est fait';

  @override
  String get garageSnooze => 'Reporter';

  @override
  String get garageReminderNeedsDue => 'Indiquez une date ou un kilométrage.';

  @override
  String get garageMoto => 'Moto';

  @override
  String get garageDueDate => 'Date d\'échéance (facultatif)';

  @override
  String get garageDueKm => 'À quel kilométrage ? (facultatif)';

  @override
  String get garageSosHisMoto => 'SA MOTO';

  @override
  String notifMaintenanceReminder(String what, String moto) {
    return 'Rappel : $what pour votre $moto';
  }

  @override
  String get soloTitle => 'Mode solo';

  @override
  String get soloSubtitle => 'Rentrer seul, suivi par un proche';

  @override
  String get soloContactsTitle => 'Mes proches';

  @override
  String get soloWatching => 'Trajets que je suis';

  @override
  String soloTravelerTitle(String name) {
    return '$name rentre seul';
  }

  @override
  String soloTravelerTo(String name, String destination) {
    return '$name rentre seul · $destination';
  }

  @override
  String get soloMaxWatchers => 'Deux proches au plus.';

  @override
  String get soloPickWatcher => 'Choisissez au moins un proche.';

  @override
  String get soloLocationDenied =>
      'Position non autorisée : vos proches ne verront pas votre position.';

  @override
  String get soloStarted => 'Bonne route ! Vos proches sont prévenus.';

  @override
  String get soloIntro =>
      'Vous rentrez seul ? Vos proches sont prévenus de votre départ. Touchez « Je suis arrivé » une fois chez vous. Sans nouvelles à l\'heure prévue, ils pourront vous en demander.';

  @override
  String get soloWhoWatches => 'Qui suit mon trajet ? (1 ou 2)';

  @override
  String get soloNoContacts =>
      'Aucun proche pour l\'instant. Ajoutez un motard : il devra accepter de suivre vos trajets.';

  @override
  String get soloAddContact => 'Ajouter un proche';

  @override
  String get soloDestination => 'Où allez-vous ? (facultatif, ex. Maison)';

  @override
  String get soloArrivalIn => 'Arrivée prévue dans';

  @override
  String soloExpectedAt(String time) {
    return 'Arrivée prévue à $time';
  }

  @override
  String get soloShareLocation => 'Partager ma position pendant le trajet';

  @override
  String get soloShareLocationHelp =>
      'Seuls vos proches la voient, pendant le trajet ; elle est effacée à l\'arrivée.';

  @override
  String get soloStart => 'Partir en mode solo';

  @override
  String get soloNoFix =>
      'Position introuvable pour l\'instant. Réessayez dans un endroit dégagé.';

  @override
  String get soloPositionSent => 'Position envoyée à vos proches.';

  @override
  String get soloCancelTitle => 'Annuler le trajet ?';

  @override
  String get soloCancelBody =>
      'Vos proches seront prévenus que le trajet est annulé.';

  @override
  String get soloCancel => 'Annuler le trajet';

  @override
  String get soloCancelled => 'Trajet annulé.';

  @override
  String get soloActiveTitle => 'Trajet solo en cours';

  @override
  String soloActiveTo(String destination) {
    return 'Trajet solo vers : $destination';
  }

  @override
  String soloWatchedBy(String names) {
    return 'Suivi par $names';
  }

  @override
  String get soloLateMine =>
      'Heure dépassée : confirmez votre arrivée ou rassurez vos proches.';

  @override
  String get soloArrived => 'Je suis arrivé';

  @override
  String get soloArrivedDone => 'Bien arrivé ! Vos proches sont prévenus.';

  @override
  String get soloImOk => 'Je vais bien, encore en route (+15 min)';

  @override
  String get soloOkDone => 'Vos proches sont rassurés.';

  @override
  String get soloSendPosition => 'Envoyer ma position à mes proches';

  @override
  String get soloSharingOn => 'Position partagée avec vos proches.';

  @override
  String get soloSharingOff => 'Position plus partagée.';

  @override
  String get soloKeepOpen =>
      'Gardez Rider Group ouvert : le téléphone peut couper l\'envoi écran éteint.';

  @override
  String soloStatusArrived(String time) {
    return 'Bien arrivé à $time';
  }

  @override
  String get soloStatusCancelled => 'Trajet annulé';

  @override
  String get soloStatusExpired => 'Trajet terminé';

  @override
  String soloStatusLate(String time) {
    return 'Pas encore arrivé (prévu à $time)';
  }

  @override
  String soloStatusOnTheWay(String time) {
    return 'En route · arrivée prévue à $time';
  }

  @override
  String get soloAskSent => 'Demande envoyée.';

  @override
  String get soloTripNotFound => 'Trajet introuvable';

  @override
  String get soloTripNotFoundBody =>
      'Ce trajet est terminé depuis longtemps, ou vous ne le suivez plus.';

  @override
  String soloStartedAt(String time) {
    return 'Parti à $time';
  }

  @override
  String soloLastNews(String ago) {
    return 'Dernières nouvelles : $ago';
  }

  @override
  String soloLastPosition(String ago) {
    return 'Dernière position : $ago';
  }

  @override
  String get soloNoPosition => 'Position non partagée';

  @override
  String get soloSharingLive => 'Partage en cours pendant le trajet';

  @override
  String get soloOpenMap => 'Carte';

  @override
  String get soloAskNews => 'Demander de ses nouvelles';

  @override
  String get soloAskPosition => 'Demander sa position';

  @override
  String get soloLateHelp =>
      'Sans réponse, essayez de l\'appeler. En cas de doute sérieux, prévenez les secours.';

  @override
  String soloCallEmergency(String number) {
    return 'Appeler le $number';
  }

  @override
  String soloContactRequested(String name) {
    return 'Demande envoyée à $name.';
  }

  @override
  String get soloContactsIntro =>
      'Vos proches sont prévenus quand vous partez et arrivez en mode solo. Chacun doit accepter.';

  @override
  String get soloContactSearch => 'Chercher un motard';

  @override
  String get soloMyContacts => 'Suivent mes trajets';

  @override
  String get soloMyContactsEmpty => 'Personne pour l\'instant.';

  @override
  String get soloContactAccepted => 'A accepté';

  @override
  String get soloContactPending => 'En attente de réponse';

  @override
  String get soloIWatch => 'Je suis le proche de';

  @override
  String get soloIWatchAccepted => 'Vous suivez ses trajets solo';

  @override
  String soloContactAsk(String name) {
    return '$name vous demande de suivre ses trajets en mode solo.';
  }

  @override
  String get soloRemoveContact => 'Retirer';

  @override
  String get soloHomeMineLate => 'Heure dépassée : êtes-vous bien arrivé ?';

  @override
  String soloHomeMine(String time) {
    return 'Trajet solo · arrivée prévue à $time';
  }

  @override
  String get errorSoloAlreadyActive =>
      'Vous avez déjà un trajet solo en cours.';

  @override
  String notifSoloContactRequest(String who) {
    return '$who vous demande de suivre ses trajets en mode solo';
  }

  @override
  String notifSoloContactAccepted(String who) {
    return '$who suivra vos trajets en mode solo';
  }

  @override
  String notifSoloTripStarted(String who, String time) {
    return '$who rentre seul, arrivée prévue à $time';
  }

  @override
  String notifSoloTripArrived(String who) {
    return '$who est bien arrivé ✅';
  }

  @override
  String notifSoloTripCancelled(String who) {
    return '$who a annulé son trajet solo';
  }

  @override
  String notifSoloTripOverdue(String who) {
    return '$who n\'a pas encore confirmé son arrivée';
  }

  @override
  String notifSoloTripNoNews(String who) {
    return 'Toujours sans nouvelles de $who';
  }

  @override
  String get notifSoloCheckIn =>
      'Êtes-vous bien arrivé ? Rassurez vos proches.';

  @override
  String notifSoloNewsRequest(String who) {
    return '$who demande de vos nouvelles';
  }

  @override
  String notifSoloPositionRequest(String who) {
    return '$who demande votre position';
  }

  @override
  String notifSoloPositionShared(String who) {
    return '$who a envoyé sa position';
  }

  @override
  String notifSoloOk(String who) {
    return '$who va bien, encore en route';
  }

  @override
  String get badgesTitle => 'Mes badges';

  @override
  String badgesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count badges',
      one: '1 badge',
    );
    return '$_temp0';
  }

  @override
  String get badgesNoneYet =>
      'Pas encore de badge : participez à une balade pour obtenir le premier.';

  @override
  String badgesSummary(int earned, int total) {
    return '$earned obtenus sur $total';
  }

  @override
  String get badgesEarned => 'Obtenus';

  @override
  String get badgesNext => 'Les prochains';

  @override
  String get badgesNoRanking =>
      'Pas de classement entre motards : les badges récompensent la participation, la sécurité et les longues balades, jamais la vitesse.';

  @override
  String get challengesTitle => 'Défis';

  @override
  String challengesRunning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count défis en cours',
      one: '1 défi en cours',
    );
    return '$_temp0';
  }

  @override
  String get challengesNoneRunning => 'Aucun défi en cours';

  @override
  String get challengesEmptyTitle => 'Pas de défi pour l\'instant';

  @override
  String get challengesEmptyBody =>
      'L\'équipe Rider Group propose régulièrement des défis. Vous serez prévenu.';

  @override
  String get challengesHelp =>
      'Les défis comptent ce que vous faites dans l\'application : balades terminées, distance des balades, entretiens, trajets solo, événements, publications. Jamais la vitesse.';

  @override
  String get challengeDone => 'Réussi';

  @override
  String get challengeEnded => 'Terminé';

  @override
  String get challengeRunning => 'En cours';

  @override
  String challengeDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'encore $days jours',
      one: 'encore 1 jour',
      zero: 'dernier jour',
    );
    return '$_temp0';
  }

  @override
  String get suspensionForever => 'Compte suspendu';

  @override
  String suspensionUntil(String date) {
    return 'Compte suspendu jusqu\'au $date';
  }

  @override
  String suspensionReason(String reason) {
    return 'Raison : $reason';
  }

  @override
  String get suspensionHelp =>
      'Vous pouvez lire et utiliser le SOS, mais pas publier, écrire ni rejoindre de balade.';

  @override
  String get errorAccountSuspended =>
      'Votre compte est suspendu : cette action n\'est pas possible pour l\'instant.';

  @override
  String get postOfficialAuthor => 'Équipe Rider Group';

  @override
  String notifBadgeAwarded(String title) {
    return 'Nouveau badge : $title 🏅';
  }

  @override
  String notifChallengeStarted(String title) {
    return 'Nouveau défi : $title';
  }

  @override
  String notifAccountSuspended(String reason) {
    return 'Votre compte est suspendu. Raison : $reason';
  }

  @override
  String get notifAccountRestored => 'Votre compte est rétabli.';

  @override
  String get legalPrivacy => 'Politique de confidentialité';

  @override
  String get legalTerms => 'Conditions d\'utilisation';

  @override
  String get legalContact => 'Contact';

  @override
  String get signUpAccept =>
      'J\'ai 16 ans ou plus et j\'accepte les conditions d\'utilisation (tolérance zéro pour les contenus abusifs) et la politique de confidentialité.';

  @override
  String get signUpMustAccept =>
      'Cochez la case pour accepter les conditions d\'utilisation et la politique de confidentialité.';

  @override
  String get guideTitle => 'Guide d\'utilisation';

  @override
  String get guideSubtitle => 'Toutes les fonctionnalités expliquées pas à pas';

  @override
  String get cityAll => 'Toute la RDC';

  @override
  String cityMine(String city) {
    return 'Ma ville · $city';
  }

  @override
  String get chooseCityTitle => 'Dans quelle ville roulez-vous ?';

  @override
  String get chooseCityBody =>
      'Les balades, événements et annonces de votre ville s\'afficheront en premier. Vous pourrez toujours voir toute la RDC, et changer de ville dans votre profil.';

  @override
  String get chooseCityOther => 'Autre ville';

  @override
  String get chooseCityRequired => 'Indiquez votre ville.';

  @override
  String get errorAccountTooNew =>
      'Votre compte doit avoir au moins 7 jours pour publier une annonce.';

  @override
  String get errorWeeklyListingLimit =>
      'Limite atteinte : 5 nouvelles annonces par semaine sans profil vérifié. Faites vérifier votre profil pour vendre davantage.';

  @override
  String get listingMotoVerifiedOnly =>
      'La vente de motos est réservée aux motards vérifiés.';

  @override
  String get listingSellerNotVerified => 'Vendeur non vérifié';

  @override
  String get listingScamWarning =>
      'Ne payez jamais d\'avance : voyez l\'objet et le vendeur avant de payer.';

  @override
  String get rideStatusExpired => 'Expirée';

  @override
  String get rideExpiredBody =>
      'Cette balade n\'a pas été démarrée à la date prévue. Organisez-en une nouvelle si la sortie est reportée.';

  @override
  String notifRideExpired(String ride) {
    return '« $ride » n\'a pas été démarrée à la date prévue : elle est expirée.';
  }

  @override
  String get chatPhoto => '📷 Photo';

  @override
  String get chatAddPhoto => 'Envoyer une photo';

  @override
  String get chatPhotoSending => 'Envoi de la photo…';

  @override
  String get chatSeeClub => 'Voir le club';

  @override
  String get chatBadgeRide => 'Balade';

  @override
  String get chatBadgeGroup => 'Groupe';

  @override
  String get openSphereSignature => 'by OpenSphere';

  @override
  String get chatBadgeClub => 'Club';

  @override
  String get regroupementCreateTitle => 'Créer un regroupement moto';

  @override
  String get groupCreateFab => 'Créer';

  @override
  String get groupCreateSheetTitle => 'Que voulez-vous créer ?';

  @override
  String get groupCreateCardTitle => 'Créer un club ou un regroupement moto';

  @override
  String get clubImageUpdated => 'Photo du club mise à jour';

  @override
  String get clubChat => 'Discussion du club';

  @override
  String get clubBanMember => 'Bannir du club';

  @override
  String clubBanTitle(String name) {
    return 'Bannir $name ?';
  }

  @override
  String get clubBanReason =>
      'Raison (facultatif, visible des responsables seulement)';

  @override
  String get clubBanConfirm => 'Bannir';

  @override
  String clubBanDone(String name) {
    return '$name est banni du club';
  }

  @override
  String clubBansTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count motards bannis',
      one: '1 motard banni',
      zero: 'Aucun motard banni',
    );
    return '$_temp0';
  }

  @override
  String get clubBansHelp =>
      'Ils ne peuvent plus rejoindre le club, le demander, ni y être invités.';

  @override
  String get clubBansEmpty => 'Personne n\'est banni.';

  @override
  String get clubUnban => 'Lever';

  @override
  String clubUnbanDone(String name) {
    return 'Bannissement de $name levé';
  }

  @override
  String get clubCoverChange => 'Changer la photo de couverture';

  @override
  String get clubLogoChange => 'Changer la photo de profil du club';

  @override
  String get clubNewPostHint => 'Quoi de neuf dans le club ?';

  @override
  String get clubNewPostShort => 'Publier';

  @override
  String get errorJoinNotAllowed => 'Vous ne pouvez pas rejoindre ce groupe.';

  @override
  String get errorUserBanned =>
      'Ce motard est banni de ce club. Levez d\'abord le bannissement.';

  @override
  String get settingsWebPush => 'Notifications sur ce navigateur';

  @override
  String get settingsWebPushHint =>
      'Recevez les alertes (balades, messages du club, SOS…) même quand l\'onglet est fermé.';

  @override
  String get settingsWebPushOn => 'Activées sur ce navigateur ✅';

  @override
  String get settingsWebPushRefused =>
      'Autorisation refusée ou impossible. Sur iPhone : ajoutez d\'abord Rider Group à l\'écran d\'accueil (Partager → Sur l\'écran d\'accueil), puis réessayez depuis l\'icône.';

  @override
  String get settingsWebPushUnavailable =>
      'Pas encore disponibles dans cette version web.';

  @override
  String get settingsWebPushEnable => 'Activer';

  @override
  String settingsWebPushError(String detail) {
    return 'Activation impossible ($detail). Réessayez ; si le problème continue, envoyez une capture de cet écran.';
  }

  @override
  String get shareAction => 'Partager';

  @override
  String get shareTitle => 'Partager sur…';

  @override
  String get shareWhatsApp => 'WhatsApp';

  @override
  String get shareFacebook => 'Facebook';

  @override
  String get shareCopyLink => 'Copier le lien';

  @override
  String get shareMore => 'Autres applications';

  @override
  String get shareLinkCopied =>
      'Lien copié. Collez-le dans WhatsApp, Facebook…';

  @override
  String shareClubMessage(String name) {
    return 'Rejoins le club $name sur Rider Group 🏍️';
  }

  @override
  String shareRideMessage(String title) {
    return 'Balade « $title » sur Rider Group : rejoins le convoi 🏍️';
  }

  @override
  String sharePostMessage(String author) {
    return 'Regarde la publication de $author sur Rider Group 🏍️';
  }
}
