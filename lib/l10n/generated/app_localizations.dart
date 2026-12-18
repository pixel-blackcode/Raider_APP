import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_fr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('fr')];

  /// No description provided for @appTitle.
  ///
  /// In fr, this message translates to:
  /// **'Rider Group'**
  String get appTitle;

  /// No description provided for @navHome.
  ///
  /// In fr, this message translates to:
  /// **'Accueil'**
  String get navHome;

  /// No description provided for @navRides.
  ///
  /// In fr, this message translates to:
  /// **'Balades'**
  String get navRides;

  /// No description provided for @navClubs.
  ///
  /// In fr, this message translates to:
  /// **'Clubs'**
  String get navClubs;

  /// No description provided for @navMessages.
  ///
  /// In fr, this message translates to:
  /// **'Messages'**
  String get navMessages;

  /// No description provided for @navProfile.
  ///
  /// In fr, this message translates to:
  /// **'Profil'**
  String get navProfile;

  /// No description provided for @comingSoon.
  ///
  /// In fr, this message translates to:
  /// **'Bientôt disponible'**
  String get comingSoon;

  /// No description provided for @homeWelcomeTitle.
  ///
  /// In fr, this message translates to:
  /// **'Bienvenue sur Rider Group'**
  String get homeWelcomeTitle;

  /// No description provided for @homeWelcomeBody.
  ///
  /// In fr, this message translates to:
  /// **'La communauté des motards de la RDC : clubs, balades, entraide et passion.'**
  String get homeWelcomeBody;

  /// No description provided for @homeUpcomingRides.
  ///
  /// In fr, this message translates to:
  /// **'Prochaines balades'**
  String get homeUpcomingRides;

  /// No description provided for @homeClubs.
  ///
  /// In fr, this message translates to:
  /// **'Clubs à découvrir'**
  String get homeClubs;

  /// No description provided for @homeCommunity.
  ///
  /// In fr, this message translates to:
  /// **'Fil de la communauté'**
  String get homeCommunity;

  /// No description provided for @homeShortcuts.
  ///
  /// In fr, this message translates to:
  /// **'Accès rapides'**
  String get homeShortcuts;

  /// No description provided for @homeNoRides.
  ///
  /// In fr, this message translates to:
  /// **'Aucune balade à venir pour le moment.'**
  String get homeNoRides;

  /// No description provided for @homeNoClubs.
  ///
  /// In fr, this message translates to:
  /// **'Aucun club à afficher pour le moment.'**
  String get homeNoClubs;

  /// No description provided for @homeNoPosts.
  ///
  /// In fr, this message translates to:
  /// **'Aucune publication pour le moment.'**
  String get homeNoPosts;

  /// No description provided for @garageTitle.
  ///
  /// In fr, this message translates to:
  /// **'Mon garage'**
  String get garageTitle;

  /// No description provided for @garageSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Vos motos et leur entretien'**
  String get garageSubtitle;

  /// No description provided for @garageEmptyTitle.
  ///
  /// In fr, this message translates to:
  /// **'Votre garage est vide'**
  String get garageEmptyTitle;

  /// No description provided for @garageEmptyBody.
  ///
  /// In fr, this message translates to:
  /// **'Ajoutez votre moto pour suivre son kilométrage, son entretien et recevoir des rappels. Ces informations restent privées.'**
  String get garageEmptyBody;

  /// No description provided for @marketplaceTitle.
  ///
  /// In fr, this message translates to:
  /// **'Marketplace'**
  String get marketplaceTitle;

  /// No description provided for @marketplaceSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Motos, pièces et équipements'**
  String get marketplaceSubtitle;

  /// No description provided for @marketplaceEmptyTitle.
  ///
  /// In fr, this message translates to:
  /// **'Aucune annonce'**
  String get marketplaceEmptyTitle;

  /// No description provided for @marketplaceEmptyBody.
  ///
  /// In fr, this message translates to:
  /// **'Aucune annonce ne correspond. Touchez « Vendre » pour publier la vôtre.'**
  String get marketplaceEmptyBody;

  /// No description provided for @ridesTitle.
  ///
  /// In fr, this message translates to:
  /// **'Balades'**
  String get ridesTitle;

  /// No description provided for @ridesEmptyTitle.
  ///
  /// In fr, this message translates to:
  /// **'Aucune balade pour le moment'**
  String get ridesEmptyTitle;

  /// No description provided for @ridesEmptyBody.
  ///
  /// In fr, this message translates to:
  /// **'Vous pourrez bientôt créer, rechercher et rejoindre des balades, seul ou avec votre club.'**
  String get ridesEmptyBody;

  /// No description provided for @clubsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Clubs'**
  String get clubsTitle;

  /// No description provided for @clubsEmptyTitle.
  ///
  /// In fr, this message translates to:
  /// **'Aucun club pour le moment'**
  String get clubsEmptyTitle;

  /// No description provided for @clubsEmptyBody.
  ///
  /// In fr, this message translates to:
  /// **'Vous pourrez bientôt créer un club ou rejoindre des clubs publics et privés.'**
  String get clubsEmptyBody;

  /// No description provided for @messagesTitle.
  ///
  /// In fr, this message translates to:
  /// **'Messages'**
  String get messagesTitle;

  /// No description provided for @messagesEmptyTitle.
  ///
  /// In fr, this message translates to:
  /// **'Aucune conversation'**
  String get messagesEmptyTitle;

  /// No description provided for @messagesEmptyBody.
  ///
  /// In fr, this message translates to:
  /// **'La messagerie privée, les groupes et les discussions de balade arrivent bientôt.'**
  String get messagesEmptyBody;

  /// No description provided for @profileTitle.
  ///
  /// In fr, this message translates to:
  /// **'Profil'**
  String get profileTitle;

  /// No description provided for @profileSignedOutTitle.
  ///
  /// In fr, this message translates to:
  /// **'Vous n\'êtes pas connecté'**
  String get profileSignedOutTitle;

  /// No description provided for @profileSignedOutBody.
  ///
  /// In fr, this message translates to:
  /// **'Connectez-vous pour accéder à votre profil.'**
  String get profileSignedOutBody;

  /// No description provided for @settingsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Paramètres'**
  String get settingsTitle;

  /// No description provided for @settingsAppearance.
  ///
  /// In fr, this message translates to:
  /// **'Apparence'**
  String get settingsAppearance;

  /// No description provided for @settingsThemeSystem.
  ///
  /// In fr, this message translates to:
  /// **'Système'**
  String get settingsThemeSystem;

  /// No description provided for @settingsThemeLight.
  ///
  /// In fr, this message translates to:
  /// **'Clair'**
  String get settingsThemeLight;

  /// No description provided for @settingsThemeDark.
  ///
  /// In fr, this message translates to:
  /// **'Sombre'**
  String get settingsThemeDark;

  /// No description provided for @settingsServer.
  ///
  /// In fr, this message translates to:
  /// **'Serveur'**
  String get settingsServer;

  /// No description provided for @settingsAbout.
  ///
  /// In fr, this message translates to:
  /// **'À propos'**
  String get settingsAbout;

  /// No description provided for @settingsAboutBody.
  ///
  /// In fr, this message translates to:
  /// **'Rider Group — application communautaire pour motards.'**
  String get settingsAboutBody;

  /// No description provided for @environmentLabel.
  ///
  /// In fr, this message translates to:
  /// **'Environnement : {environment}'**
  String environmentLabel(String environment);

  /// No description provided for @backendNotConfiguredTitle.
  ///
  /// In fr, this message translates to:
  /// **'Serveur non configuré'**
  String get backendNotConfiguredTitle;

  /// No description provided for @backendNotConfiguredBody.
  ///
  /// In fr, this message translates to:
  /// **'Aucune donnée n\'est synchronisée : les identifiants Supabase n\'ont pas été fournis à cette version de l\'application.'**
  String get backendNotConfiguredBody;

  /// No description provided for @backendReadyTitle.
  ///
  /// In fr, this message translates to:
  /// **'Client Supabase initialisé'**
  String get backendReadyTitle;

  /// No description provided for @backendReadyBody.
  ///
  /// In fr, this message translates to:
  /// **'La configuration du serveur est chargée. La disponibilité réelle du serveur sera vérifiée lors des premières requêtes.'**
  String get backendReadyBody;

  /// No description provided for @backendFailedTitle.
  ///
  /// In fr, this message translates to:
  /// **'Échec d\'initialisation du serveur'**
  String get backendFailedTitle;

  /// No description provided for @backendFailedBody.
  ///
  /// In fr, this message translates to:
  /// **'La configuration du serveur n\'a pas pu être chargée. Les fonctionnalités en ligne sont indisponibles.'**
  String get backendFailedBody;

  /// No description provided for @safetyNotice.
  ///
  /// In fr, this message translates to:
  /// **'Ne manipulez jamais votre téléphone en roulant. Arrêtez-vous en lieu sûr avant d\'utiliser l\'application.'**
  String get safetyNotice;

  /// No description provided for @notFoundTitle.
  ///
  /// In fr, this message translates to:
  /// **'Page introuvable'**
  String get notFoundTitle;

  /// No description provided for @notFoundBody.
  ///
  /// In fr, this message translates to:
  /// **'La page demandée n\'existe pas.'**
  String get notFoundBody;

  /// No description provided for @backToHome.
  ///
  /// In fr, this message translates to:
  /// **'Retour à l\'accueil'**
  String get backToHome;

  /// No description provided for @actionAccept.
  ///
  /// In fr, this message translates to:
  /// **'Accepter'**
  String get actionAccept;

  /// No description provided for @actionCancel.
  ///
  /// In fr, this message translates to:
  /// **'Annuler'**
  String get actionCancel;

  /// No description provided for @actionDecline.
  ///
  /// In fr, this message translates to:
  /// **'Refuser'**
  String get actionDecline;

  /// No description provided for @actionDelete.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer'**
  String get actionDelete;

  /// No description provided for @actionSave.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer'**
  String get actionSave;

  /// No description provided for @actionRetry.
  ///
  /// In fr, this message translates to:
  /// **'Réessayer'**
  String get actionRetry;

  /// No description provided for @errorTitle.
  ///
  /// In fr, this message translates to:
  /// **'Une erreur est survenue'**
  String get errorTitle;

  /// No description provided for @signInTitle.
  ///
  /// In fr, this message translates to:
  /// **'Connexion'**
  String get signInTitle;

  /// No description provided for @signInSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Retrouvez votre communauté de motards.'**
  String get signInSubtitle;

  /// No description provided for @signInAction.
  ///
  /// In fr, this message translates to:
  /// **'Se connecter'**
  String get signInAction;

  /// No description provided for @signInNoAccount.
  ///
  /// In fr, this message translates to:
  /// **'Pas encore de compte ? Créer un compte'**
  String get signInNoAccount;

  /// No description provided for @signUpTitle.
  ///
  /// In fr, this message translates to:
  /// **'Créer un compte'**
  String get signUpTitle;

  /// No description provided for @signUpSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Un seul compte, même si vous rejoignez plusieurs clubs.'**
  String get signUpSubtitle;

  /// No description provided for @signUpAction.
  ///
  /// In fr, this message translates to:
  /// **'Créer mon compte'**
  String get signUpAction;

  /// No description provided for @signUpHaveAccount.
  ///
  /// In fr, this message translates to:
  /// **'Déjà inscrit ? Se connecter'**
  String get signUpHaveAccount;

  /// No description provided for @signUpCheckEmail.
  ///
  /// In fr, this message translates to:
  /// **'Compte créé. Confirmez votre adresse e-mail grâce au lien reçu, puis connectez-vous.'**
  String get signUpCheckEmail;

  /// No description provided for @signOutAction.
  ///
  /// In fr, this message translates to:
  /// **'Se déconnecter'**
  String get signOutAction;

  /// No description provided for @fieldEmail.
  ///
  /// In fr, this message translates to:
  /// **'Adresse e-mail'**
  String get fieldEmail;

  /// No description provided for @fieldPassword.
  ///
  /// In fr, this message translates to:
  /// **'Mot de passe'**
  String get fieldPassword;

  /// No description provided for @fieldPasswordHelp.
  ///
  /// In fr, this message translates to:
  /// **'8 caractères minimum, dont une lettre et un chiffre'**
  String get fieldPasswordHelp;

  /// No description provided for @fieldPasswordConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Confirmer le mot de passe'**
  String get fieldPasswordConfirm;

  /// No description provided for @fieldDisplayName.
  ///
  /// In fr, this message translates to:
  /// **'Nom affiché'**
  String get fieldDisplayName;

  /// No description provided for @fieldUsername.
  ///
  /// In fr, this message translates to:
  /// **'Pseudonyme'**
  String get fieldUsername;

  /// No description provided for @fieldUsernameHelp.
  ///
  /// In fr, this message translates to:
  /// **'3 à 30 caractères : minuscules, chiffres, _'**
  String get fieldUsernameHelp;

  /// No description provided for @fieldCity.
  ///
  /// In fr, this message translates to:
  /// **'Ville'**
  String get fieldCity;

  /// No description provided for @fieldBio.
  ///
  /// In fr, this message translates to:
  /// **'Présentation'**
  String get fieldBio;

  /// No description provided for @validationRequired.
  ///
  /// In fr, this message translates to:
  /// **'Champ obligatoire'**
  String get validationRequired;

  /// No description provided for @validationEmail.
  ///
  /// In fr, this message translates to:
  /// **'Adresse e-mail invalide'**
  String get validationEmail;

  /// No description provided for @validationPassword.
  ///
  /// In fr, this message translates to:
  /// **'8 caractères minimum, dont une lettre et un chiffre'**
  String get validationPassword;

  /// No description provided for @validationPasswordMismatch.
  ///
  /// In fr, this message translates to:
  /// **'Les mots de passe ne correspondent pas'**
  String get validationPasswordMismatch;

  /// No description provided for @validationDisplayName.
  ///
  /// In fr, this message translates to:
  /// **'Entre 1 et 60 caractères'**
  String get validationDisplayName;

  /// No description provided for @validationUsername.
  ///
  /// In fr, this message translates to:
  /// **'3 à 30 caractères : lettres minuscules, chiffres ou _'**
  String get validationUsername;

  /// No description provided for @validationClubName.
  ///
  /// In fr, this message translates to:
  /// **'Entre 3 et 80 caractères'**
  String get validationClubName;

  /// No description provided for @validationCity.
  ///
  /// In fr, this message translates to:
  /// **'Entre 2 et 80 caractères'**
  String get validationCity;

  /// No description provided for @profileEdit.
  ///
  /// In fr, this message translates to:
  /// **'Modifier le profil'**
  String get profileEdit;

  /// No description provided for @profileMissingTitle.
  ///
  /// In fr, this message translates to:
  /// **'Profil introuvable'**
  String get profileMissingTitle;

  /// No description provided for @profileMissingBody.
  ///
  /// In fr, this message translates to:
  /// **'Votre profil n\'a pas pu être chargé. Réessayez dans un instant.'**
  String get profileMissingBody;

  /// No description provided for @clubsOfflineBody.
  ///
  /// In fr, this message translates to:
  /// **'Les clubs nécessitent une connexion au serveur Rider Group.'**
  String get clubsOfflineBody;

  /// No description provided for @clubsTabMine.
  ///
  /// In fr, this message translates to:
  /// **'Mes clubs'**
  String get clubsTabMine;

  /// No description provided for @clubsTabDiscover.
  ///
  /// In fr, this message translates to:
  /// **'Découvrir'**
  String get clubsTabDiscover;

  /// No description provided for @clubsMineEmptyTitle.
  ///
  /// In fr, this message translates to:
  /// **'Vous n\'avez rejoint aucun club'**
  String get clubsMineEmptyTitle;

  /// No description provided for @clubsMineEmptyBody.
  ///
  /// In fr, this message translates to:
  /// **'Découvrez les clubs de votre ville ou créez le vôtre.'**
  String get clubsMineEmptyBody;

  /// No description provided for @clubsSearchHint.
  ///
  /// In fr, this message translates to:
  /// **'Rechercher un club ou une ville'**
  String get clubsSearchHint;

  /// No description provided for @clubsDiscoverEmptyTitle.
  ///
  /// In fr, this message translates to:
  /// **'Aucun club trouvé'**
  String get clubsDiscoverEmptyTitle;

  /// No description provided for @clubsDiscoverEmptyBody.
  ///
  /// In fr, this message translates to:
  /// **'Essayez un autre nom ou une autre ville, ou créez le premier club.'**
  String get clubsDiscoverEmptyBody;

  /// No description provided for @clubCreate.
  ///
  /// In fr, this message translates to:
  /// **'Créer un club'**
  String get clubCreate;

  /// No description provided for @clubEdit.
  ///
  /// In fr, this message translates to:
  /// **'Modifier le club'**
  String get clubEdit;

  /// No description provided for @clubEditNotAllowed.
  ///
  /// In fr, this message translates to:
  /// **'Seuls le propriétaire et les administrateurs peuvent modifier ce club.'**
  String get clubEditNotAllowed;

  /// No description provided for @clubDelete.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer le club'**
  String get clubDelete;

  /// No description provided for @clubDeleteConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer définitivement « {name} » ? Les membres, demandes et invitations seront supprimés.'**
  String clubDeleteConfirm(String name);

  /// No description provided for @clubNotFoundBody.
  ///
  /// In fr, this message translates to:
  /// **'Ce club n\'existe pas ou n\'est pas accessible.'**
  String get clubNotFoundBody;

  /// No description provided for @clubFieldName.
  ///
  /// In fr, this message translates to:
  /// **'Nom du club'**
  String get clubFieldName;

  /// No description provided for @clubFieldDescription.
  ///
  /// In fr, this message translates to:
  /// **'Description'**
  String get clubFieldDescription;

  /// No description provided for @clubFieldRules.
  ///
  /// In fr, this message translates to:
  /// **'Règlement'**
  String get clubFieldRules;

  /// No description provided for @clubSectionAccess.
  ///
  /// In fr, this message translates to:
  /// **'Visibilité et adhésion'**
  String get clubSectionAccess;

  /// No description provided for @clubSettingsOwnerOnly.
  ///
  /// In fr, this message translates to:
  /// **'Seul le propriétaire peut modifier ces réglages.'**
  String get clubSettingsOwnerOnly;

  /// No description provided for @clubVisibilityPublic.
  ///
  /// In fr, this message translates to:
  /// **'Public'**
  String get clubVisibilityPublic;

  /// No description provided for @clubVisibilityPrivate.
  ///
  /// In fr, this message translates to:
  /// **'Privé'**
  String get clubVisibilityPrivate;

  /// No description provided for @clubVisibilityPublicHelp.
  ///
  /// In fr, this message translates to:
  /// **'Le club et sa liste de membres sont visibles par tous les motards connectés.'**
  String get clubVisibilityPublicHelp;

  /// No description provided for @clubVisibilityPrivateHelp.
  ///
  /// In fr, this message translates to:
  /// **'La liste des membres est réservée aux membres. Vous choisissez si le club apparaît dans la recherche.'**
  String get clubVisibilityPrivateHelp;

  /// No description provided for @clubFieldListed.
  ///
  /// In fr, this message translates to:
  /// **'Apparaître dans la recherche'**
  String get clubFieldListed;

  /// No description provided for @clubFieldListedHelp.
  ///
  /// In fr, this message translates to:
  /// **'Si désactivé, seuls les membres et les personnes invitées voient le club.'**
  String get clubFieldListedHelp;

  /// No description provided for @clubFieldJoinPolicy.
  ///
  /// In fr, this message translates to:
  /// **'Conditions d\'adhésion'**
  String get clubFieldJoinPolicy;

  /// No description provided for @clubJoinOpen.
  ///
  /// In fr, this message translates to:
  /// **'Adhésion libre'**
  String get clubJoinOpen;

  /// No description provided for @clubJoinApproval.
  ///
  /// In fr, this message translates to:
  /// **'Sur approbation'**
  String get clubJoinApproval;

  /// No description provided for @clubJoinInviteOnly.
  ///
  /// In fr, this message translates to:
  /// **'Sur invitation uniquement'**
  String get clubJoinInviteOnly;

  /// No description provided for @clubRoleOwner.
  ///
  /// In fr, this message translates to:
  /// **'Propriétaire'**
  String get clubRoleOwner;

  /// No description provided for @clubRoleAdmin.
  ///
  /// In fr, this message translates to:
  /// **'Administrateur'**
  String get clubRoleAdmin;

  /// No description provided for @clubRoleModerator.
  ///
  /// In fr, this message translates to:
  /// **'Modérateur'**
  String get clubRoleModerator;

  /// No description provided for @clubRoleMember.
  ///
  /// In fr, this message translates to:
  /// **'Membre'**
  String get clubRoleMember;

  /// No description provided for @clubVerified.
  ///
  /// In fr, this message translates to:
  /// **'Vérifié'**
  String get clubVerified;

  /// No description provided for @clubMembersTitle.
  ///
  /// In fr, this message translates to:
  /// **'Membres'**
  String get clubMembersTitle;

  /// No description provided for @clubMembersPrivate.
  ///
  /// In fr, this message translates to:
  /// **'La liste des membres est réservée aux membres du club.'**
  String get clubMembersPrivate;

  /// No description provided for @clubMembersEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucun membre à afficher.'**
  String get clubMembersEmpty;

  /// No description provided for @clubJoin.
  ///
  /// In fr, this message translates to:
  /// **'Rejoindre le club'**
  String get clubJoin;

  /// No description provided for @clubJoined.
  ///
  /// In fr, this message translates to:
  /// **'Bienvenue dans le club !'**
  String get clubJoined;

  /// No description provided for @clubRequestJoin.
  ///
  /// In fr, this message translates to:
  /// **'Demander à rejoindre'**
  String get clubRequestJoin;

  /// No description provided for @clubRequestMessage.
  ///
  /// In fr, this message translates to:
  /// **'Message (facultatif)'**
  String get clubRequestMessage;

  /// No description provided for @clubRequestSend.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer'**
  String get clubRequestSend;

  /// No description provided for @clubRequestSent.
  ///
  /// In fr, this message translates to:
  /// **'Demande envoyée'**
  String get clubRequestSent;

  /// No description provided for @clubRequestPending.
  ///
  /// In fr, this message translates to:
  /// **'Votre demande d\'adhésion est en attente de validation.'**
  String get clubRequestPending;

  /// No description provided for @clubRequestCancel.
  ///
  /// In fr, this message translates to:
  /// **'Annuler ma demande'**
  String get clubRequestCancel;

  /// No description provided for @clubInviteOnlyNotice.
  ///
  /// In fr, this message translates to:
  /// **'Ce club accepte uniquement les membres invités.'**
  String get clubInviteOnlyNotice;

  /// No description provided for @clubLeave.
  ///
  /// In fr, this message translates to:
  /// **'Quitter le club'**
  String get clubLeave;

  /// No description provided for @clubLeaveConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Quitter « {name} » ?'**
  String clubLeaveConfirm(String name);

  /// No description provided for @clubAdminTitle.
  ///
  /// In fr, this message translates to:
  /// **'Administration du club'**
  String get clubAdminTitle;

  /// No description provided for @clubInvite.
  ///
  /// In fr, this message translates to:
  /// **'Inviter un motard'**
  String get clubInvite;

  /// No description provided for @clubInviteSend.
  ///
  /// In fr, this message translates to:
  /// **'Inviter'**
  String get clubInviteSend;

  /// No description provided for @clubInviteSent.
  ///
  /// In fr, this message translates to:
  /// **'Invitation envoyée à {name}'**
  String clubInviteSent(String name);

  /// No description provided for @clubRequestsNone.
  ///
  /// In fr, this message translates to:
  /// **'Aucune demande d\'adhésion en attente.'**
  String get clubRequestsNone;

  /// No description provided for @clubInvitationTitle.
  ///
  /// In fr, this message translates to:
  /// **'Invitation à rejoindre « {club} »'**
  String clubInvitationTitle(String club);

  /// No description provided for @clubInvitationFrom.
  ///
  /// In fr, this message translates to:
  /// **'De la part de {name}'**
  String clubInvitationFrom(String name);

  /// No description provided for @clubSetRole.
  ///
  /// In fr, this message translates to:
  /// **'Nommer {role}'**
  String clubSetRole(String role);

  /// No description provided for @clubRemoveMember.
  ///
  /// In fr, this message translates to:
  /// **'Retirer du club'**
  String get clubRemoveMember;

  /// No description provided for @clubRemoveConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Retirer {name} du club ?'**
  String clubRemoveConfirm(String name);

  /// No description provided for @clubTransferOwnership.
  ///
  /// In fr, this message translates to:
  /// **'Transférer la propriété'**
  String get clubTransferOwnership;

  /// No description provided for @clubTransferConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Faire de {name} le propriétaire du club ? Vous deviendrez administrateur.'**
  String clubTransferConfirm(String name);

  /// No description provided for @clubVerificationRequest.
  ///
  /// In fr, this message translates to:
  /// **'Demander la vérification'**
  String get clubVerificationRequest;

  /// No description provided for @clubVerificationMessage.
  ///
  /// In fr, this message translates to:
  /// **'Présentez votre club (ancienneté, références…)'**
  String get clubVerificationMessage;

  /// No description provided for @clubVerificationSent.
  ///
  /// In fr, this message translates to:
  /// **'Demande de vérification envoyée'**
  String get clubVerificationSent;

  /// No description provided for @clubVerificationPending.
  ///
  /// In fr, this message translates to:
  /// **'Demande de vérification en cours d\'examen par l\'équipe Rider Group.'**
  String get clubVerificationPending;

  /// No description provided for @clubVerificationRejected.
  ///
  /// In fr, this message translates to:
  /// **'La précédente demande de vérification a été refusée.'**
  String get clubVerificationRejected;

  /// No description provided for @clubVerificationHelp.
  ///
  /// In fr, this message translates to:
  /// **'Le badge est facultatif et accordé après examen par l\'équipe Rider Group.'**
  String get clubVerificationHelp;

  /// No description provided for @errorNetwork.
  ///
  /// In fr, this message translates to:
  /// **'Connexion impossible. Vérifiez votre accès Internet et réessayez.'**
  String get errorNetwork;

  /// No description provided for @errorBackendUnavailable.
  ///
  /// In fr, this message translates to:
  /// **'Le serveur n\'est pas configuré sur cette version de l\'application.'**
  String get errorBackendUnavailable;

  /// No description provided for @errorNotAuthenticated.
  ///
  /// In fr, this message translates to:
  /// **'Votre session a expiré. Reconnectez-vous.'**
  String get errorNotAuthenticated;

  /// No description provided for @errorNotAllowed.
  ///
  /// In fr, this message translates to:
  /// **'Action non autorisée'**
  String get errorNotAllowed;

  /// No description provided for @errorInvalidInput.
  ///
  /// In fr, this message translates to:
  /// **'Données invalides'**
  String get errorInvalidInput;

  /// No description provided for @errorAlreadyExists.
  ///
  /// In fr, this message translates to:
  /// **'Cette valeur est déjà utilisée.'**
  String get errorAlreadyExists;

  /// No description provided for @errorInvalidCredentials.
  ///
  /// In fr, this message translates to:
  /// **'Adresse e-mail ou mot de passe incorrect.'**
  String get errorInvalidCredentials;

  /// No description provided for @errorEmailNotConfirmed.
  ///
  /// In fr, this message translates to:
  /// **'Confirmez votre adresse e-mail avant de vous connecter.'**
  String get errorEmailNotConfirmed;

  /// No description provided for @errorUserAlreadyExists.
  ///
  /// In fr, this message translates to:
  /// **'Un compte existe déjà avec cette adresse e-mail.'**
  String get errorUserAlreadyExists;

  /// No description provided for @errorWeakPassword.
  ///
  /// In fr, this message translates to:
  /// **'Mot de passe trop faible.'**
  String get errorWeakPassword;

  /// No description provided for @errorRateLimited.
  ///
  /// In fr, this message translates to:
  /// **'Trop de tentatives. Réessayez plus tard.'**
  String get errorRateLimited;

  /// No description provided for @errorClubNotFound.
  ///
  /// In fr, this message translates to:
  /// **'Club introuvable'**
  String get errorClubNotFound;

  /// No description provided for @errorClubNameTaken.
  ///
  /// In fr, this message translates to:
  /// **'Ce nom de club est déjà pris.'**
  String get errorClubNameTaken;

  /// No description provided for @errorClubSuspended.
  ///
  /// In fr, this message translates to:
  /// **'Ce club est suspendu.'**
  String get errorClubSuspended;

  /// No description provided for @errorAlreadyMember.
  ///
  /// In fr, this message translates to:
  /// **'Vous êtes déjà membre de ce club.'**
  String get errorAlreadyMember;

  /// No description provided for @errorNotMember.
  ///
  /// In fr, this message translates to:
  /// **'Cette personne n\'est pas membre du club.'**
  String get errorNotMember;

  /// No description provided for @errorInvitationRequired.
  ///
  /// In fr, this message translates to:
  /// **'Ce club n\'accepte que les membres invités.'**
  String get errorInvitationRequired;

  /// No description provided for @errorRequestNotFound.
  ///
  /// In fr, this message translates to:
  /// **'Cette demande n\'existe plus.'**
  String get errorRequestNotFound;

  /// No description provided for @errorInvitationNotFound.
  ///
  /// In fr, this message translates to:
  /// **'Cette invitation n\'est plus valide.'**
  String get errorInvitationNotFound;

  /// No description provided for @errorOwnerCannotLeave.
  ///
  /// In fr, this message translates to:
  /// **'Le propriétaire doit transférer la propriété avant de quitter le club.'**
  String get errorOwnerCannotLeave;

  /// No description provided for @errorUseTransferOwnership.
  ///
  /// In fr, this message translates to:
  /// **'Utilisez le transfert de propriété.'**
  String get errorUseTransferOwnership;

  /// No description provided for @errorUserNotFound.
  ///
  /// In fr, this message translates to:
  /// **'Aucun motard trouvé avec ce pseudonyme.'**
  String get errorUserNotFound;

  /// No description provided for @errorAlreadyVerified.
  ///
  /// In fr, this message translates to:
  /// **'Ce club est déjà vérifié.'**
  String get errorAlreadyVerified;

  /// No description provided for @errorVerificationPending.
  ///
  /// In fr, this message translates to:
  /// **'Une demande de vérification est déjà en cours.'**
  String get errorVerificationPending;

  /// No description provided for @errorUnknown.
  ///
  /// In fr, this message translates to:
  /// **'Une erreur inattendue est survenue.'**
  String get errorUnknown;

  /// No description provided for @clubMemberCount.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =0{Aucun membre} =1{1 membre} other{{count} membres}}'**
  String clubMemberCount(int count);

  /// No description provided for @homeSeeAll.
  ///
  /// In fr, this message translates to:
  /// **'Tout voir'**
  String get homeSeeAll;

  /// No description provided for @signInForgotPassword.
  ///
  /// In fr, this message translates to:
  /// **'Mot de passe oublié ?'**
  String get signInForgotPassword;

  /// No description provided for @forgotPasswordTitle.
  ///
  /// In fr, this message translates to:
  /// **'Mot de passe oublié'**
  String get forgotPasswordTitle;

  /// No description provided for @forgotPasswordSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Indiquez votre adresse e-mail : vous recevrez un lien pour choisir un nouveau mot de passe.'**
  String get forgotPasswordSubtitle;

  /// No description provided for @forgotPasswordAction.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer le lien'**
  String get forgotPasswordAction;

  /// No description provided for @forgotPasswordSent.
  ///
  /// In fr, this message translates to:
  /// **'Si un compte correspond à cette adresse, un e-mail vient d\'être envoyé. Ouvrez le lien depuis ce téléphone.'**
  String get forgotPasswordSent;

  /// No description provided for @backToSignIn.
  ///
  /// In fr, this message translates to:
  /// **'Retour à la connexion'**
  String get backToSignIn;

  /// No description provided for @newPasswordTitle.
  ///
  /// In fr, this message translates to:
  /// **'Nouveau mot de passe'**
  String get newPasswordTitle;

  /// No description provided for @newPasswordSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Choisissez un mot de passe que vous n\'utilisez nulle part ailleurs.'**
  String get newPasswordSubtitle;

  /// No description provided for @fieldNewPassword.
  ///
  /// In fr, this message translates to:
  /// **'Nouveau mot de passe'**
  String get fieldNewPassword;

  /// No description provided for @newPasswordSaved.
  ///
  /// In fr, this message translates to:
  /// **'Mot de passe mis à jour.'**
  String get newPasswordSaved;

  /// No description provided for @profileHidden.
  ///
  /// In fr, this message translates to:
  /// **'Profil masqué'**
  String get profileHidden;

  /// No description provided for @profilePhotoChange.
  ///
  /// In fr, this message translates to:
  /// **'Changer la photo'**
  String get profilePhotoChange;

  /// No description provided for @profilePhotoRemove.
  ///
  /// In fr, this message translates to:
  /// **'Retirer la photo'**
  String get profilePhotoRemove;

  /// No description provided for @profileAccountSection.
  ///
  /// In fr, this message translates to:
  /// **'Compte'**
  String get profileAccountSection;

  /// No description provided for @profileChangePassword.
  ///
  /// In fr, this message translates to:
  /// **'Changer de mot de passe'**
  String get profileChangePassword;

  /// No description provided for @privacyTitle.
  ///
  /// In fr, this message translates to:
  /// **'Confidentialité'**
  String get privacyTitle;

  /// No description provided for @privacyDiscoverable.
  ///
  /// In fr, this message translates to:
  /// **'Profil visible par tous les motards'**
  String get privacyDiscoverable;

  /// No description provided for @privacyDiscoverableHelp.
  ///
  /// In fr, this message translates to:
  /// **'Si désactivé, seuls les membres de vos clubs voient votre profil, et personne ne peut vous trouver par pseudonyme.'**
  String get privacyDiscoverableHelp;

  /// No description provided for @privacyInvitations.
  ///
  /// In fr, this message translates to:
  /// **'Accepter les invitations de clubs'**
  String get privacyInvitations;

  /// No description provided for @privacyInvitationsHelp.
  ///
  /// In fr, this message translates to:
  /// **'Si désactivé, aucun club ne peut vous inviter. Vous pouvez toujours demander à rejoindre un club.'**
  String get privacyInvitationsHelp;

  /// No description provided for @privacyEmailNotice.
  ///
  /// In fr, this message translates to:
  /// **'Votre adresse e-mail n\'est jamais visible par les autres utilisateurs.'**
  String get privacyEmailNotice;

  /// No description provided for @deleteAccountTitle.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer mon compte'**
  String get deleteAccountTitle;

  /// No description provided for @deleteAccountIntro.
  ///
  /// In fr, this message translates to:
  /// **'La suppression de votre compte est définitive.'**
  String get deleteAccountIntro;

  /// No description provided for @deleteAccountConsequences.
  ///
  /// In fr, this message translates to:
  /// **'Votre profil, votre photo, vos adhésions, vos participations, vos demandes et vos invitations seront supprimés. Les balades terminées que vous avez organisées restent dans l\'historique des participants, sans votre nom. Cette action est irréversible.'**
  String get deleteAccountConsequences;

  /// No description provided for @deleteAccountSoloClubs.
  ///
  /// In fr, this message translates to:
  /// **'Ces clubs, dont vous êtes le seul membre, seront supprimés : {clubs}'**
  String deleteAccountSoloClubs(String clubs);

  /// No description provided for @deleteAccountBlockedTitle.
  ///
  /// In fr, this message translates to:
  /// **'Transférez d\'abord vos clubs'**
  String get deleteAccountBlockedTitle;

  /// No description provided for @deleteAccountBlockedBody.
  ///
  /// In fr, this message translates to:
  /// **'Vous êtes propriétaire de clubs qui comptent d\'autres membres : {clubs}. Transférez-en la propriété depuis la fiche du club avant de supprimer votre compte.'**
  String deleteAccountBlockedBody(String clubs);

  /// No description provided for @deleteAccountTypeToConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Tapez {word} pour confirmer'**
  String deleteAccountTypeToConfirm(String word);

  /// No description provided for @deleteAccountAction.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer définitivement'**
  String get deleteAccountAction;

  /// No description provided for @deleteAccountDone.
  ///
  /// In fr, this message translates to:
  /// **'Votre compte a été supprimé.'**
  String get deleteAccountDone;

  /// No description provided for @clubImagesTitle.
  ///
  /// In fr, this message translates to:
  /// **'Logo et couverture'**
  String get clubImagesTitle;

  /// No description provided for @clubLogo.
  ///
  /// In fr, this message translates to:
  /// **'Logo'**
  String get clubLogo;

  /// No description provided for @clubCover.
  ///
  /// In fr, this message translates to:
  /// **'Image de couverture'**
  String get clubCover;

  /// No description provided for @clubImageNone.
  ///
  /// In fr, this message translates to:
  /// **'Aucune image'**
  String get clubImageNone;

  /// No description provided for @clubImageSet.
  ///
  /// In fr, this message translates to:
  /// **'Image enregistrée'**
  String get clubImageSet;

  /// No description provided for @clubImageChange.
  ///
  /// In fr, this message translates to:
  /// **'Choisir'**
  String get clubImageChange;

  /// No description provided for @errorInvitationsDisabled.
  ///
  /// In fr, this message translates to:
  /// **'Ce motard n\'accepte pas les invitations de clubs.'**
  String get errorInvitationsDisabled;

  /// No description provided for @errorOwnsClubsWithMembers.
  ///
  /// In fr, this message translates to:
  /// **'Transférez d\'abord la propriété de vos clubs qui comptent d\'autres membres.'**
  String get errorOwnsClubsWithMembers;

  /// No description provided for @errorSamePassword.
  ///
  /// In fr, this message translates to:
  /// **'Le nouveau mot de passe doit être différent de l\'ancien.'**
  String get errorSamePassword;

  /// No description provided for @errorUnsupportedImage.
  ///
  /// In fr, this message translates to:
  /// **'Format d\'image non pris en charge (JPEG, PNG ou WebP).'**
  String get errorUnsupportedImage;

  /// No description provided for @errorImageTooLarge.
  ///
  /// In fr, this message translates to:
  /// **'Image trop volumineuse.'**
  String get errorImageTooLarge;

  /// No description provided for @bikeAny.
  ///
  /// In fr, this message translates to:
  /// **'Toutes motos'**
  String get bikeAny;

  /// No description provided for @bikeScooter.
  ///
  /// In fr, this message translates to:
  /// **'Scooter'**
  String get bikeScooter;

  /// No description provided for @bikeRoadster.
  ///
  /// In fr, this message translates to:
  /// **'Roadster'**
  String get bikeRoadster;

  /// No description provided for @bikeSport.
  ///
  /// In fr, this message translates to:
  /// **'Sportive'**
  String get bikeSport;

  /// No description provided for @bikeTrail.
  ///
  /// In fr, this message translates to:
  /// **'Trail'**
  String get bikeTrail;

  /// No description provided for @bikeEnduro.
  ///
  /// In fr, this message translates to:
  /// **'Enduro / tout-terrain'**
  String get bikeEnduro;

  /// No description provided for @bikeCustom.
  ///
  /// In fr, this message translates to:
  /// **'Custom'**
  String get bikeCustom;

  /// No description provided for @bikeTouring.
  ///
  /// In fr, this message translates to:
  /// **'Routière'**
  String get bikeTouring;

  /// No description provided for @bikeQuad.
  ///
  /// In fr, this message translates to:
  /// **'Quad'**
  String get bikeQuad;

  /// No description provided for @clubRidesTitle.
  ///
  /// In fr, this message translates to:
  /// **'Balades du club'**
  String get clubRidesTitle;

  /// No description provided for @clubRidesEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucune balade du club à venir.'**
  String get clubRidesEmpty;

  /// No description provided for @clubOrganizeRide.
  ///
  /// In fr, this message translates to:
  /// **'Organiser une balade du club'**
  String get clubOrganizeRide;

  /// No description provided for @errorRideNotFound.
  ///
  /// In fr, this message translates to:
  /// **'Balade introuvable'**
  String get errorRideNotFound;

  /// No description provided for @errorRideNotEditable.
  ///
  /// In fr, this message translates to:
  /// **'Cette balade ne peut plus être modifiée.'**
  String get errorRideNotEditable;

  /// No description provided for @errorRideNotJoinable.
  ///
  /// In fr, this message translates to:
  /// **'Les inscriptions à cette balade sont fermées.'**
  String get errorRideNotJoinable;

  /// No description provided for @errorRideFull.
  ///
  /// In fr, this message translates to:
  /// **'Cette balade est complète.'**
  String get errorRideFull;

  /// No description provided for @errorInvalidTransition.
  ///
  /// In fr, this message translates to:
  /// **'Ce changement de statut n\'est pas possible.'**
  String get errorInvalidTransition;

  /// No description provided for @errorAlreadyParticipant.
  ///
  /// In fr, this message translates to:
  /// **'Vous participez déjà à cette balade.'**
  String get errorAlreadyParticipant;

  /// No description provided for @errorNotParticipant.
  ///
  /// In fr, this message translates to:
  /// **'Cette personne ne participe pas à la balade.'**
  String get errorNotParticipant;

  /// No description provided for @errorRemovedFromRide.
  ///
  /// In fr, this message translates to:
  /// **'Vous avez été retiré de cette balade par l\'organisateur.'**
  String get errorRemovedFromRide;

  /// No description provided for @errorOrganizerCannotLeave.
  ///
  /// In fr, this message translates to:
  /// **'L\'organisateur ne peut pas quitter sa balade : annulez-la si nécessaire.'**
  String get errorOrganizerCannotLeave;

  /// No description provided for @errorClubMembersOnly.
  ///
  /// In fr, this message translates to:
  /// **'Balade réservée aux membres du club.'**
  String get errorClubMembersOnly;

  /// No description provided for @errorStartInPast.
  ///
  /// In fr, this message translates to:
  /// **'La date de départ doit être dans le futur.'**
  String get errorStartInPast;

  /// No description provided for @errorCapacityBelowParticipants.
  ///
  /// In fr, this message translates to:
  /// **'Le nombre maximal ne peut pas être inférieur au nombre de participants inscrits.'**
  String get errorCapacityBelowParticipants;

  /// No description provided for @privacyRideInvitations.
  ///
  /// In fr, this message translates to:
  /// **'Accepter les invitations aux balades'**
  String get privacyRideInvitations;

  /// No description provided for @privacyRideInvitationsHelp.
  ///
  /// In fr, this message translates to:
  /// **'Si désactivé, aucun organisateur ne peut vous inviter à une balade.'**
  String get privacyRideInvitationsHelp;

  /// No description provided for @ridesOfflineBody.
  ///
  /// In fr, this message translates to:
  /// **'Les balades nécessitent une connexion au serveur Rider Group.'**
  String get ridesOfflineBody;

  /// No description provided for @ridesTabUpcoming.
  ///
  /// In fr, this message translates to:
  /// **'À venir'**
  String get ridesTabUpcoming;

  /// No description provided for @ridesTabMine.
  ///
  /// In fr, this message translates to:
  /// **'Mes balades'**
  String get ridesTabMine;

  /// No description provided for @ridesSearchHint.
  ///
  /// In fr, this message translates to:
  /// **'Rechercher : titre, ville, lieu'**
  String get ridesSearchHint;

  /// No description provided for @ridesUpcomingEmptyTitle.
  ///
  /// In fr, this message translates to:
  /// **'Aucune balade à venir'**
  String get ridesUpcomingEmptyTitle;

  /// No description provided for @ridesUpcomingEmptyBody.
  ///
  /// In fr, this message translates to:
  /// **'Organisez la première balade de votre ville !'**
  String get ridesUpcomingEmptyBody;

  /// No description provided for @ridesMineEmptyTitle.
  ///
  /// In fr, this message translates to:
  /// **'Aucune balade pour vous'**
  String get ridesMineEmptyTitle;

  /// No description provided for @ridesMineEmptyBody.
  ///
  /// In fr, this message translates to:
  /// **'Rejoignez une balade ou organisez la vôtre.'**
  String get ridesMineEmptyBody;

  /// No description provided for @ridesSectionUpcoming.
  ///
  /// In fr, this message translates to:
  /// **'À venir et en cours'**
  String get ridesSectionUpcoming;

  /// No description provided for @ridesSectionDrafts.
  ///
  /// In fr, this message translates to:
  /// **'Brouillons'**
  String get ridesSectionDrafts;

  /// No description provided for @ridesSectionPast.
  ///
  /// In fr, this message translates to:
  /// **'Terminées ou annulées'**
  String get ridesSectionPast;

  /// No description provided for @rideCreate.
  ///
  /// In fr, this message translates to:
  /// **'Organiser une balade'**
  String get rideCreate;

  /// No description provided for @rideEdit.
  ///
  /// In fr, this message translates to:
  /// **'Modifier la balade'**
  String get rideEdit;

  /// No description provided for @rideEditNotAllowed.
  ///
  /// In fr, this message translates to:
  /// **'Seul l\'organisateur (ou un administrateur du club) peut modifier cette balade avant son départ.'**
  String get rideEditNotAllowed;

  /// No description provided for @rideNotFoundBody.
  ///
  /// In fr, this message translates to:
  /// **'Cette balade n\'existe pas ou ne vous est pas accessible.'**
  String get rideNotFoundBody;

  /// No description provided for @rideDeleteDraft.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer le brouillon'**
  String get rideDeleteDraft;

  /// No description provided for @rideDeleteDraftConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer définitivement ce brouillon ?'**
  String get rideDeleteDraftConfirm;

  /// No description provided for @rideFieldTitle.
  ///
  /// In fr, this message translates to:
  /// **'Titre de la balade'**
  String get rideFieldTitle;

  /// No description provided for @rideSectionWhen.
  ///
  /// In fr, this message translates to:
  /// **'Date et heure'**
  String get rideSectionWhen;

  /// No description provided for @rideFieldTimezone.
  ///
  /// In fr, this message translates to:
  /// **'Fuseau horaire'**
  String get rideFieldTimezone;

  /// No description provided for @timezoneKinshasa.
  ///
  /// In fr, this message translates to:
  /// **'Heure de Kinshasa (UTC+1)'**
  String get timezoneKinshasa;

  /// No description provided for @timezoneLubumbashi.
  ///
  /// In fr, this message translates to:
  /// **'Heure de Lubumbashi (UTC+2)'**
  String get timezoneLubumbashi;

  /// No description provided for @rideSectionWhere.
  ///
  /// In fr, this message translates to:
  /// **'Itinéraire'**
  String get rideSectionWhere;

  /// No description provided for @rideFieldStart.
  ///
  /// In fr, this message translates to:
  /// **'Point de départ'**
  String get rideFieldStart;

  /// No description provided for @rideFieldDestination.
  ///
  /// In fr, this message translates to:
  /// **'Destination'**
  String get rideFieldDestination;

  /// No description provided for @rideFieldItinerary.
  ///
  /// In fr, this message translates to:
  /// **'Étapes et pauses'**
  String get rideFieldItinerary;

  /// No description provided for @rideFieldItineraryHelp.
  ///
  /// In fr, this message translates to:
  /// **'Ex. : départ 8 h, pause carburant à Maluku, déjeuner à Kinkole.'**
  String get rideFieldItineraryHelp;

  /// No description provided for @rideSectionRiders.
  ///
  /// In fr, this message translates to:
  /// **'Participants'**
  String get rideSectionRiders;

  /// No description provided for @rideFieldDifficulty.
  ///
  /// In fr, this message translates to:
  /// **'Niveau de difficulté'**
  String get rideFieldDifficulty;

  /// No description provided for @rideDifficultyEasy.
  ///
  /// In fr, this message translates to:
  /// **'Facile'**
  String get rideDifficultyEasy;

  /// No description provided for @rideDifficultyModerate.
  ///
  /// In fr, this message translates to:
  /// **'Intermédiaire'**
  String get rideDifficultyModerate;

  /// No description provided for @rideDifficultyHard.
  ///
  /// In fr, this message translates to:
  /// **'Difficile'**
  String get rideDifficultyHard;

  /// No description provided for @rideDifficultyExpert.
  ///
  /// In fr, this message translates to:
  /// **'Expert'**
  String get rideDifficultyExpert;

  /// No description provided for @rideFieldBikeTypes.
  ///
  /// In fr, this message translates to:
  /// **'Motos recommandées'**
  String get rideFieldBikeTypes;

  /// No description provided for @rideFieldMaxParticipants.
  ///
  /// In fr, this message translates to:
  /// **'Nombre maximal de participants'**
  String get rideFieldMaxParticipants;

  /// No description provided for @rideFieldMaxParticipantsHelp.
  ///
  /// In fr, this message translates to:
  /// **'Facultatif, organisateur compris (2 à 500).'**
  String get rideFieldMaxParticipantsHelp;

  /// No description provided for @rideFieldConditions.
  ///
  /// In fr, this message translates to:
  /// **'Conditions de participation'**
  String get rideFieldConditions;

  /// No description provided for @rideFieldConditionsHelp.
  ///
  /// In fr, this message translates to:
  /// **'Ex. : casque et gants obligatoires, permis valide, réservoir plein au départ.'**
  String get rideFieldConditionsHelp;

  /// No description provided for @rideFieldOrganizedBy.
  ///
  /// In fr, this message translates to:
  /// **'Organisée par'**
  String get rideFieldOrganizedBy;

  /// No description provided for @rideOrganizedByMe.
  ///
  /// In fr, this message translates to:
  /// **'Moi (balade personnelle)'**
  String get rideOrganizedByMe;

  /// No description provided for @rideFieldOpenToNonMembers.
  ///
  /// In fr, this message translates to:
  /// **'Ouverte aux motards hors du club'**
  String get rideFieldOpenToNonMembers;

  /// No description provided for @rideFieldOpenToNonMembersHelp.
  ///
  /// In fr, this message translates to:
  /// **'Si désactivé, seuls les membres du club voient la balade et peuvent la rejoindre.'**
  String get rideFieldOpenToNonMembersHelp;

  /// No description provided for @rideFieldJoinPolicy.
  ///
  /// In fr, this message translates to:
  /// **'Mode d\'adhésion'**
  String get rideFieldJoinPolicy;

  /// No description provided for @rideJoinOpen.
  ///
  /// In fr, this message translates to:
  /// **'Participation libre'**
  String get rideJoinOpen;

  /// No description provided for @rideJoinApproval.
  ///
  /// In fr, this message translates to:
  /// **'Sur approbation de l\'organisateur'**
  String get rideJoinApproval;

  /// No description provided for @rideJoinInviteOnly.
  ///
  /// In fr, this message translates to:
  /// **'Sur invitation uniquement'**
  String get rideJoinInviteOnly;

  /// No description provided for @rideSaveDraft.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer en brouillon'**
  String get rideSaveDraft;

  /// No description provided for @rideVisibilityPublic.
  ///
  /// In fr, this message translates to:
  /// **'Publique'**
  String get rideVisibilityPublic;

  /// No description provided for @rideVisibilityPrivate.
  ///
  /// In fr, this message translates to:
  /// **'Privée'**
  String get rideVisibilityPrivate;

  /// No description provided for @rideVisibilityClub.
  ///
  /// In fr, this message translates to:
  /// **'Balade de club'**
  String get rideVisibilityClub;

  /// No description provided for @rideOpenToAll.
  ///
  /// In fr, this message translates to:
  /// **'ouverte à tous'**
  String get rideOpenToAll;

  /// No description provided for @rideStatusDraft.
  ///
  /// In fr, this message translates to:
  /// **'Brouillon'**
  String get rideStatusDraft;

  /// No description provided for @rideStatusPublished.
  ///
  /// In fr, this message translates to:
  /// **'Inscriptions ouvertes'**
  String get rideStatusPublished;

  /// No description provided for @rideStatusLocked.
  ///
  /// In fr, this message translates to:
  /// **'Verrouillée'**
  String get rideStatusLocked;

  /// No description provided for @rideStatusInProgress.
  ///
  /// In fr, this message translates to:
  /// **'En cours'**
  String get rideStatusInProgress;

  /// No description provided for @rideStatusFinished.
  ///
  /// In fr, this message translates to:
  /// **'Terminée'**
  String get rideStatusFinished;

  /// No description provided for @rideStatusCancelled.
  ///
  /// In fr, this message translates to:
  /// **'Annulée'**
  String get rideStatusCancelled;

  /// No description provided for @rideJoinsClosed.
  ///
  /// In fr, this message translates to:
  /// **'inscriptions fermées'**
  String get rideJoinsClosed;

  /// No description provided for @rideActionPublish.
  ///
  /// In fr, this message translates to:
  /// **'Publier'**
  String get rideActionPublish;

  /// No description provided for @rideActionLock.
  ///
  /// In fr, this message translates to:
  /// **'Verrouiller'**
  String get rideActionLock;

  /// No description provided for @rideActionUnlock.
  ///
  /// In fr, this message translates to:
  /// **'Déverrouiller'**
  String get rideActionUnlock;

  /// No description provided for @rideActionStart.
  ///
  /// In fr, this message translates to:
  /// **'Démarrer'**
  String get rideActionStart;

  /// No description provided for @rideActionFinish.
  ///
  /// In fr, this message translates to:
  /// **'Terminer'**
  String get rideActionFinish;

  /// No description provided for @rideActionCancel.
  ///
  /// In fr, this message translates to:
  /// **'Annuler la balade'**
  String get rideActionCancel;

  /// No description provided for @rideCancelReason.
  ///
  /// In fr, this message translates to:
  /// **'Motif (facultatif, visible des participants)'**
  String get rideCancelReason;

  /// No description provided for @rideCancelledNoReason.
  ///
  /// In fr, this message translates to:
  /// **'Aucun motif indiqué.'**
  String get rideCancelledNoReason;

  /// No description provided for @rideStartConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Démarrer la balade maintenant ? Les participants verront qu\'elle est en cours.'**
  String get rideStartConfirm;

  /// No description provided for @rideFinishConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Marquer la balade comme terminée ? Cette action est définitive.'**
  String get rideFinishConfirm;

  /// No description provided for @rideClubLabel.
  ///
  /// In fr, this message translates to:
  /// **'Club : {club}'**
  String rideClubLabel(String club);

  /// No description provided for @rideOrganizerLabel.
  ///
  /// In fr, this message translates to:
  /// **'Organisateur : {name}'**
  String rideOrganizerLabel(String name);

  /// No description provided for @rideOrganizerRole.
  ///
  /// In fr, this message translates to:
  /// **'Organisateur'**
  String get rideOrganizerRole;

  /// No description provided for @rideParticipantCount.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{1 participant} other{{count} participants}}'**
  String rideParticipantCount(int count);

  /// No description provided for @rideParticipantCapacity.
  ///
  /// In fr, this message translates to:
  /// **'{count} / {max} participants'**
  String rideParticipantCapacity(int count, int max);

  /// No description provided for @rideDraftNotice.
  ///
  /// In fr, this message translates to:
  /// **'Brouillon : visible uniquement par vous. Publiez-le pour ouvrir les inscriptions.'**
  String get rideDraftNotice;

  /// No description provided for @rideYouOrganize.
  ///
  /// In fr, this message translates to:
  /// **'Vous organisez cette balade.'**
  String get rideYouOrganize;

  /// No description provided for @rideYouParticipate.
  ///
  /// In fr, this message translates to:
  /// **'Vous participez à cette balade.'**
  String get rideYouParticipate;

  /// No description provided for @rideRemovedNotice.
  ///
  /// In fr, this message translates to:
  /// **'L\'organisateur vous a retiré de cette balade.'**
  String get rideRemovedNotice;

  /// No description provided for @rideRequestPending.
  ///
  /// In fr, this message translates to:
  /// **'Votre demande de participation attend la décision de l\'organisateur.'**
  String get rideRequestPending;

  /// No description provided for @rideRequestPendingShort.
  ///
  /// In fr, this message translates to:
  /// **'Demande envoyée'**
  String get rideRequestPendingShort;

  /// No description provided for @rideJoinsClosedNotice.
  ///
  /// In fr, this message translates to:
  /// **'Les inscriptions sont fermées (balade verrouillée par l\'organisateur).'**
  String get rideJoinsClosedNotice;

  /// No description provided for @rideJoin.
  ///
  /// In fr, this message translates to:
  /// **'Participer'**
  String get rideJoin;

  /// No description provided for @rideJoined.
  ///
  /// In fr, this message translates to:
  /// **'Vous participez à la balade !'**
  String get rideJoined;

  /// No description provided for @rideRequestJoin.
  ///
  /// In fr, this message translates to:
  /// **'Demander à participer'**
  String get rideRequestJoin;

  /// No description provided for @rideInviteOnlyNotice.
  ///
  /// In fr, this message translates to:
  /// **'Cette balade accepte uniquement les motards invités par l\'organisateur.'**
  String get rideInviteOnlyNotice;

  /// No description provided for @rideLeave.
  ///
  /// In fr, this message translates to:
  /// **'Quitter la balade'**
  String get rideLeave;

  /// No description provided for @rideLeaveConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Ne plus participer à « {title} » ?'**
  String rideLeaveConfirm(String title);

  /// No description provided for @rideManageTitle.
  ///
  /// In fr, this message translates to:
  /// **'Gestion de la balade'**
  String get rideManageTitle;

  /// No description provided for @rideNoMoreActions.
  ///
  /// In fr, this message translates to:
  /// **'La balade est close : plus aucune action n\'est possible.'**
  String get rideNoMoreActions;

  /// No description provided for @rideLockedHelp.
  ///
  /// In fr, this message translates to:
  /// **'Verrouillée : aucune nouvelle inscription (y compris par invitation ou approbation). Les participants inscrits restent.'**
  String get rideLockedHelp;

  /// No description provided for @rideInvite.
  ///
  /// In fr, this message translates to:
  /// **'Inviter un motard'**
  String get rideInvite;

  /// No description provided for @rideRequestsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Demandes de participation'**
  String get rideRequestsTitle;

  /// No description provided for @rideParticipantsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Participants'**
  String get rideParticipantsTitle;

  /// No description provided for @rideParticipantsHidden.
  ///
  /// In fr, this message translates to:
  /// **'La liste des participants est réservée aux participants de cette balade.'**
  String get rideParticipantsHidden;

  /// No description provided for @rideRemoveParticipant.
  ///
  /// In fr, this message translates to:
  /// **'Retirer de la balade'**
  String get rideRemoveParticipant;

  /// No description provided for @rideRemoveConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Retirer {name} de la balade ? Cette personne ne pourra pas revenir d\'elle-même.'**
  String rideRemoveConfirm(String name);

  /// No description provided for @rideInvitationTitle.
  ///
  /// In fr, this message translates to:
  /// **'Invitation à la balade « {title} »'**
  String rideInvitationTitle(String title);

  /// No description provided for @validationRideTitle.
  ///
  /// In fr, this message translates to:
  /// **'Entre 3 et 100 caractères'**
  String get validationRideTitle;

  /// No description provided for @validationRidePlace.
  ///
  /// In fr, this message translates to:
  /// **'Entre 2 et 120 caractères'**
  String get validationRidePlace;

  /// No description provided for @validationMaxParticipants.
  ///
  /// In fr, this message translates to:
  /// **'Entre 2 et 500, ou laisser vide'**
  String get validationMaxParticipants;

  /// No description provided for @validationBikeTypes.
  ///
  /// In fr, this message translates to:
  /// **'Choisissez au moins un type de moto.'**
  String get validationBikeTypes;

  /// No description provided for @rideOrganizerDeleted.
  ///
  /// In fr, this message translates to:
  /// **'compte supprimé'**
  String get rideOrganizerDeleted;

  /// No description provided for @errorOrganizesActiveRides.
  ///
  /// In fr, this message translates to:
  /// **'Annulez d\'abord les balades que vous organisez et qui comptent d\'autres inscrits.'**
  String get errorOrganizesActiveRides;

  /// No description provided for @deleteAccountBlockedRidesTitle.
  ///
  /// In fr, this message translates to:
  /// **'Annulez d\'abord vos balades actives'**
  String get deleteAccountBlockedRidesTitle;

  /// No description provided for @deleteAccountBlockedRidesBody.
  ///
  /// In fr, this message translates to:
  /// **'Vous organisez des balades qui comptent d\'autres inscrits : {rides}. Annulez-les depuis leur fiche avant de supprimer votre compte.'**
  String deleteAccountBlockedRidesBody(String rides);

  /// No description provided for @errorSignupDisabled.
  ///
  /// In fr, this message translates to:
  /// **'Les inscriptions par e-mail sont désactivées sur le serveur. Contactez l\'administrateur de Rider Group.'**
  String get errorSignupDisabled;

  /// No description provided for @convoyTitle.
  ///
  /// In fr, this message translates to:
  /// **'Mode Convoi'**
  String get convoyTitle;

  /// No description provided for @convoyOpen.
  ///
  /// In fr, this message translates to:
  /// **'Ouvrir le mode Convoi'**
  String get convoyOpen;

  /// No description provided for @convoySafety.
  ///
  /// In fr, this message translates to:
  /// **'Ne manipulez pas le téléphone en roulant : arrêtez-vous en lieu sûr.'**
  String get convoySafety;

  /// No description provided for @convoyStartSharing.
  ///
  /// In fr, this message translates to:
  /// **'Partager ma position'**
  String get convoyStartSharing;

  /// No description provided for @convoyStopSharing.
  ///
  /// In fr, this message translates to:
  /// **'Arrêter le partage'**
  String get convoyStopSharing;

  /// No description provided for @convoySharingOff.
  ///
  /// In fr, this message translates to:
  /// **'Votre position n\'est pas partagée.'**
  String get convoySharingOff;

  /// No description provided for @convoySharingStarting.
  ///
  /// In fr, this message translates to:
  /// **'Activation du partage…'**
  String get convoySharingStarting;

  /// No description provided for @convoyWaitingFix.
  ///
  /// In fr, this message translates to:
  /// **'Partage actif — recherche du signal GPS…'**
  String get convoyWaitingFix;

  /// No description provided for @convoyLastSent.
  ///
  /// In fr, this message translates to:
  /// **'Partage actif — dernière position envoyée à {time}. Il s\'arrête si vous quittez cet écran.'**
  String convoyLastSent(String time);

  /// No description provided for @convoyNotSent.
  ///
  /// In fr, this message translates to:
  /// **'Position NON transmise (réseau ?). Nouvel essai automatique.'**
  String get convoyNotSent;

  /// No description provided for @convoyLocationOff.
  ///
  /// In fr, this message translates to:
  /// **'La localisation du téléphone est désactivée. Activez-la dans les réglages.'**
  String get convoyLocationOff;

  /// No description provided for @convoyLocationDenied.
  ///
  /// In fr, this message translates to:
  /// **'Rider Group n\'a pas l\'autorisation d\'utiliser votre position.'**
  String get convoyLocationDenied;

  /// No description provided for @convoyLocationDeniedForever.
  ///
  /// In fr, this message translates to:
  /// **'Autorisation refusée définitivement : modifiez-la dans les réglages du téléphone.'**
  String get convoyLocationDeniedForever;

  /// No description provided for @convoyNotRunningTitle.
  ///
  /// In fr, this message translates to:
  /// **'La balade n\'est pas en cours'**
  String get convoyNotRunningTitle;

  /// No description provided for @convoyNotRunningBody.
  ///
  /// In fr, this message translates to:
  /// **'Le mode Convoi est disponible uniquement pendant la balade.'**
  String get convoyNotRunningBody;

  /// No description provided for @convoyParticipantsOnly.
  ///
  /// In fr, this message translates to:
  /// **'Le mode Convoi est réservé aux participants confirmés.'**
  String get convoyParticipantsOnly;

  /// No description provided for @convoyYou.
  ///
  /// In fr, this message translates to:
  /// **'Vous'**
  String get convoyYou;

  /// No description provided for @convoyRoleLeader.
  ///
  /// In fr, this message translates to:
  /// **'chef de convoi'**
  String get convoyRoleLeader;

  /// No description provided for @convoyRoleSweeper.
  ///
  /// In fr, this message translates to:
  /// **'serre-file'**
  String get convoyRoleSweeper;

  /// No description provided for @convoyNotSharing.
  ///
  /// In fr, this message translates to:
  /// **'Ne partage pas sa position'**
  String get convoyNotSharing;

  /// No description provided for @convoyLive.
  ///
  /// In fr, this message translates to:
  /// **'Position à jour'**
  String get convoyLive;

  /// No description provided for @convoyAging.
  ///
  /// In fr, this message translates to:
  /// **'Position de plus d\'une minute'**
  String get convoyAging;

  /// No description provided for @convoyStale.
  ///
  /// In fr, this message translates to:
  /// **'Position ancienne ({minutes} min) : réseau absent ou arrêt — à vérifier'**
  String convoyStale(int minutes);

  /// No description provided for @convoySeparated.
  ///
  /// In fr, this message translates to:
  /// **'À {km} km du chef de convoi — peut-être séparé'**
  String convoySeparated(String km);

  /// No description provided for @convoyAssignRole.
  ///
  /// In fr, this message translates to:
  /// **'Rôle de convoi'**
  String get convoyAssignRole;

  /// No description provided for @convoyMakeLeader.
  ///
  /// In fr, this message translates to:
  /// **'Nommer chef de convoi'**
  String get convoyMakeLeader;

  /// No description provided for @convoyMakeSweeper.
  ///
  /// In fr, this message translates to:
  /// **'Nommer serre-file'**
  String get convoyMakeSweeper;

  /// No description provided for @convoyClearRole.
  ///
  /// In fr, this message translates to:
  /// **'Retirer le rôle de convoi'**
  String get convoyClearRole;

  /// No description provided for @errorRideNotInProgress.
  ///
  /// In fr, this message translates to:
  /// **'La balade n\'est pas en cours : le partage de position est arrêté.'**
  String get errorRideNotInProgress;

  /// No description provided for @errorSharingDisabled.
  ///
  /// In fr, this message translates to:
  /// **'Le partage de position est désactivé.'**
  String get errorSharingDisabled;

  /// No description provided for @errorAlertClosed.
  ///
  /// In fr, this message translates to:
  /// **'Cette alerte est déjà close.'**
  String get errorAlertClosed;

  /// No description provided for @errorOwnAlert.
  ///
  /// In fr, this message translates to:
  /// **'Vous ne pouvez pas accuser réception de votre propre alerte.'**
  String get errorOwnAlert;

  /// No description provided for @sosTitle.
  ///
  /// In fr, this message translates to:
  /// **'SOS et assistance'**
  String get sosTitle;

  /// No description provided for @sosOpen.
  ///
  /// In fr, this message translates to:
  /// **'SOS'**
  String get sosOpen;

  /// No description provided for @sosDisclaimer.
  ///
  /// In fr, this message translates to:
  /// **'Rider Group prévient les participants de la balade. Ce n\'est pas un service de secours : en cas de danger, appelez les secours.'**
  String get sosDisclaimer;

  /// No description provided for @sosCall.
  ///
  /// In fr, this message translates to:
  /// **'Appeler le {number}'**
  String sosCall(String number);

  /// No description provided for @sosCallFailed.
  ///
  /// In fr, this message translates to:
  /// **'Impossible d\'ouvrir le téléphone. Composez le {number} vous-même.'**
  String sosCallFailed(String number);

  /// No description provided for @sosChooseKind.
  ///
  /// In fr, this message translates to:
  /// **'Que se passe-t-il ?'**
  String get sosChooseKind;

  /// No description provided for @sosKindBreakdown.
  ///
  /// In fr, this message translates to:
  /// **'Panne'**
  String get sosKindBreakdown;

  /// No description provided for @sosKindAccident.
  ///
  /// In fr, this message translates to:
  /// **'Accident'**
  String get sosKindAccident;

  /// No description provided for @sosKindAssistance.
  ///
  /// In fr, this message translates to:
  /// **'Besoin d\'aide'**
  String get sosKindAssistance;

  /// No description provided for @sosKindDelay.
  ///
  /// In fr, this message translates to:
  /// **'Je suis en retard'**
  String get sosKindDelay;

  /// No description provided for @sosConfirmTitle.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer l\'alerte « {kind} » ?'**
  String sosConfirmTitle(String kind);

  /// No description provided for @sosConfirmBody.
  ///
  /// In fr, this message translates to:
  /// **'Les participants de la balade recevront votre alerte et votre dernière position connue.'**
  String get sosConfirmBody;

  /// No description provided for @sosConfirmSend.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer l\'alerte'**
  String get sosConfirmSend;

  /// No description provided for @sosSending.
  ///
  /// In fr, this message translates to:
  /// **'Envoi en cours… L\'alerte n\'est PAS encore transmise.'**
  String get sosSending;

  /// No description provided for @sosFailedTitle.
  ///
  /// In fr, this message translates to:
  /// **'ALERTE NON TRANSMISE'**
  String get sosFailedTitle;

  /// No description provided for @sosFailedBody.
  ///
  /// In fr, this message translates to:
  /// **'Personne n\'a été prévenu. Réessayez ou appelez directement.'**
  String get sosFailedBody;

  /// No description provided for @sosRetry.
  ///
  /// In fr, this message translates to:
  /// **'Réessayer l\'envoi'**
  String get sosRetry;

  /// No description provided for @sosAbandon.
  ///
  /// In fr, this message translates to:
  /// **'Abandonner'**
  String get sosAbandon;

  /// No description provided for @sosSentTitle.
  ///
  /// In fr, this message translates to:
  /// **'Alerte transmise à {time}'**
  String sosSentTitle(String time);

  /// No description provided for @sosNoAckYet.
  ///
  /// In fr, this message translates to:
  /// **'Pas encore d\'accusé de réception.'**
  String get sosNoAckYet;

  /// No description provided for @sosAckedBy.
  ///
  /// In fr, this message translates to:
  /// **'Vu par : {names}'**
  String sosAckedBy(String names);

  /// No description provided for @sosPositionDevice.
  ///
  /// In fr, this message translates to:
  /// **'Position GPS envoyée'**
  String get sosPositionDevice;

  /// No description provided for @sosPositionConvoy.
  ///
  /// In fr, this message translates to:
  /// **'Dernière position du mode Convoi envoyée'**
  String get sosPositionConvoy;

  /// No description provided for @sosPositionNone.
  ///
  /// In fr, this message translates to:
  /// **'Aucune position disponible'**
  String get sosPositionNone;

  /// No description provided for @sosCancelMine.
  ///
  /// In fr, this message translates to:
  /// **'Annuler (fausse alerte)'**
  String get sosCancelMine;

  /// No description provided for @sosResolveMine.
  ///
  /// In fr, this message translates to:
  /// **'Problème résolu'**
  String get sosResolveMine;

  /// No description provided for @sosIncomingTitle.
  ///
  /// In fr, this message translates to:
  /// **'Alertes en cours'**
  String get sosIncomingTitle;

  /// No description provided for @sosIncomingFrom.
  ///
  /// In fr, this message translates to:
  /// **'{kind} — {name}'**
  String sosIncomingFrom(String kind, String name);

  /// No description provided for @sosSince.
  ///
  /// In fr, this message translates to:
  /// **'Depuis {time}'**
  String sosSince(String time);

  /// No description provided for @sosAck.
  ///
  /// In fr, this message translates to:
  /// **'J\'ai vu, je m\'en occupe'**
  String get sosAck;

  /// No description provided for @sosAcked.
  ///
  /// In fr, this message translates to:
  /// **'Vous avez accusé réception'**
  String get sosAcked;

  /// No description provided for @sosOpenMap.
  ///
  /// In fr, this message translates to:
  /// **'Voir sur la carte'**
  String get sosOpenMap;

  /// No description provided for @sosResolveByManager.
  ///
  /// In fr, this message translates to:
  /// **'Marquer comme résolue'**
  String get sosResolveByManager;

  /// No description provided for @sosClosedResolved.
  ///
  /// In fr, this message translates to:
  /// **'Alerte résolue'**
  String get sosClosedResolved;

  /// No description provided for @sosClosedCancelled.
  ///
  /// In fr, this message translates to:
  /// **'Alerte annulée'**
  String get sosClosedCancelled;

  /// No description provided for @sosParticipantsOnly.
  ///
  /// In fr, this message translates to:
  /// **'Le SOS est réservé aux participants de la balade en cours.'**
  String get sosParticipantsOnly;

  /// No description provided for @sosNotRunningBody.
  ///
  /// In fr, this message translates to:
  /// **'Le SOS est disponible pendant une balade en cours. En dehors, appelez directement les secours.'**
  String get sosNotRunningBody;

  /// No description provided for @sosBanner.
  ///
  /// In fr, this message translates to:
  /// **'SOS : {kind} dans votre balade'**
  String sosBanner(String kind);

  /// No description provided for @sosBannerMore.
  ///
  /// In fr, this message translates to:
  /// **'+{count} autre(s)'**
  String sosBannerMore(int count);

  /// No description provided for @sosBannerView.
  ///
  /// In fr, this message translates to:
  /// **'Voir'**
  String get sosBannerView;

  /// No description provided for @sosBannerDismiss.
  ///
  /// In fr, this message translates to:
  /// **'Masquer'**
  String get sosBannerDismiss;

  /// No description provided for @settingsSafety.
  ///
  /// In fr, this message translates to:
  /// **'Sécurité'**
  String get settingsSafety;

  /// No description provided for @settingsEmergencyNumber.
  ///
  /// In fr, this message translates to:
  /// **'Numéro d\'appel d\'urgence'**
  String get settingsEmergencyNumber;

  /// No description provided for @settingsEmergencyNumberHint.
  ///
  /// In fr, this message translates to:
  /// **'Proposé sur l\'écran SOS. Sa disponibilité dépend du pays et de l\'opérateur.'**
  String get settingsEmergencyNumberHint;

  /// No description provided for @settingsEmergencyNumberInvalid.
  ///
  /// In fr, this message translates to:
  /// **'Numéro invalide (chiffres uniquement, + autorisé au début).'**
  String get settingsEmergencyNumberInvalid;

  /// No description provided for @blockAction.
  ///
  /// In fr, this message translates to:
  /// **'Bloquer {name}'**
  String blockAction(String name);

  /// No description provided for @blockShort.
  ///
  /// In fr, this message translates to:
  /// **'Bloquer'**
  String get blockShort;

  /// No description provided for @blockTitle.
  ///
  /// In fr, this message translates to:
  /// **'Bloquer {name} ?'**
  String blockTitle(String name);

  /// No description provided for @blockBody.
  ///
  /// In fr, this message translates to:
  /// **'Vous ne verrez plus ses publications ni ses commentaires, et vous ne pourrez plus vous écrire. Cette personne n\'est pas prévenue. Vous pourrez débloquer à tout moment depuis votre profil.'**
  String get blockBody;

  /// No description provided for @blockConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Bloquer'**
  String get blockConfirm;

  /// No description provided for @blockDone.
  ///
  /// In fr, this message translates to:
  /// **'{name} est bloqué.'**
  String blockDone(String name);

  /// No description provided for @unblockAction.
  ///
  /// In fr, this message translates to:
  /// **'Débloquer'**
  String get unblockAction;

  /// No description provided for @blockedUsersTitle.
  ///
  /// In fr, this message translates to:
  /// **'Motards bloqués'**
  String get blockedUsersTitle;

  /// No description provided for @blockedUsersEmptyTitle.
  ///
  /// In fr, this message translates to:
  /// **'Aucun motard bloqué'**
  String get blockedUsersEmptyTitle;

  /// No description provided for @blockedUsersEmptyBody.
  ///
  /// In fr, this message translates to:
  /// **'Depuis une publication ou un profil, le menu permet de bloquer un motard.'**
  String get blockedUsersEmptyBody;

  /// No description provided for @chatTitle.
  ///
  /// In fr, this message translates to:
  /// **'Conversation'**
  String get chatTitle;

  /// No description provided for @chatHint.
  ///
  /// In fr, this message translates to:
  /// **'Votre message'**
  String get chatHint;

  /// No description provided for @chatSend.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer'**
  String get chatSend;

  /// No description provided for @chatSending.
  ///
  /// In fr, this message translates to:
  /// **'Envoi…'**
  String get chatSending;

  /// No description provided for @chatFailed.
  ///
  /// In fr, this message translates to:
  /// **'Non envoyé — touchez pour réessayer'**
  String get chatFailed;

  /// No description provided for @chatDeleted.
  ///
  /// In fr, this message translates to:
  /// **'Message supprimé'**
  String get chatDeleted;

  /// No description provided for @chatHiddenNotice.
  ///
  /// In fr, this message translates to:
  /// **'Message masqué par la modération'**
  String get chatHiddenNotice;

  /// No description provided for @chatNoMessages.
  ///
  /// In fr, this message translates to:
  /// **'Aucun message pour l\'instant'**
  String get chatNoMessages;

  /// No description provided for @chatBlockedNotice.
  ///
  /// In fr, this message translates to:
  /// **'Vous ne pouvez pas écrire dans cette conversation (motard bloqué).'**
  String get chatBlockedNotice;

  /// No description provided for @chatDeleteTitle.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer ce message ?'**
  String get chatDeleteTitle;

  /// No description provided for @chatDeleteBody.
  ///
  /// In fr, this message translates to:
  /// **'Il sera remplacé par « Message supprimé » pour tout le monde.'**
  String get chatDeleteBody;

  /// No description provided for @chatLeave.
  ///
  /// In fr, this message translates to:
  /// **'Quitter le groupe'**
  String get chatLeave;

  /// No description provided for @chatLeaveTitle.
  ///
  /// In fr, this message translates to:
  /// **'Quitter ce groupe ?'**
  String get chatLeaveTitle;

  /// No description provided for @chatLeaveBody.
  ///
  /// In fr, this message translates to:
  /// **'Vous ne recevrez plus ses messages.'**
  String get chatLeaveBody;

  /// No description provided for @chatSeeProfile.
  ///
  /// In fr, this message translates to:
  /// **'Voir le profil'**
  String get chatSeeProfile;

  /// No description provided for @chatSeeRide.
  ///
  /// In fr, this message translates to:
  /// **'Voir la balade'**
  String get chatSeeRide;

  /// No description provided for @clubPostsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Publications du club'**
  String get clubPostsTitle;

  /// No description provided for @clubNewPost.
  ///
  /// In fr, this message translates to:
  /// **'Publier dans le club'**
  String get clubNewPost;

  /// No description provided for @clubPostsEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucune publication dans ce club pour l\'instant.'**
  String get clubPostsEmpty;

  /// No description provided for @commentsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Commentaires'**
  String get commentsTitle;

  /// No description provided for @commentsEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucun commentaire. Soyez le premier !'**
  String get commentsEmpty;

  /// No description provided for @commentHint.
  ///
  /// In fr, this message translates to:
  /// **'Votre commentaire'**
  String get commentHint;

  /// No description provided for @commentSend.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer le commentaire'**
  String get commentSend;

  /// No description provided for @commentNotSent.
  ///
  /// In fr, this message translates to:
  /// **'Commentaire non envoyé.'**
  String get commentNotSent;

  /// No description provided for @commentHiddenNotice.
  ///
  /// In fr, this message translates to:
  /// **'Commentaire masqué par la modération'**
  String get commentHiddenNotice;

  /// No description provided for @errorBlocked.
  ///
  /// In fr, this message translates to:
  /// **'Action impossible : l\'un de vous a bloqué l\'autre.'**
  String get errorBlocked;

  /// No description provided for @errorContentHidden.
  ///
  /// In fr, this message translates to:
  /// **'Ce contenu est masqué par la modération.'**
  String get errorContentHidden;

  /// No description provided for @errorConversationNotFound.
  ///
  /// In fr, this message translates to:
  /// **'Cette conversation n\'existe pas ou ne vous est plus accessible.'**
  String get errorConversationNotFound;

  /// No description provided for @feedLoadError.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de charger les publications. Vérifiez votre connexion.'**
  String get feedLoadError;

  /// No description provided for @messagesNew.
  ///
  /// In fr, this message translates to:
  /// **'Nouveau message'**
  String get messagesNew;

  /// No description provided for @moderationTitle.
  ///
  /// In fr, this message translates to:
  /// **'Modération'**
  String get moderationTitle;

  /// No description provided for @moderationEmptyTitle.
  ///
  /// In fr, this message translates to:
  /// **'Rien à traiter'**
  String get moderationEmptyTitle;

  /// No description provided for @moderationEmptyBody.
  ///
  /// In fr, this message translates to:
  /// **'Aucun signalement en attente.'**
  String get moderationEmptyBody;

  /// No description provided for @moderationReports.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{1 signalement} other{{count} signalements}}'**
  String moderationReports(int count);

  /// No description provided for @moderationAuthor.
  ///
  /// In fr, this message translates to:
  /// **'Auteur : {name}'**
  String moderationAuthor(String name);

  /// No description provided for @moderationCurrentlyHidden.
  ///
  /// In fr, this message translates to:
  /// **'Actuellement masqué'**
  String get moderationCurrentlyHidden;

  /// No description provided for @moderationHide.
  ///
  /// In fr, this message translates to:
  /// **'Masquer'**
  String get moderationHide;

  /// No description provided for @moderationRestore.
  ///
  /// In fr, this message translates to:
  /// **'Rétablir'**
  String get moderationRestore;

  /// No description provided for @moderationDismiss.
  ///
  /// In fr, this message translates to:
  /// **'Classer sans suite'**
  String get moderationDismiss;

  /// No description provided for @moderationDone.
  ///
  /// In fr, this message translates to:
  /// **'Décision enregistrée.'**
  String get moderationDone;

  /// No description provided for @newConvDirect.
  ///
  /// In fr, this message translates to:
  /// **'Privée'**
  String get newConvDirect;

  /// No description provided for @newConvGroup.
  ///
  /// In fr, this message translates to:
  /// **'Groupe'**
  String get newConvGroup;

  /// No description provided for @newConvUsername.
  ///
  /// In fr, this message translates to:
  /// **'Pseudonyme du motard'**
  String get newConvUsername;

  /// No description provided for @newConvOpen.
  ///
  /// In fr, this message translates to:
  /// **'Écrire'**
  String get newConvOpen;

  /// No description provided for @newConvGroupTitle.
  ///
  /// In fr, this message translates to:
  /// **'Nom du groupe'**
  String get newConvGroupTitle;

  /// No description provided for @newConvAddMember.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter ce motard'**
  String get newConvAddMember;

  /// No description provided for @newConvCreateGroup.
  ///
  /// In fr, this message translates to:
  /// **'Créer le groupe'**
  String get newConvCreateGroup;

  /// No description provided for @newConvUserNotFound.
  ///
  /// In fr, this message translates to:
  /// **'Aucun motard visible avec ce pseudonyme.'**
  String get newConvUserNotFound;

  /// No description provided for @postTitle.
  ///
  /// In fr, this message translates to:
  /// **'Publication'**
  String get postTitle;

  /// No description provided for @postNewTitle.
  ///
  /// In fr, this message translates to:
  /// **'Nouvelle publication'**
  String get postNewTitle;

  /// No description provided for @postNewClubTitle.
  ///
  /// In fr, this message translates to:
  /// **'Publier dans le club'**
  String get postNewClubTitle;

  /// No description provided for @postPublish.
  ///
  /// In fr, this message translates to:
  /// **'Publier'**
  String get postPublish;

  /// No description provided for @postBodyHint.
  ///
  /// In fr, this message translates to:
  /// **'Partagez une sortie, une photo, un conseil…'**
  String get postBodyHint;

  /// No description provided for @postEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Écrivez un texte ou ajoutez une photo.'**
  String get postEmpty;

  /// No description provided for @postNotSent.
  ///
  /// In fr, this message translates to:
  /// **'Publication NON envoyée.'**
  String get postNotSent;

  /// No description provided for @postPublished.
  ///
  /// In fr, this message translates to:
  /// **'Publication partagée.'**
  String get postPublished;

  /// No description provided for @postGuidelines.
  ///
  /// In fr, this message translates to:
  /// **'Restez respectueux. Les contenus signalés par plusieurs motards sont masqués en attendant la modération.'**
  String get postGuidelines;

  /// No description provided for @postAudiencePublic.
  ///
  /// In fr, this message translates to:
  /// **'Tous les motards'**
  String get postAudiencePublic;

  /// No description provided for @postAudienceClub.
  ///
  /// In fr, this message translates to:
  /// **'Membres du club'**
  String get postAudienceClub;

  /// No description provided for @postAudienceClubShort.
  ///
  /// In fr, this message translates to:
  /// **'membres'**
  String get postAudienceClubShort;

  /// No description provided for @postHiddenNotice.
  ///
  /// In fr, this message translates to:
  /// **'Masquée par la modération : visible seulement par vous et les modérateurs.'**
  String get postHiddenNotice;

  /// No description provided for @postDeleteTitle.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer cette publication ?'**
  String get postDeleteTitle;

  /// No description provided for @postDeleteBody.
  ///
  /// In fr, this message translates to:
  /// **'La publication, ses photos et ses commentaires seront supprimés.'**
  String get postDeleteBody;

  /// No description provided for @postDeleted.
  ///
  /// In fr, this message translates to:
  /// **'Publication supprimée.'**
  String get postDeleted;

  /// No description provided for @postNotFoundTitle.
  ///
  /// In fr, this message translates to:
  /// **'Publication introuvable'**
  String get postNotFoundTitle;

  /// No description provided for @postNotFoundBody.
  ///
  /// In fr, this message translates to:
  /// **'Elle a été supprimée, masquée, ou ne vous est pas accessible.'**
  String get postNotFoundBody;

  /// No description provided for @reactionLike.
  ///
  /// In fr, this message translates to:
  /// **'J\'aime'**
  String get reactionLike;

  /// No description provided for @reactionFire.
  ///
  /// In fr, this message translates to:
  /// **'En feu'**
  String get reactionFire;

  /// No description provided for @reactionRespect.
  ///
  /// In fr, this message translates to:
  /// **'Respect'**
  String get reactionRespect;

  /// No description provided for @reportAction.
  ///
  /// In fr, this message translates to:
  /// **'Signaler'**
  String get reportAction;

  /// No description provided for @reportTitle.
  ///
  /// In fr, this message translates to:
  /// **'Signaler : {target}'**
  String reportTitle(String target);

  /// No description provided for @reportDetails.
  ///
  /// In fr, this message translates to:
  /// **'Précisions (facultatif)'**
  String get reportDetails;

  /// No description provided for @reportSend.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer le signalement'**
  String get reportSend;

  /// No description provided for @reportSent.
  ///
  /// In fr, this message translates to:
  /// **'Signalement envoyé. Merci.'**
  String get reportSent;

  /// No description provided for @reportTargetPost.
  ///
  /// In fr, this message translates to:
  /// **'publication'**
  String get reportTargetPost;

  /// No description provided for @reportTargetComment.
  ///
  /// In fr, this message translates to:
  /// **'commentaire'**
  String get reportTargetComment;

  /// No description provided for @reportTargetMessage.
  ///
  /// In fr, this message translates to:
  /// **'message'**
  String get reportTargetMessage;

  /// No description provided for @reportTargetUser.
  ///
  /// In fr, this message translates to:
  /// **'motard'**
  String get reportTargetUser;

  /// No description provided for @reportReasonSpam.
  ///
  /// In fr, this message translates to:
  /// **'Spam ou publicité'**
  String get reportReasonSpam;

  /// No description provided for @reportReasonHarassment.
  ///
  /// In fr, this message translates to:
  /// **'Harcèlement ou insulte'**
  String get reportReasonHarassment;

  /// No description provided for @reportReasonHate.
  ///
  /// In fr, this message translates to:
  /// **'Haine ou discrimination'**
  String get reportReasonHate;

  /// No description provided for @reportReasonViolence.
  ///
  /// In fr, this message translates to:
  /// **'Violence ou danger'**
  String get reportReasonViolence;

  /// No description provided for @reportReasonNudity.
  ///
  /// In fr, this message translates to:
  /// **'Nudité ou contenu sexuel'**
  String get reportReasonNudity;

  /// No description provided for @reportReasonScam.
  ///
  /// In fr, this message translates to:
  /// **'Arnaque'**
  String get reportReasonScam;

  /// No description provided for @reportReasonOther.
  ///
  /// In fr, this message translates to:
  /// **'Autre'**
  String get reportReasonOther;

  /// No description provided for @rideOpenChat.
  ///
  /// In fr, this message translates to:
  /// **'Discussion de la balade'**
  String get rideOpenChat;

  /// No description provided for @riderProfileTitle.
  ///
  /// In fr, this message translates to:
  /// **'Motard'**
  String get riderProfileTitle;

  /// No description provided for @riderSendMessage.
  ///
  /// In fr, this message translates to:
  /// **'Message'**
  String get riderSendMessage;

  /// No description provided for @riderPostsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Publications'**
  String get riderPostsTitle;

  /// No description provided for @riderNoPosts.
  ///
  /// In fr, this message translates to:
  /// **'Aucune publication visible.'**
  String get riderNoPosts;

  /// No description provided for @riderBlockedNotice.
  ///
  /// In fr, this message translates to:
  /// **'Vous avez bloqué ce motard.'**
  String get riderBlockedNotice;

  /// No description provided for @riderNotVisibleTitle.
  ///
  /// In fr, this message translates to:
  /// **'Profil non visible'**
  String get riderNotVisibleTitle;

  /// No description provided for @riderNotVisibleBody.
  ///
  /// In fr, this message translates to:
  /// **'Ce motard a choisi de limiter la visibilité de son profil.'**
  String get riderNotVisibleBody;

  /// No description provided for @timeJustNow.
  ///
  /// In fr, this message translates to:
  /// **'à l\'instant'**
  String get timeJustNow;

  /// No description provided for @timeMinutesAgo.
  ///
  /// In fr, this message translates to:
  /// **'il y a {minutes} min'**
  String timeMinutesAgo(int minutes);

  /// No description provided for @timeHoursAgo.
  ///
  /// In fr, this message translates to:
  /// **'il y a {hours} h'**
  String timeHoursAgo(int hours);

  /// No description provided for @buildLabel.
  ///
  /// In fr, this message translates to:
  /// **'Version : {build}'**
  String buildLabel(String build);

  /// No description provided for @convoyRoleButton.
  ///
  /// In fr, this message translates to:
  /// **'Rôle'**
  String get convoyRoleButton;

  /// No description provided for @actionClose.
  ///
  /// In fr, this message translates to:
  /// **'Fermer'**
  String get actionClose;

  /// No description provided for @actionEdit.
  ///
  /// In fr, this message translates to:
  /// **'Modifier'**
  String get actionEdit;

  /// No description provided for @validationTooShort.
  ///
  /// In fr, this message translates to:
  /// **'Au moins {min} caractères'**
  String validationTooShort(int min);

  /// No description provided for @marketSell.
  ///
  /// In fr, this message translates to:
  /// **'Vendre'**
  String get marketSell;

  /// No description provided for @marketSearchHint.
  ///
  /// In fr, this message translates to:
  /// **'Rechercher : casque, Honda, pneu…'**
  String get marketSearchHint;

  /// No description provided for @marketFilters.
  ///
  /// In fr, this message translates to:
  /// **'Filtres'**
  String get marketFilters;

  /// No description provided for @marketMaxPrice.
  ///
  /// In fr, this message translates to:
  /// **'Prix maximum'**
  String get marketMaxPrice;

  /// No description provided for @marketAnyCurrency.
  ///
  /// In fr, this message translates to:
  /// **'Toutes'**
  String get marketAnyCurrency;

  /// No description provided for @marketApplyFilters.
  ///
  /// In fr, this message translates to:
  /// **'Appliquer'**
  String get marketApplyFilters;

  /// No description provided for @marketAll.
  ///
  /// In fr, this message translates to:
  /// **'Toutes'**
  String get marketAll;

  /// No description provided for @marketMine.
  ///
  /// In fr, this message translates to:
  /// **'Mes annonces'**
  String get marketMine;

  /// No description provided for @marketFavorites.
  ///
  /// In fr, this message translates to:
  /// **'Favoris'**
  String get marketFavorites;

  /// No description provided for @marketSafety.
  ///
  /// In fr, this message translates to:
  /// **'Aucun paiement dans Rider Group : la vente se conclut directement entre vous. Voyez l\'article avant de payer et méfiez-vous des demandes d\'avance.'**
  String get marketSafety;

  /// No description provided for @listingCatMotorcycle.
  ///
  /// In fr, this message translates to:
  /// **'Motos'**
  String get listingCatMotorcycle;

  /// No description provided for @listingCatParts.
  ///
  /// In fr, this message translates to:
  /// **'Pièces'**
  String get listingCatParts;

  /// No description provided for @listingCatHelmet.
  ///
  /// In fr, this message translates to:
  /// **'Casques'**
  String get listingCatHelmet;

  /// No description provided for @listingCatProtection.
  ///
  /// In fr, this message translates to:
  /// **'Protections'**
  String get listingCatProtection;

  /// No description provided for @listingCatAccessories.
  ///
  /// In fr, this message translates to:
  /// **'Accessoires'**
  String get listingCatAccessories;

  /// No description provided for @listingCatOther.
  ///
  /// In fr, this message translates to:
  /// **'Autres'**
  String get listingCatOther;

  /// No description provided for @listingCondNew.
  ///
  /// In fr, this message translates to:
  /// **'Neuf'**
  String get listingCondNew;

  /// No description provided for @listingCondLikeNew.
  ///
  /// In fr, this message translates to:
  /// **'Comme neuf'**
  String get listingCondLikeNew;

  /// No description provided for @listingCondGood.
  ///
  /// In fr, this message translates to:
  /// **'Bon état'**
  String get listingCondGood;

  /// No description provided for @listingCondFair.
  ///
  /// In fr, this message translates to:
  /// **'État correct'**
  String get listingCondFair;

  /// No description provided for @listingCondForParts.
  ///
  /// In fr, this message translates to:
  /// **'Pour pièces'**
  String get listingCondForParts;

  /// No description provided for @listingStatusAvailable.
  ///
  /// In fr, this message translates to:
  /// **'Disponible'**
  String get listingStatusAvailable;

  /// No description provided for @listingStatusReserved.
  ///
  /// In fr, this message translates to:
  /// **'Réservé'**
  String get listingStatusReserved;

  /// No description provided for @listingStatusSold.
  ///
  /// In fr, this message translates to:
  /// **'Vendu'**
  String get listingStatusSold;

  /// No description provided for @listingStatusTitle.
  ///
  /// In fr, this message translates to:
  /// **'Statut de l\'annonce'**
  String get listingStatusTitle;

  /// No description provided for @listingPriceOnRequest.
  ///
  /// In fr, this message translates to:
  /// **'Prix à discuter'**
  String get listingPriceOnRequest;

  /// No description provided for @listingTitle.
  ///
  /// In fr, this message translates to:
  /// **'Annonce'**
  String get listingTitle;

  /// No description provided for @listingNewTitle.
  ///
  /// In fr, this message translates to:
  /// **'Nouvelle annonce'**
  String get listingNewTitle;

  /// No description provided for @listingEditTitle.
  ///
  /// In fr, this message translates to:
  /// **'Modifier l\'annonce'**
  String get listingEditTitle;

  /// No description provided for @listingTitleField.
  ///
  /// In fr, this message translates to:
  /// **'Titre'**
  String get listingTitleField;

  /// No description provided for @listingCategory.
  ///
  /// In fr, this message translates to:
  /// **'Catégorie'**
  String get listingCategory;

  /// No description provided for @listingCondition.
  ///
  /// In fr, this message translates to:
  /// **'État'**
  String get listingCondition;

  /// No description provided for @listingPriceField.
  ///
  /// In fr, this message translates to:
  /// **'Prix indicatif'**
  String get listingPriceField;

  /// No description provided for @listingPriceHelper.
  ///
  /// In fr, this message translates to:
  /// **'Vide : prix à discuter'**
  String get listingPriceHelper;

  /// No description provided for @listingPriceInvalid.
  ///
  /// In fr, this message translates to:
  /// **'Prix invalide'**
  String get listingPriceInvalid;

  /// No description provided for @listingCity.
  ///
  /// In fr, this message translates to:
  /// **'Ville'**
  String get listingCity;

  /// No description provided for @listingArea.
  ///
  /// In fr, this message translates to:
  /// **'Quartier ou commune (facultatif)'**
  String get listingArea;

  /// No description provided for @listingAreaHelper.
  ///
  /// In fr, this message translates to:
  /// **'Jamais d\'adresse exacte'**
  String get listingAreaHelper;

  /// No description provided for @listingPhotos.
  ///
  /// In fr, this message translates to:
  /// **'Photos ({count}/10)'**
  String listingPhotos(int count);

  /// No description provided for @listingPublish.
  ///
  /// In fr, this message translates to:
  /// **'Publier l\'annonce'**
  String get listingPublish;

  /// No description provided for @listingPublishedDone.
  ///
  /// In fr, this message translates to:
  /// **'Annonce publiée.'**
  String get listingPublishedDone;

  /// No description provided for @listingSaved.
  ///
  /// In fr, this message translates to:
  /// **'Annonce enregistrée.'**
  String get listingSaved;

  /// No description provided for @listingNotSent.
  ///
  /// In fr, this message translates to:
  /// **'Annonce NON envoyée.'**
  String get listingNotSent;

  /// No description provided for @listingNoPayment.
  ///
  /// In fr, this message translates to:
  /// **'Le prix est indicatif : aucun paiement ne passe par l\'application.'**
  String get listingNoPayment;

  /// No description provided for @listingPublished.
  ///
  /// In fr, this message translates to:
  /// **'Publiée {time}'**
  String listingPublished(String time);

  /// No description provided for @listingSeller.
  ///
  /// In fr, this message translates to:
  /// **'Vendeur'**
  String get listingSeller;

  /// No description provided for @listingContact.
  ///
  /// In fr, this message translates to:
  /// **'Contacter le vendeur'**
  String get listingContact;

  /// No description provided for @listingContactDraft.
  ///
  /// In fr, this message translates to:
  /// **'Bonjour, votre annonce « {title} » est-elle toujours disponible ?'**
  String listingContactDraft(String title);

  /// No description provided for @listingHiddenNotice.
  ///
  /// In fr, this message translates to:
  /// **'Masquée par la modération : visible seulement par vous.'**
  String get listingHiddenNotice;

  /// No description provided for @listingNotFoundTitle.
  ///
  /// In fr, this message translates to:
  /// **'Annonce introuvable'**
  String get listingNotFoundTitle;

  /// No description provided for @listingNotFoundBody.
  ///
  /// In fr, this message translates to:
  /// **'Elle a été supprimée, masquée, ou ne vous est pas accessible.'**
  String get listingNotFoundBody;

  /// No description provided for @listingDeleteTitle.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer cette annonce ?'**
  String get listingDeleteTitle;

  /// No description provided for @listingDeleteBody.
  ///
  /// In fr, this message translates to:
  /// **'L\'annonce et ses photos seront supprimées.'**
  String get listingDeleteBody;

  /// No description provided for @listingDeleted.
  ///
  /// In fr, this message translates to:
  /// **'Annonce supprimée.'**
  String get listingDeleted;

  /// No description provided for @reportTargetListing.
  ///
  /// In fr, this message translates to:
  /// **'annonce'**
  String get reportTargetListing;

  /// No description provided for @mapMyPosition.
  ///
  /// In fr, this message translates to:
  /// **'Ma position'**
  String get mapMyPosition;

  /// No description provided for @rideMapPointSet.
  ///
  /// In fr, this message translates to:
  /// **'Point pointé sur la carte ✓ (modifier)'**
  String get rideMapPointSet;

  /// No description provided for @rideMapClear.
  ///
  /// In fr, this message translates to:
  /// **'Retirer le point'**
  String get rideMapClear;

  /// No description provided for @rideDistance.
  ///
  /// In fr, this message translates to:
  /// **'≈ {distance} à vol d\'oiseau'**
  String rideDistance(String distance);

  /// No description provided for @rideSeeStart.
  ///
  /// In fr, this message translates to:
  /// **'Voir le départ'**
  String get rideSeeStart;

  /// No description provided for @rideSeeDestination.
  ///
  /// In fr, this message translates to:
  /// **'Voir l\'arrivée'**
  String get rideSeeDestination;

  /// No description provided for @rideCoverAdd.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter une photo de couverture (facultatif)'**
  String get rideCoverAdd;

  /// No description provided for @rideCoverNotSaved.
  ///
  /// In fr, this message translates to:
  /// **'Balade enregistrée, mais la photo n\'a pas pu être envoyée. Réessayez depuis « Modifier ».'**
  String get rideCoverNotSaved;

  /// No description provided for @convoyTrailInfo.
  ///
  /// In fr, this message translates to:
  /// **'Itinéraire du chef de convoi · dernier point à {time}'**
  String convoyTrailInfo(String time);

  /// No description provided for @convoyTrailJoin.
  ///
  /// In fr, this message translates to:
  /// **'Rejoindre'**
  String get convoyTrailJoin;

  /// No description provided for @notificationsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Notifications'**
  String get notificationsTitle;

  /// No description provided for @notificationsReadAll.
  ///
  /// In fr, this message translates to:
  /// **'Tout lire'**
  String get notificationsReadAll;

  /// No description provided for @notificationsEmptyTitle.
  ///
  /// In fr, this message translates to:
  /// **'Aucune notification'**
  String get notificationsEmptyTitle;

  /// No description provided for @notificationsEmptyBody.
  ///
  /// In fr, this message translates to:
  /// **'Les demandes, invitations, réactions et changements de balade apparaîtront ici.'**
  String get notificationsEmptyBody;

  /// No description provided for @notificationsDone.
  ///
  /// In fr, this message translates to:
  /// **'C\'est fait.'**
  String get notificationsDone;

  /// No description provided for @notifApprove.
  ///
  /// In fr, this message translates to:
  /// **'Approuver'**
  String get notifApprove;

  /// No description provided for @notifReject.
  ///
  /// In fr, this message translates to:
  /// **'Refuser'**
  String get notifReject;

  /// No description provided for @notifAccept.
  ///
  /// In fr, this message translates to:
  /// **'Accepter'**
  String get notifAccept;

  /// No description provided for @notifDecline.
  ///
  /// In fr, this message translates to:
  /// **'Décliner'**
  String get notifDecline;

  /// No description provided for @notifRideJoinRequest.
  ///
  /// In fr, this message translates to:
  /// **'{who} demande à rejoindre « {ride} »'**
  String notifRideJoinRequest(String who, String ride);

  /// No description provided for @notifRideJoined.
  ///
  /// In fr, this message translates to:
  /// **'{who} a rejoint « {ride} »'**
  String notifRideJoined(String who, String ride);

  /// No description provided for @notifRideRequestApproved.
  ///
  /// In fr, this message translates to:
  /// **'Votre demande pour « {ride} » est acceptée'**
  String notifRideRequestApproved(String ride);

  /// No description provided for @notifRideRequestRejected.
  ///
  /// In fr, this message translates to:
  /// **'Votre demande pour « {ride} » n\'a pas été retenue'**
  String notifRideRequestRejected(String ride);

  /// No description provided for @notifRideRemoved.
  ///
  /// In fr, this message translates to:
  /// **'Vous avez été retiré de « {ride} »'**
  String notifRideRemoved(String ride);

  /// No description provided for @notifRideInvitation.
  ///
  /// In fr, this message translates to:
  /// **'{who} vous invite à « {ride} »'**
  String notifRideInvitation(String who, String ride);

  /// No description provided for @notifRideLocked.
  ///
  /// In fr, this message translates to:
  /// **'Les inscriptions à « {ride} » sont fermées'**
  String notifRideLocked(String ride);

  /// No description provided for @notifRideStarted.
  ///
  /// In fr, this message translates to:
  /// **'« {ride} » a démarré : ouvrez le mode Convoi'**
  String notifRideStarted(String ride);

  /// No description provided for @notifRideFinished.
  ///
  /// In fr, this message translates to:
  /// **'« {ride} » est terminée'**
  String notifRideFinished(String ride);

  /// No description provided for @notifRideCancelled.
  ///
  /// In fr, this message translates to:
  /// **'« {ride} » est annulée'**
  String notifRideCancelled(String ride);

  /// No description provided for @notifClubJoinRequest.
  ///
  /// In fr, this message translates to:
  /// **'{who} demande à rejoindre {club}'**
  String notifClubJoinRequest(String who, String club);

  /// No description provided for @notifClubRequestApproved.
  ///
  /// In fr, this message translates to:
  /// **'Bienvenue dans {club} : votre demande est acceptée'**
  String notifClubRequestApproved(String club);

  /// No description provided for @notifClubRequestRejected.
  ///
  /// In fr, this message translates to:
  /// **'Votre demande pour {club} n\'a pas été retenue'**
  String notifClubRequestRejected(String club);

  /// No description provided for @notifClubInvitation.
  ///
  /// In fr, this message translates to:
  /// **'{who} vous invite à rejoindre {club}'**
  String notifClubInvitation(String who, String club);

  /// No description provided for @notifPostComment.
  ///
  /// In fr, this message translates to:
  /// **'{who} a commenté votre publication'**
  String notifPostComment(String who);

  /// No description provided for @notifPostReaction.
  ///
  /// In fr, this message translates to:
  /// **'{who} a réagi à votre publication'**
  String notifPostReaction(String who);

  /// No description provided for @settingsNotifications.
  ///
  /// In fr, this message translates to:
  /// **'Notifications'**
  String get settingsNotifications;

  /// No description provided for @settingsSounds.
  ///
  /// In fr, this message translates to:
  /// **'Sons des notifications et messages'**
  String get settingsSounds;

  /// No description provided for @settingsSoundsHint.
  ///
  /// In fr, this message translates to:
  /// **'Quand l\'application est ouverte. Les alertes SOS sonnent toujours.'**
  String get settingsSoundsHint;

  /// No description provided for @verificationTitle.
  ///
  /// In fr, this message translates to:
  /// **'Vérification du club'**
  String get verificationTitle;

  /// No description provided for @verificationAdvantagesTitle.
  ///
  /// In fr, this message translates to:
  /// **'Pourquoi faire vérifier votre club ?'**
  String get verificationAdvantagesTitle;

  /// No description provided for @verificationAdvantageBadge.
  ///
  /// In fr, this message translates to:
  /// **'Le badge « Vérifié » s\'affiche sur la fiche du club et dans la liste des clubs.'**
  String get verificationAdvantageBadge;

  /// No description provided for @verificationAdvantageTrust.
  ///
  /// In fr, this message translates to:
  /// **'Les motards savent que votre club a été contrôlé par l\'équipe Rider Group.'**
  String get verificationAdvantageTrust;

  /// No description provided for @verificationAdvantageName.
  ///
  /// In fr, this message translates to:
  /// **'Votre nom est protégé : en cas de litige sur le nom d\'un club, l\'équipe tranche en faveur du club vérifié.'**
  String get verificationAdvantageName;

  /// No description provided for @verificationAdvantageRenewal.
  ///
  /// In fr, this message translates to:
  /// **'Le badge est valable pour une durée définie et se renouvelle sur demande.'**
  String get verificationAdvantageRenewal;

  /// No description provided for @verificationProcess.
  ///
  /// In fr, this message translates to:
  /// **'L\'équipe Rider Group examine votre demande et peut vous contacter au numéro indiqué. Vous êtes prévenu dans l\'application dès qu\'une décision est prise.'**
  String get verificationProcess;

  /// No description provided for @verificationOfficialName.
  ///
  /// In fr, this message translates to:
  /// **'Nom officiel du club'**
  String get verificationOfficialName;

  /// No description provided for @verificationContactName.
  ///
  /// In fr, this message translates to:
  /// **'Nom du responsable'**
  String get verificationContactName;

  /// No description provided for @verificationPhone.
  ///
  /// In fr, this message translates to:
  /// **'Numéro WhatsApp du responsable'**
  String get verificationPhone;

  /// No description provided for @verificationPhoneHelp.
  ///
  /// In fr, this message translates to:
  /// **'Format international, ex. +243 81 234 5678'**
  String get verificationPhoneHelp;

  /// No description provided for @verificationPhoneInvalid.
  ///
  /// In fr, this message translates to:
  /// **'Numéro invalide (8 à 15 chiffres, + autorisé au début)'**
  String get verificationPhoneInvalid;

  /// No description provided for @verificationDocuments.
  ///
  /// In fr, this message translates to:
  /// **'Documents justificatifs ({count}/5)'**
  String verificationDocuments(int count);

  /// No description provided for @verificationDocumentsHelp.
  ///
  /// In fr, this message translates to:
  /// **'Facultatif : statuts, récépissé, pièce d\'identité du responsable. Visibles uniquement par votre club et l\'équipe Rider Group.'**
  String get verificationDocumentsHelp;

  /// No description provided for @verificationAddDocument.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter un document'**
  String get verificationAddDocument;

  /// No description provided for @verificationDocumentN.
  ///
  /// In fr, this message translates to:
  /// **'Document {n}'**
  String verificationDocumentN(int n);

  /// No description provided for @verificationSubmit.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer la demande'**
  String get verificationSubmit;

  /// No description provided for @verificationRenew.
  ///
  /// In fr, this message translates to:
  /// **'Renouveler la vérification'**
  String get verificationRenew;

  /// No description provided for @verificationExpiresOn.
  ///
  /// In fr, this message translates to:
  /// **'Votre vérification expire le {date}.'**
  String verificationExpiresOn(String date);

  /// No description provided for @verificationValidUntil.
  ///
  /// In fr, this message translates to:
  /// **'Vérifié jusqu\'au {date}'**
  String verificationValidUntil(String date);

  /// No description provided for @verificationRevoke.
  ///
  /// In fr, this message translates to:
  /// **'Retirer la vérification'**
  String get verificationRevoke;

  /// No description provided for @verificationAdminTitle.
  ///
  /// In fr, this message translates to:
  /// **'Vérifications (équipe)'**
  String get verificationAdminTitle;

  /// No description provided for @verificationAdminEmptyTitle.
  ///
  /// In fr, this message translates to:
  /// **'Aucune demande en attente'**
  String get verificationAdminEmptyTitle;

  /// No description provided for @verificationAdminEmptyBody.
  ///
  /// In fr, this message translates to:
  /// **'Les nouvelles demandes de vérification apparaîtront ici.'**
  String get verificationAdminEmptyBody;

  /// No description provided for @verificationOfficialNameValue.
  ///
  /// In fr, this message translates to:
  /// **'Nom officiel : {name}'**
  String verificationOfficialNameValue(String name);

  /// No description provided for @verificationContactValue.
  ///
  /// In fr, this message translates to:
  /// **'Responsable : {name}'**
  String verificationContactValue(String name);

  /// No description provided for @verificationRequester.
  ///
  /// In fr, this message translates to:
  /// **'Demande envoyée par {name}'**
  String verificationRequester(String name);

  /// No description provided for @verificationContactWhatsApp.
  ///
  /// In fr, this message translates to:
  /// **'WhatsApp {phone}'**
  String verificationContactWhatsApp(String phone);

  /// No description provided for @verificationApprove.
  ///
  /// In fr, this message translates to:
  /// **'Valider'**
  String get verificationApprove;

  /// No description provided for @verificationReject.
  ///
  /// In fr, this message translates to:
  /// **'Refuser'**
  String get verificationReject;

  /// No description provided for @verificationNote.
  ///
  /// In fr, this message translates to:
  /// **'Note (facultative)'**
  String get verificationNote;

  /// No description provided for @verificationDuration.
  ///
  /// In fr, this message translates to:
  /// **'Durée de la vérification'**
  String get verificationDuration;

  /// No description provided for @verificationMonths.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{1 mois} other{{count} mois}}'**
  String verificationMonths(int count);

  /// No description provided for @notifVerificationApproved.
  ///
  /// In fr, this message translates to:
  /// **'Votre club {club} est maintenant vérifié'**
  String notifVerificationApproved(String club);

  /// No description provided for @notifVerificationRejected.
  ///
  /// In fr, this message translates to:
  /// **'La demande de vérification de {club} n\'a pas été retenue'**
  String notifVerificationRejected(String club);

  /// No description provided for @notifVerificationExpiring.
  ///
  /// In fr, this message translates to:
  /// **'La vérification de {club} expire bientôt. Contactez l\'équipe Rider Group pour la renouveler.'**
  String notifVerificationExpiring(String club);

  /// No description provided for @notifVerificationExpired.
  ///
  /// In fr, this message translates to:
  /// **'La vérification de {club} a expiré'**
  String notifVerificationExpired(String club);

  /// No description provided for @verificationOneYear.
  ///
  /// In fr, this message translates to:
  /// **'1 an'**
  String get verificationOneYear;

  /// No description provided for @sosMute.
  ///
  /// In fr, this message translates to:
  /// **'Couper le son'**
  String get sosMute;

  /// No description provided for @mapStepStart.
  ///
  /// In fr, this message translates to:
  /// **'1/2 · Lieu de départ'**
  String get mapStepStart;

  /// No description provided for @mapStepDestination.
  ///
  /// In fr, this message translates to:
  /// **'2/2 · Lieu d\'arrivée'**
  String get mapStepDestination;

  /// No description provided for @mapConfirmStart.
  ///
  /// In fr, this message translates to:
  /// **'Valider le départ'**
  String get mapConfirmStart;

  /// No description provided for @mapConfirmDestination.
  ///
  /// In fr, this message translates to:
  /// **'Valider l\'arrivée'**
  String get mapConfirmDestination;

  /// No description provided for @mapNoDestination.
  ///
  /// In fr, this message translates to:
  /// **'Sans lieu d\'arrivée'**
  String get mapNoDestination;

  /// No description provided for @rideMapPickRoute.
  ///
  /// In fr, this message translates to:
  /// **'Pointer départ et arrivée sur la carte (facultatif)'**
  String get rideMapPickRoute;

  /// No description provided for @groupKindClub.
  ///
  /// In fr, this message translates to:
  /// **'Club'**
  String get groupKindClub;

  /// No description provided for @groupKindRegroupement.
  ///
  /// In fr, this message translates to:
  /// **'Regroupement'**
  String get groupKindRegroupement;

  /// No description provided for @groupKindClubHelp.
  ///
  /// In fr, this message translates to:
  /// **'Un club : une équipe de motards avec son nom, ses règles et ses responsables.'**
  String get groupKindClubHelp;

  /// No description provided for @groupKindRegroupementHelp.
  ///
  /// In fr, this message translates to:
  /// **'Un regroupement : des motards de clubs différents ou sans club qui roulent ensemble.'**
  String get groupKindRegroupementHelp;

  /// No description provided for @regroupementCreate.
  ///
  /// In fr, this message translates to:
  /// **'Créer le regroupement'**
  String get regroupementCreate;

  /// No description provided for @riderVerificationCta.
  ///
  /// In fr, this message translates to:
  /// **'Faire vérifier mon profil'**
  String get riderVerificationCta;

  /// No description provided for @riderVerificationRenew.
  ///
  /// In fr, this message translates to:
  /// **'Renouveler la vérification'**
  String get riderVerificationRenew;

  /// No description provided for @riderVerificationSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Badge bleu après examen par l\'équipe Rider Group'**
  String get riderVerificationSubtitle;

  /// No description provided for @riderVerificationPending.
  ///
  /// In fr, this message translates to:
  /// **'Demande en cours d\'examen'**
  String get riderVerificationPending;

  /// No description provided for @riderVerificationRejected.
  ///
  /// In fr, this message translates to:
  /// **'Demande refusée : vous pouvez en faire une nouvelle'**
  String get riderVerificationRejected;

  /// No description provided for @riderVerificationRealName.
  ///
  /// In fr, this message translates to:
  /// **'Nom réel'**
  String get riderVerificationRealName;

  /// No description provided for @riderVerificationDocumentsHelp.
  ///
  /// In fr, this message translates to:
  /// **'Facultatif : une pièce d\'identité (3 photos au plus), visible seulement par l\'équipe.'**
  String get riderVerificationDocumentsHelp;

  /// No description provided for @riderVerificationAdvantageBadge.
  ///
  /// In fr, this message translates to:
  /// **'Un badge bleu à côté de votre nom'**
  String get riderVerificationAdvantageBadge;

  /// No description provided for @riderVerificationAdvantageTrust.
  ///
  /// In fr, this message translates to:
  /// **'Les autres motards savent que votre profil est authentique'**
  String get riderVerificationAdvantageTrust;

  /// No description provided for @verificationTabClubs.
  ///
  /// In fr, this message translates to:
  /// **'Clubs et regroupements'**
  String get verificationTabClubs;

  /// No description provided for @verificationTabRiders.
  ///
  /// In fr, this message translates to:
  /// **'Motards'**
  String get verificationTabRiders;

  /// No description provided for @verificationRealNameValue.
  ///
  /// In fr, this message translates to:
  /// **'Nom réel : {name}'**
  String verificationRealNameValue(String name);

  /// No description provided for @notifRiderVerificationApproved.
  ///
  /// In fr, this message translates to:
  /// **'Votre profil est vérifié'**
  String get notifRiderVerificationApproved;

  /// No description provided for @notifRiderVerificationRejected.
  ///
  /// In fr, this message translates to:
  /// **'Votre demande de vérification n\'a pas été acceptée'**
  String get notifRiderVerificationRejected;

  /// No description provided for @notifRiderVerificationExpiring.
  ///
  /// In fr, this message translates to:
  /// **'La vérification de votre profil arrive bientôt à échéance'**
  String get notifRiderVerificationExpiring;

  /// No description provided for @notifRiderVerificationExpired.
  ///
  /// In fr, this message translates to:
  /// **'La vérification de votre profil a pris fin'**
  String get notifRiderVerificationExpired;

  /// No description provided for @actionSearch.
  ///
  /// In fr, this message translates to:
  /// **'Rechercher'**
  String get actionSearch;

  /// No description provided for @errorVerificationRequired.
  ///
  /// In fr, this message translates to:
  /// **'Réservé aux comptes vérifiés.'**
  String get errorVerificationRequired;

  /// No description provided for @errorAlreadyInvited.
  ///
  /// In fr, this message translates to:
  /// **'Ce club est déjà invité.'**
  String get errorAlreadyInvited;

  /// No description provided for @errorInvalidState.
  ///
  /// In fr, this message translates to:
  /// **'Cette action n\'est plus possible.'**
  String get errorInvalidState;

  /// No description provided for @eventsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Événements moto'**
  String get eventsTitle;

  /// No description provided for @eventsEmptyTitle.
  ///
  /// In fr, this message translates to:
  /// **'Aucun événement à venir'**
  String get eventsEmptyTitle;

  /// No description provided for @eventsEmptyBody.
  ///
  /// In fr, this message translates to:
  /// **'Les clubs et regroupements vérifiés publient ici leurs rassemblements et sorties officielles.'**
  String get eventsEmptyBody;

  /// No description provided for @eventByOrganizer.
  ///
  /// In fr, this message translates to:
  /// **'Par {name}'**
  String eventByOrganizer(String name);

  /// No description provided for @eventGoingCount.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =0{Personne n\'a encore confirmé} =1{1 motard y va} other{{count} motards y vont}}'**
  String eventGoingCount(int count);

  /// No description provided for @eventNewTitle.
  ///
  /// In fr, this message translates to:
  /// **'Nouvel événement'**
  String get eventNewTitle;

  /// No description provided for @eventEditTitle.
  ///
  /// In fr, this message translates to:
  /// **'Modifier l\'événement'**
  String get eventEditTitle;

  /// No description provided for @eventTitle.
  ///
  /// In fr, this message translates to:
  /// **'Événement'**
  String get eventTitle;

  /// No description provided for @eventCreate.
  ///
  /// In fr, this message translates to:
  /// **'Créer un événement'**
  String get eventCreate;

  /// No description provided for @eventFieldTitle.
  ///
  /// In fr, this message translates to:
  /// **'Titre'**
  String get eventFieldTitle;

  /// No description provided for @eventFieldPlace.
  ///
  /// In fr, this message translates to:
  /// **'Lieu'**
  String get eventFieldPlace;

  /// No description provided for @eventFieldCity.
  ///
  /// In fr, this message translates to:
  /// **'Ville'**
  String get eventFieldCity;

  /// No description provided for @eventFieldStart.
  ///
  /// In fr, this message translates to:
  /// **'Début'**
  String get eventFieldStart;

  /// No description provided for @eventFieldEnd.
  ///
  /// In fr, this message translates to:
  /// **'Fin (facultatif)'**
  String get eventFieldEnd;

  /// No description provided for @eventNoEnd.
  ///
  /// In fr, this message translates to:
  /// **'Non précisée'**
  String get eventNoEnd;

  /// No description provided for @eventFieldDescription.
  ///
  /// In fr, this message translates to:
  /// **'Description'**
  String get eventFieldDescription;

  /// No description provided for @eventEndBeforeStart.
  ///
  /// In fr, this message translates to:
  /// **'La fin doit être après le début.'**
  String get eventEndBeforeStart;

  /// No description provided for @eventUntil.
  ///
  /// In fr, this message translates to:
  /// **'Jusqu\'au {date}'**
  String eventUntil(String date);

  /// No description provided for @eventOrganizer.
  ///
  /// In fr, this message translates to:
  /// **'Organisateur'**
  String get eventOrganizer;

  /// No description provided for @eventCoOrganizer.
  ///
  /// In fr, this message translates to:
  /// **'Co-organisateur'**
  String get eventCoOrganizer;

  /// No description provided for @eventGoing.
  ///
  /// In fr, this message translates to:
  /// **'J\'y vais'**
  String get eventGoing;

  /// No description provided for @eventIAmGoing.
  ///
  /// In fr, this message translates to:
  /// **'J\'y vais ✓ (toucher pour annuler)'**
  String get eventIAmGoing;

  /// No description provided for @eventCancelled.
  ///
  /// In fr, this message translates to:
  /// **'Cet événement est annulé.'**
  String get eventCancelled;

  /// No description provided for @eventCancel.
  ///
  /// In fr, this message translates to:
  /// **'Annuler l\'événement'**
  String get eventCancel;

  /// No description provided for @eventCancelTitle.
  ///
  /// In fr, this message translates to:
  /// **'Annuler l\'événement ?'**
  String get eventCancelTitle;

  /// No description provided for @eventCancelBody.
  ///
  /// In fr, this message translates to:
  /// **'Les motards inscrits seront prévenus. Cette action est définitive.'**
  String get eventCancelBody;

  /// No description provided for @eventCover.
  ///
  /// In fr, this message translates to:
  /// **'Photo de couverture'**
  String get eventCover;

  /// No description provided for @eventInviteCoOrganizer.
  ///
  /// In fr, this message translates to:
  /// **'Inviter un co-organisateur'**
  String get eventInviteCoOrganizer;

  /// No description provided for @eventInviteSearch.
  ///
  /// In fr, this message translates to:
  /// **'Nom du club ou du regroupement vérifié'**
  String get eventInviteSearch;

  /// No description provided for @eventInviteNoVerified.
  ///
  /// In fr, this message translates to:
  /// **'Aucun club ou regroupement vérifié trouvé.'**
  String get eventInviteNoVerified;

  /// No description provided for @eventInviteSent.
  ///
  /// In fr, this message translates to:
  /// **'Invitation envoyée'**
  String get eventInviteSent;

  /// No description provided for @eventInvitations.
  ///
  /// In fr, this message translates to:
  /// **'Invitations de co-organisation'**
  String get eventInvitations;

  /// No description provided for @eventInvitationPending.
  ///
  /// In fr, this message translates to:
  /// **'En attente de réponse'**
  String get eventInvitationPending;

  /// No description provided for @eventInvitationDeclined.
  ///
  /// In fr, this message translates to:
  /// **'Refusée'**
  String get eventInvitationDeclined;

  /// No description provided for @eventNotFound.
  ///
  /// In fr, this message translates to:
  /// **'Événement introuvable'**
  String get eventNotFound;

  /// No description provided for @notifEventCoOrganizerInvitation.
  ///
  /// In fr, this message translates to:
  /// **'{who} invite {club} à co-organiser « {title} »'**
  String notifEventCoOrganizerInvitation(String who, String club, String title);

  /// No description provided for @notifEventCoOrganizerAccepted.
  ///
  /// In fr, this message translates to:
  /// **'{club} co-organise « {title} »'**
  String notifEventCoOrganizerAccepted(String club, String title);

  /// No description provided for @notifEventCoOrganizerDeclined.
  ///
  /// In fr, this message translates to:
  /// **'{club} a décliné la co-organisation de « {title} »'**
  String notifEventCoOrganizerDeclined(String club, String title);

  /// No description provided for @notifEventCancelled.
  ///
  /// In fr, this message translates to:
  /// **'L\'événement « {title} » est annulé'**
  String notifEventCancelled(String title);

  /// No description provided for @listingBump.
  ///
  /// In fr, this message translates to:
  /// **'Réactualiser l\'annonce'**
  String get listingBump;

  /// No description provided for @listingBumpHelp.
  ///
  /// In fr, this message translates to:
  /// **'Remonte votre annonce en tête du marketplace (une fois par 24 h).'**
  String get listingBumpHelp;

  /// No description provided for @listingBumpWait.
  ///
  /// In fr, this message translates to:
  /// **'Déjà réactualisée : de nouveau possible 24 h après.'**
  String get listingBumpWait;

  /// No description provided for @listingBumped.
  ///
  /// In fr, this message translates to:
  /// **'Annonce remontée en tête'**
  String get listingBumped;

  /// No description provided for @errorShopNameTaken.
  ///
  /// In fr, this message translates to:
  /// **'Ce nom de boutique est déjà utilisé.'**
  String get errorShopNameTaken;

  /// No description provided for @shopsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Boutiques'**
  String get shopsTitle;

  /// No description provided for @shopsSearch.
  ///
  /// In fr, this message translates to:
  /// **'Rechercher une boutique (nom, ville)'**
  String get shopsSearch;

  /// No description provided for @shopsEmptyTitle.
  ///
  /// In fr, this message translates to:
  /// **'Aucune boutique'**
  String get shopsEmptyTitle;

  /// No description provided for @shopsEmptyBody.
  ///
  /// In fr, this message translates to:
  /// **'Les motards vérifiés peuvent ouvrir une boutique pour regrouper leurs annonces.'**
  String get shopsEmptyBody;

  /// No description provided for @shopListingCount.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =0{Aucune annonce} =1{1 annonce} other{{count} annonces}}'**
  String shopListingCount(int count);

  /// No description provided for @shopTitle.
  ///
  /// In fr, this message translates to:
  /// **'Boutique'**
  String get shopTitle;

  /// No description provided for @shopNotFound.
  ///
  /// In fr, this message translates to:
  /// **'Boutique introuvable'**
  String get shopNotFound;

  /// No description provided for @shopOwner.
  ///
  /// In fr, this message translates to:
  /// **'Tenue par {name}'**
  String shopOwner(String name);

  /// No description provided for @shopInactive.
  ///
  /// In fr, this message translates to:
  /// **'Votre boutique n\'est pas visible des autres motards : votre vérification a pris fin ou l\'équipe l\'a suspendue.'**
  String get shopInactive;

  /// No description provided for @shopEdit.
  ///
  /// In fr, this message translates to:
  /// **'Modifier ma boutique'**
  String get shopEdit;

  /// No description provided for @shopWhatsApp.
  ///
  /// In fr, this message translates to:
  /// **'WhatsApp'**
  String get shopWhatsApp;

  /// No description provided for @shopMessage.
  ///
  /// In fr, this message translates to:
  /// **'Écrire'**
  String get shopMessage;

  /// No description provided for @shopMine.
  ///
  /// In fr, this message translates to:
  /// **'Ma boutique'**
  String get shopMine;

  /// No description provided for @shopMineSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Regroupez vos annonces sous votre enseigne'**
  String get shopMineSubtitle;

  /// No description provided for @shopVerifiedOnlyTitle.
  ///
  /// In fr, this message translates to:
  /// **'Réservé aux motards vérifiés'**
  String get shopVerifiedOnlyTitle;

  /// No description provided for @shopVerifiedOnlyBody.
  ///
  /// In fr, this message translates to:
  /// **'Faites d\'abord vérifier votre profil : après examen par l\'équipe Rider Group, vous pourrez ouvrir votre boutique.'**
  String get shopVerifiedOnlyBody;

  /// No description provided for @shopIntro.
  ///
  /// In fr, this message translates to:
  /// **'Votre boutique présente toutes vos annonces du marketplace sous votre enseigne. Les acheteurs vous contactent directement : rien ne se paie dans l\'application.'**
  String get shopIntro;

  /// No description provided for @shopLogo.
  ///
  /// In fr, this message translates to:
  /// **'Logo (toucher pour changer)'**
  String get shopLogo;

  /// No description provided for @shopFieldName.
  ///
  /// In fr, this message translates to:
  /// **'Nom de la boutique'**
  String get shopFieldName;

  /// No description provided for @shopFieldArea.
  ///
  /// In fr, this message translates to:
  /// **'Quartier (facultatif)'**
  String get shopFieldArea;

  /// No description provided for @shopFieldPhone.
  ///
  /// In fr, this message translates to:
  /// **'Numéro WhatsApp (facultatif)'**
  String get shopFieldPhone;

  /// No description provided for @shopFieldPhoneHelp.
  ///
  /// In fr, this message translates to:
  /// **'Affiché aux acheteurs pour vous contacter'**
  String get shopFieldPhoneHelp;

  /// No description provided for @shopOpen.
  ///
  /// In fr, this message translates to:
  /// **'Ouvrir ma boutique'**
  String get shopOpen;

  /// No description provided for @shopSaved.
  ///
  /// In fr, this message translates to:
  /// **'Boutique enregistrée'**
  String get shopSaved;

  /// No description provided for @shopDelete.
  ///
  /// In fr, this message translates to:
  /// **'Fermer ma boutique'**
  String get shopDelete;

  /// No description provided for @shopDeleteTitle.
  ///
  /// In fr, this message translates to:
  /// **'Fermer la boutique ?'**
  String get shopDeleteTitle;

  /// No description provided for @shopDeleteBody.
  ///
  /// In fr, this message translates to:
  /// **'Vos annonces restent sur le marketplace.'**
  String get shopDeleteBody;

  /// No description provided for @shopSee.
  ///
  /// In fr, this message translates to:
  /// **'Voir sa boutique'**
  String get shopSee;

  /// No description provided for @chatWallpaper.
  ///
  /// In fr, this message translates to:
  /// **'Fond d\'écran'**
  String get chatWallpaper;

  /// No description provided for @chatWallpaperHelp.
  ///
  /// In fr, this message translates to:
  /// **'Seulement pour vous, sur ce téléphone.'**
  String get chatWallpaperHelp;

  /// No description provided for @chatWallpaperPhoto.
  ///
  /// In fr, this message translates to:
  /// **'Choisir une photo'**
  String get chatWallpaperPhoto;

  /// No description provided for @privacyAvatarTitle.
  ///
  /// In fr, this message translates to:
  /// **'Qui voit ma photo de profil'**
  String get privacyAvatarTitle;

  /// No description provided for @privacyAvatarEveryone.
  ///
  /// In fr, this message translates to:
  /// **'Tous'**
  String get privacyAvatarEveryone;

  /// No description provided for @privacyAvatarClubs.
  ///
  /// In fr, this message translates to:
  /// **'Mes clubs'**
  String get privacyAvatarClubs;

  /// No description provided for @privacyAvatarNobody.
  ///
  /// In fr, this message translates to:
  /// **'Personne'**
  String get privacyAvatarNobody;

  /// No description provided for @privacyAvatarHelp.
  ///
  /// In fr, this message translates to:
  /// **'Les autres voient votre initiale à la place. L\'équipe Rider Group peut la voir pour la modération.'**
  String get privacyAvatarHelp;

  /// No description provided for @feedbackSection.
  ///
  /// In fr, this message translates to:
  /// **'Aide'**
  String get feedbackSection;

  /// No description provided for @feedbackTitle.
  ///
  /// In fr, this message translates to:
  /// **'Signaler un problème ou une suggestion'**
  String get feedbackTitle;

  /// No description provided for @feedbackSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Votre message va directement à l\'équipe Rider Group'**
  String get feedbackSubtitle;

  /// No description provided for @feedbackIntro.
  ///
  /// In fr, this message translates to:
  /// **'Un bug, un écran qui plante, une idée pour améliorer Rider Group ? Écrivez-nous : l\'équipe lit chaque message.'**
  String get feedbackIntro;

  /// No description provided for @feedbackProblem.
  ///
  /// In fr, this message translates to:
  /// **'Problème'**
  String get feedbackProblem;

  /// No description provided for @feedbackSuggestion.
  ///
  /// In fr, this message translates to:
  /// **'Suggestion'**
  String get feedbackSuggestion;

  /// No description provided for @feedbackProblemHint.
  ///
  /// In fr, this message translates to:
  /// **'Que s\'est-il passé ? Sur quel écran ?'**
  String get feedbackProblemHint;

  /// No description provided for @feedbackSuggestionHint.
  ///
  /// In fr, this message translates to:
  /// **'Votre idée'**
  String get feedbackSuggestionHint;

  /// No description provided for @feedbackVersionNote.
  ///
  /// In fr, this message translates to:
  /// **'La version de l\'application ({version}) est jointe pour nous aider.'**
  String feedbackVersionNote(String version);

  /// No description provided for @feedbackSend.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer'**
  String get feedbackSend;

  /// No description provided for @feedbackSent.
  ///
  /// In fr, this message translates to:
  /// **'Merci ! Message envoyé à l\'équipe.'**
  String get feedbackSent;

  /// No description provided for @feedbackTab.
  ///
  /// In fr, this message translates to:
  /// **'Retours'**
  String get feedbackTab;

  /// No description provided for @feedbackEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucun message en attente'**
  String get feedbackEmpty;

  /// No description provided for @feedbackHandled.
  ///
  /// In fr, this message translates to:
  /// **'Traité'**
  String get feedbackHandled;

  /// No description provided for @homeHello.
  ///
  /// In fr, this message translates to:
  /// **'Salut, {name} 👋'**
  String homeHello(String name);

  /// No description provided for @homeTagline.
  ///
  /// In fr, this message translates to:
  /// **'Prêt pour la prochaine sortie ?'**
  String get homeTagline;

  /// No description provided for @homeHeroCta.
  ///
  /// In fr, this message translates to:
  /// **'Trouver une balade'**
  String get homeHeroCta;

  /// No description provided for @riderVerificationTitle.
  ///
  /// In fr, this message translates to:
  /// **'Vérification de mon profil'**
  String get riderVerificationTitle;

  /// No description provided for @regroupementVerificationTitle.
  ///
  /// In fr, this message translates to:
  /// **'Vérification du regroupement'**
  String get regroupementVerificationTitle;

  /// No description provided for @riderVerificationAdvantagesTitle.
  ///
  /// In fr, this message translates to:
  /// **'Pourquoi faire vérifier votre profil ?'**
  String get riderVerificationAdvantagesTitle;

  /// No description provided for @regroupementVerificationAdvantagesTitle.
  ///
  /// In fr, this message translates to:
  /// **'Pourquoi faire vérifier votre regroupement ?'**
  String get regroupementVerificationAdvantagesTitle;

  /// No description provided for @riderVerificationAdvantageGroups.
  ///
  /// In fr, this message translates to:
  /// **'Vous pouvez créer un club ou un regroupement'**
  String get riderVerificationAdvantageGroups;

  /// No description provided for @riderVerificationAdvantageShop.
  ///
  /// In fr, this message translates to:
  /// **'Vous pouvez ouvrir une boutique et réactualiser vos annonces'**
  String get riderVerificationAdvantageShop;

  /// No description provided for @riderVerificationProcess.
  ///
  /// In fr, this message translates to:
  /// **'Cette vérification concerne VOTRE personne, pas un club. L\'équipe Rider Group confirme votre identité et peut vous contacter sur WhatsApp. Vous êtes prévenu dans l\'application dès qu\'une décision est prise.'**
  String get riderVerificationProcess;

  /// No description provided for @riderVerificationSent.
  ///
  /// In fr, this message translates to:
  /// **'Demande de vérification de votre profil envoyée'**
  String get riderVerificationSent;

  /// No description provided for @riderVerificationForGroup.
  ///
  /// In fr, this message translates to:
  /// **'Pour créer un club ou un regroupement, faites d\'abord vérifier votre profil. Cela confirme votre identité et empêche quiconque d\'usurper le nom d\'un club ou d\'un regroupement existant.'**
  String get riderVerificationForGroup;

  /// No description provided for @groupCreateVerifiedOnlyTitle.
  ///
  /// In fr, this message translates to:
  /// **'Profil vérifié requis'**
  String get groupCreateVerifiedOnlyTitle;

  /// No description provided for @groupCreateVerifiedOnlyBody.
  ///
  /// In fr, this message translates to:
  /// **'Seuls les motards vérifiés peuvent créer un club ou un regroupement : cela confirme l\'identité du fondateur et protège les groupes existants contre l\'usurpation.'**
  String get groupCreateVerifiedOnlyBody;

  /// No description provided for @errorDeletionReviewRequired.
  ///
  /// In fr, this message translates to:
  /// **'Un club vérifié ne se supprime qu\'après examen par l\'équipe.'**
  String get errorDeletionReviewRequired;

  /// No description provided for @errorDeletionPending.
  ///
  /// In fr, this message translates to:
  /// **'Une demande de suppression est déjà en cours.'**
  String get errorDeletionPending;

  /// No description provided for @clubDeletionRequestTitle.
  ///
  /// In fr, this message translates to:
  /// **'Demander la suppression'**
  String get clubDeletionRequestTitle;

  /// No description provided for @clubDeletionReason.
  ///
  /// In fr, this message translates to:
  /// **'Pourquoi voulez-vous supprimer ce groupe ?'**
  String get clubDeletionReason;

  /// No description provided for @clubDeletionSend.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer la demande'**
  String get clubDeletionSend;

  /// No description provided for @clubDeletionSent.
  ///
  /// In fr, this message translates to:
  /// **'Demande envoyée : l\'équipe Rider Group va l\'examiner.'**
  String get clubDeletionSent;

  /// No description provided for @clubDeletionPendingTitle.
  ///
  /// In fr, this message translates to:
  /// **'Suppression demandée'**
  String get clubDeletionPendingTitle;

  /// No description provided for @clubDeletionPendingBody.
  ///
  /// In fr, this message translates to:
  /// **'L\'équipe Rider Group examine la demande. Sans décision, le groupe sera supprimé automatiquement le {date}.'**
  String clubDeletionPendingBody(String date);

  /// No description provided for @clubDeletionCancel.
  ///
  /// In fr, this message translates to:
  /// **'Annuler la demande'**
  String get clubDeletionCancel;

  /// No description provided for @clubDeletionCancelled.
  ///
  /// In fr, this message translates to:
  /// **'Demande de suppression annulée'**
  String get clubDeletionCancelled;

  /// No description provided for @deletionTab.
  ///
  /// In fr, this message translates to:
  /// **'Suppressions'**
  String get deletionTab;

  /// No description provided for @deletionEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucune demande de suppression'**
  String get deletionEmpty;

  /// No description provided for @deletionReasonLabel.
  ///
  /// In fr, this message translates to:
  /// **'Raison donnée :'**
  String get deletionReasonLabel;

  /// No description provided for @deletionAutoOn.
  ///
  /// In fr, this message translates to:
  /// **'Suppression automatique le {date} sans décision'**
  String deletionAutoOn(String date);

  /// No description provided for @deletionApprove.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer'**
  String get deletionApprove;

  /// No description provided for @deletionReject.
  ///
  /// In fr, this message translates to:
  /// **'Refuser'**
  String get deletionReject;

  /// No description provided for @notifClubDeletionRequested.
  ///
  /// In fr, this message translates to:
  /// **'{who} demande la suppression de {club} : « {reason} »'**
  String notifClubDeletionRequested(String who, String club, String reason);

  /// No description provided for @notifClubDeletionApproved.
  ///
  /// In fr, this message translates to:
  /// **'Le groupe {club} a été supprimé après examen'**
  String notifClubDeletionApproved(String club);

  /// No description provided for @notifClubDeletionRejected.
  ///
  /// In fr, this message translates to:
  /// **'La suppression de {club} a été refusée par l\'équipe'**
  String notifClubDeletionRejected(String club);

  /// No description provided for @notifClubDeletionAuto.
  ///
  /// In fr, this message translates to:
  /// **'Le groupe {club} a été supprimé (15 jours sans décision)'**
  String notifClubDeletionAuto(String club);

  /// No description provided for @mapStepPlace.
  ///
  /// In fr, this message translates to:
  /// **'Lieu de l\'événement'**
  String get mapStepPlace;

  /// No description provided for @mapConfirmPlace.
  ///
  /// In fr, this message translates to:
  /// **'Valider ce lieu'**
  String get mapConfirmPlace;

  /// No description provided for @eventPointOnMap.
  ///
  /// In fr, this message translates to:
  /// **'Pointer le lieu sur la carte'**
  String get eventPointOnMap;

  /// No description provided for @eventPointPicked.
  ///
  /// In fr, this message translates to:
  /// **'Lieu pointé sur la carte ✓'**
  String get eventPointPicked;

  /// No description provided for @eventPointHelp.
  ///
  /// In fr, this message translates to:
  /// **'Facultatif : les motards pourront ouvrir l\'itinéraire'**
  String get eventPointHelp;

  /// No description provided for @eventSeeOnMap.
  ///
  /// In fr, this message translates to:
  /// **'Carte'**
  String get eventSeeOnMap;

  /// No description provided for @shopSuspend.
  ///
  /// In fr, this message translates to:
  /// **'Suspendre la boutique'**
  String get shopSuspend;

  /// No description provided for @shopRestore.
  ///
  /// In fr, this message translates to:
  /// **'Rétablir la boutique'**
  String get shopRestore;

  /// No description provided for @shopSuspendReason.
  ///
  /// In fr, this message translates to:
  /// **'Raison (envoyée au propriétaire)'**
  String get shopSuspendReason;

  /// No description provided for @shopSuspendedDone.
  ///
  /// In fr, this message translates to:
  /// **'Boutique suspendue'**
  String get shopSuspendedDone;

  /// No description provided for @shopRestored.
  ///
  /// In fr, this message translates to:
  /// **'Boutique rétablie'**
  String get shopRestored;

  /// No description provided for @shopSuspendedNotice.
  ///
  /// In fr, this message translates to:
  /// **'Cette boutique est suspendue par l\'équipe Rider Group : seuls son propriétaire et l\'équipe la voient.'**
  String get shopSuspendedNotice;

  /// No description provided for @notifShopSuspended.
  ///
  /// In fr, this message translates to:
  /// **'Votre boutique {name} a été suspendue par l\'équipe. {note}'**
  String notifShopSuspended(String name, String note);

  /// No description provided for @notifShopRestored.
  ///
  /// In fr, this message translates to:
  /// **'Votre boutique {name} est de nouveau visible'**
  String notifShopRestored(String name);

  /// No description provided for @garageKindOil.
  ///
  /// In fr, this message translates to:
  /// **'Vidange'**
  String get garageKindOil;

  /// No description provided for @garageKindTires.
  ///
  /// In fr, this message translates to:
  /// **'Pneus'**
  String get garageKindTires;

  /// No description provided for @garageKindBrakes.
  ///
  /// In fr, this message translates to:
  /// **'Freins'**
  String get garageKindBrakes;

  /// No description provided for @garageKindChain.
  ///
  /// In fr, this message translates to:
  /// **'Chaîne'**
  String get garageKindChain;

  /// No description provided for @garageKindService.
  ///
  /// In fr, this message translates to:
  /// **'Révision'**
  String get garageKindService;

  /// No description provided for @garageKindBattery.
  ///
  /// In fr, this message translates to:
  /// **'Batterie'**
  String get garageKindBattery;

  /// No description provided for @garageKindInsurance.
  ///
  /// In fr, this message translates to:
  /// **'Assurance'**
  String get garageKindInsurance;

  /// No description provided for @garageKindInspection.
  ///
  /// In fr, this message translates to:
  /// **'Contrôle technique'**
  String get garageKindInspection;

  /// No description provided for @garageKindOther.
  ///
  /// In fr, this message translates to:
  /// **'Autre'**
  String get garageKindOther;

  /// No description provided for @garageKmLeft.
  ///
  /// In fr, this message translates to:
  /// **'dans {km}'**
  String garageKmLeft(String km);

  /// No description provided for @garageKmOverdue.
  ///
  /// In fr, this message translates to:
  /// **'kilométrage dépassé'**
  String get garageKmOverdue;

  /// No description provided for @garageDaysLeft.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =0{aujourd\'hui} =1{demain} other{dans {count} jours}}'**
  String garageDaysLeft(int count);

  /// No description provided for @garageDaysOverdue.
  ///
  /// In fr, this message translates to:
  /// **'date dépassée'**
  String get garageDaysOverdue;

  /// No description provided for @garageReminders.
  ///
  /// In fr, this message translates to:
  /// **'Rappels'**
  String get garageReminders;

  /// No description provided for @garageAddMoto.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter une moto'**
  String get garageAddMoto;

  /// No description provided for @garageEditMoto.
  ///
  /// In fr, this message translates to:
  /// **'Modifier la moto'**
  String get garageEditMoto;

  /// No description provided for @garageSummary.
  ///
  /// In fr, this message translates to:
  /// **'{motos, plural, =1{1 moto} other{{motos} motos}} · {due, plural, =0{aucun rappel à traiter} =1{1 rappel à traiter} other{{due} rappels à traiter}}'**
  String garageSummary(int motos, int due);

  /// No description provided for @garagePrimary.
  ///
  /// In fr, this message translates to:
  /// **'Moto principale'**
  String get garagePrimary;

  /// No description provided for @garagePrimaryHelp.
  ///
  /// In fr, this message translates to:
  /// **'Celle que vous utilisez le plus'**
  String get garagePrimaryHelp;

  /// No description provided for @garagePlateValue.
  ///
  /// In fr, this message translates to:
  /// **'Plaque {plate}'**
  String garagePlateValue(String plate);

  /// No description provided for @garageReminderCount.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{1 rappel} other{{count} rappels}}'**
  String garageReminderCount(int count);

  /// No description provided for @garageAddPhoto.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter une photo'**
  String get garageAddPhoto;

  /// No description provided for @garageBrand.
  ///
  /// In fr, this message translates to:
  /// **'Marque'**
  String get garageBrand;

  /// No description provided for @garageModel.
  ///
  /// In fr, this message translates to:
  /// **'Modèle'**
  String get garageModel;

  /// No description provided for @garageYear.
  ///
  /// In fr, this message translates to:
  /// **'Année'**
  String get garageYear;

  /// No description provided for @garageYearShort.
  ///
  /// In fr, this message translates to:
  /// **'année'**
  String get garageYearShort;

  /// No description provided for @garageCc.
  ///
  /// In fr, this message translates to:
  /// **'Cylindrée (cm³)'**
  String get garageCc;

  /// No description provided for @garageColor.
  ///
  /// In fr, this message translates to:
  /// **'Couleur'**
  String get garageColor;

  /// No description provided for @garagePlate.
  ///
  /// In fr, this message translates to:
  /// **'Plaque'**
  String get garagePlate;

  /// No description provided for @garageOdometer.
  ///
  /// In fr, this message translates to:
  /// **'Kilométrage'**
  String get garageOdometer;

  /// No description provided for @garageShowInSos.
  ///
  /// In fr, this message translates to:
  /// **'Montrer dans mes alertes SOS'**
  String get garageShowInSos;

  /// No description provided for @garageShowInSosHelp.
  ///
  /// In fr, this message translates to:
  /// **'Modèle, couleur, plaque et photo, pour vous retrouver'**
  String get garageShowInSosHelp;

  /// No description provided for @garagePrivacyNote.
  ///
  /// In fr, this message translates to:
  /// **'Votre garage est privé. Seule votre moto principale, si vous l\'acceptez, est montrée aux motards de votre balade, et seulement pendant une alerte SOS.'**
  String get garagePrivacyNote;

  /// No description provided for @garageSaveMoto.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer la moto'**
  String get garageSaveMoto;

  /// No description provided for @garageMotoNotFound.
  ///
  /// In fr, this message translates to:
  /// **'Moto introuvable'**
  String get garageMotoNotFound;

  /// No description provided for @garageDeleteMotoTitle.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer la moto ?'**
  String get garageDeleteMotoTitle;

  /// No description provided for @garageDeleteMotoBody.
  ///
  /// In fr, this message translates to:
  /// **'{name}, son historique d\'entretien et ses rappels seront supprimés.'**
  String garageDeleteMotoBody(String name);

  /// No description provided for @garageNextReminders.
  ///
  /// In fr, this message translates to:
  /// **'Prochains rappels'**
  String get garageNextReminders;

  /// No description provided for @garageNoReminders.
  ///
  /// In fr, this message translates to:
  /// **'Aucun rappel'**
  String get garageNoReminders;

  /// No description provided for @garageHistory.
  ///
  /// In fr, this message translates to:
  /// **'Historique d\'entretien'**
  String get garageHistory;

  /// No description provided for @garageNoHistory.
  ///
  /// In fr, this message translates to:
  /// **'Aucun entretien enregistré'**
  String get garageNoHistory;

  /// No description provided for @garageDeleteRecord.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer cet entretien ?'**
  String get garageDeleteRecord;

  /// No description provided for @garageAddMaintenance.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter un entretien'**
  String get garageAddMaintenance;

  /// No description provided for @garageNewMaintenance.
  ///
  /// In fr, this message translates to:
  /// **'Nouvel entretien'**
  String get garageNewMaintenance;

  /// No description provided for @garageMaintenanceType.
  ///
  /// In fr, this message translates to:
  /// **'Type d\'entretien'**
  String get garageMaintenanceType;

  /// No description provided for @garageDate.
  ///
  /// In fr, this message translates to:
  /// **'Date'**
  String get garageDate;

  /// No description provided for @garageCurrentKm.
  ///
  /// In fr, this message translates to:
  /// **'Compteur actuel : {km}'**
  String garageCurrentKm(String km);

  /// No description provided for @garageCost.
  ///
  /// In fr, this message translates to:
  /// **'Coût (facultatif)'**
  String get garageCost;

  /// No description provided for @garageGarage.
  ///
  /// In fr, this message translates to:
  /// **'Garage ou mécanicien (facultatif)'**
  String get garageGarage;

  /// No description provided for @garageNote.
  ///
  /// In fr, this message translates to:
  /// **'Note (facultatif)'**
  String get garageNote;

  /// No description provided for @garageRemindNext.
  ///
  /// In fr, this message translates to:
  /// **'Me rappeler : {kind}'**
  String garageRemindNext(String kind);

  /// No description provided for @garageRemindNextHelp.
  ///
  /// In fr, this message translates to:
  /// **'Le prochain rappel est créé avec l\'intervalle habituel'**
  String get garageRemindNextHelp;

  /// No description provided for @garageAddInvoice.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter la photo de la facture'**
  String get garageAddInvoice;

  /// No description provided for @garageInvoiceAdded.
  ///
  /// In fr, this message translates to:
  /// **'Facture ajoutée'**
  String get garageInvoiceAdded;

  /// No description provided for @garageSaveMaintenance.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer l\'entretien'**
  String get garageSaveMaintenance;

  /// No description provided for @garageAddReminder.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter un rappel'**
  String get garageAddReminder;

  /// No description provided for @garageRemindersHelp.
  ///
  /// In fr, this message translates to:
  /// **'Vous recevez une notification 7 jours avant une date, ou quand le kilométrage approche du seuil.'**
  String get garageRemindersHelp;

  /// No description provided for @garageDueSoon.
  ///
  /// In fr, this message translates to:
  /// **'À traiter bientôt'**
  String get garageDueSoon;

  /// No description provided for @garageUpcoming.
  ///
  /// In fr, this message translates to:
  /// **'À venir'**
  String get garageUpcoming;

  /// No description provided for @garageDone.
  ///
  /// In fr, this message translates to:
  /// **'C\'est fait'**
  String get garageDone;

  /// No description provided for @garageSnooze.
  ///
  /// In fr, this message translates to:
  /// **'Reporter'**
  String get garageSnooze;

  /// No description provided for @garageReminderNeedsDue.
  ///
  /// In fr, this message translates to:
  /// **'Indiquez une date ou un kilométrage.'**
  String get garageReminderNeedsDue;

  /// No description provided for @garageMoto.
  ///
  /// In fr, this message translates to:
  /// **'Moto'**
  String get garageMoto;

  /// No description provided for @garageDueDate.
  ///
  /// In fr, this message translates to:
  /// **'Date d\'échéance (facultatif)'**
  String get garageDueDate;

  /// No description provided for @garageDueKm.
  ///
  /// In fr, this message translates to:
  /// **'À quel kilométrage ? (facultatif)'**
  String get garageDueKm;

  /// No description provided for @garageSosHisMoto.
  ///
  /// In fr, this message translates to:
  /// **'SA MOTO'**
  String get garageSosHisMoto;

  /// No description provided for @notifMaintenanceReminder.
  ///
  /// In fr, this message translates to:
  /// **'Rappel : {what} pour votre {moto}'**
  String notifMaintenanceReminder(String what, String moto);

  /// No description provided for @soloTitle.
  ///
  /// In fr, this message translates to:
  /// **'Mode solo'**
  String get soloTitle;

  /// No description provided for @soloSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Rentrer seul, suivi par un proche'**
  String get soloSubtitle;

  /// No description provided for @soloContactsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Mes proches'**
  String get soloContactsTitle;

  /// No description provided for @soloWatching.
  ///
  /// In fr, this message translates to:
  /// **'Trajets que je suis'**
  String get soloWatching;

  /// No description provided for @soloTravelerTitle.
  ///
  /// In fr, this message translates to:
  /// **'{name} rentre seul'**
  String soloTravelerTitle(String name);

  /// No description provided for @soloTravelerTo.
  ///
  /// In fr, this message translates to:
  /// **'{name} rentre seul · {destination}'**
  String soloTravelerTo(String name, String destination);

  /// No description provided for @soloMaxWatchers.
  ///
  /// In fr, this message translates to:
  /// **'Deux proches au plus.'**
  String get soloMaxWatchers;

  /// No description provided for @soloPickWatcher.
  ///
  /// In fr, this message translates to:
  /// **'Choisissez au moins un proche.'**
  String get soloPickWatcher;

  /// No description provided for @soloLocationDenied.
  ///
  /// In fr, this message translates to:
  /// **'Position non autorisée : vos proches ne verront pas votre position.'**
  String get soloLocationDenied;

  /// No description provided for @soloStarted.
  ///
  /// In fr, this message translates to:
  /// **'Bonne route ! Vos proches sont prévenus.'**
  String get soloStarted;

  /// No description provided for @soloIntro.
  ///
  /// In fr, this message translates to:
  /// **'Vous rentrez seul ? Vos proches sont prévenus de votre départ. Touchez « Je suis arrivé » une fois chez vous. Sans nouvelles à l\'heure prévue, ils pourront vous en demander.'**
  String get soloIntro;

  /// No description provided for @soloWhoWatches.
  ///
  /// In fr, this message translates to:
  /// **'Qui suit mon trajet ? (1 ou 2)'**
  String get soloWhoWatches;

  /// No description provided for @soloNoContacts.
  ///
  /// In fr, this message translates to:
  /// **'Aucun proche pour l\'instant. Ajoutez un motard : il devra accepter de suivre vos trajets.'**
  String get soloNoContacts;

  /// No description provided for @soloAddContact.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter un proche'**
  String get soloAddContact;

  /// No description provided for @soloDestination.
  ///
  /// In fr, this message translates to:
  /// **'Où allez-vous ? (facultatif, ex. Maison)'**
  String get soloDestination;

  /// No description provided for @soloArrivalIn.
  ///
  /// In fr, this message translates to:
  /// **'Arrivée prévue dans'**
  String get soloArrivalIn;

  /// No description provided for @soloExpectedAt.
  ///
  /// In fr, this message translates to:
  /// **'Arrivée prévue à {time}'**
  String soloExpectedAt(String time);

  /// No description provided for @soloShareLocation.
  ///
  /// In fr, this message translates to:
  /// **'Partager ma position pendant le trajet'**
  String get soloShareLocation;

  /// No description provided for @soloShareLocationHelp.
  ///
  /// In fr, this message translates to:
  /// **'Seuls vos proches la voient, pendant le trajet ; elle est effacée à l\'arrivée.'**
  String get soloShareLocationHelp;

  /// No description provided for @soloStart.
  ///
  /// In fr, this message translates to:
  /// **'Partir en mode solo'**
  String get soloStart;

  /// No description provided for @soloNoFix.
  ///
  /// In fr, this message translates to:
  /// **'Position introuvable pour l\'instant. Réessayez dans un endroit dégagé.'**
  String get soloNoFix;

  /// No description provided for @soloPositionSent.
  ///
  /// In fr, this message translates to:
  /// **'Position envoyée à vos proches.'**
  String get soloPositionSent;

  /// No description provided for @soloCancelTitle.
  ///
  /// In fr, this message translates to:
  /// **'Annuler le trajet ?'**
  String get soloCancelTitle;

  /// No description provided for @soloCancelBody.
  ///
  /// In fr, this message translates to:
  /// **'Vos proches seront prévenus que le trajet est annulé.'**
  String get soloCancelBody;

  /// No description provided for @soloCancel.
  ///
  /// In fr, this message translates to:
  /// **'Annuler le trajet'**
  String get soloCancel;

  /// No description provided for @soloCancelled.
  ///
  /// In fr, this message translates to:
  /// **'Trajet annulé.'**
  String get soloCancelled;

  /// No description provided for @soloActiveTitle.
  ///
  /// In fr, this message translates to:
  /// **'Trajet solo en cours'**
  String get soloActiveTitle;

  /// No description provided for @soloActiveTo.
  ///
  /// In fr, this message translates to:
  /// **'Trajet solo vers : {destination}'**
  String soloActiveTo(String destination);

  /// No description provided for @soloWatchedBy.
  ///
  /// In fr, this message translates to:
  /// **'Suivi par {names}'**
  String soloWatchedBy(String names);

  /// No description provided for @soloLateMine.
  ///
  /// In fr, this message translates to:
  /// **'Heure dépassée : confirmez votre arrivée ou rassurez vos proches.'**
  String get soloLateMine;

  /// No description provided for @soloArrived.
  ///
  /// In fr, this message translates to:
  /// **'Je suis arrivé'**
  String get soloArrived;

  /// No description provided for @soloArrivedDone.
  ///
  /// In fr, this message translates to:
  /// **'Bien arrivé ! Vos proches sont prévenus.'**
  String get soloArrivedDone;

  /// No description provided for @soloImOk.
  ///
  /// In fr, this message translates to:
  /// **'Je vais bien, encore en route (+15 min)'**
  String get soloImOk;

  /// No description provided for @soloOkDone.
  ///
  /// In fr, this message translates to:
  /// **'Vos proches sont rassurés.'**
  String get soloOkDone;

  /// No description provided for @soloSendPosition.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer ma position à mes proches'**
  String get soloSendPosition;

  /// No description provided for @soloSharingOn.
  ///
  /// In fr, this message translates to:
  /// **'Position partagée avec vos proches.'**
  String get soloSharingOn;

  /// No description provided for @soloSharingOff.
  ///
  /// In fr, this message translates to:
  /// **'Position plus partagée.'**
  String get soloSharingOff;

  /// No description provided for @soloKeepOpen.
  ///
  /// In fr, this message translates to:
  /// **'Gardez Rider Group ouvert : le téléphone peut couper l\'envoi écran éteint.'**
  String get soloKeepOpen;

  /// No description provided for @soloStatusArrived.
  ///
  /// In fr, this message translates to:
  /// **'Bien arrivé à {time}'**
  String soloStatusArrived(String time);

  /// No description provided for @soloStatusCancelled.
  ///
  /// In fr, this message translates to:
  /// **'Trajet annulé'**
  String get soloStatusCancelled;

  /// No description provided for @soloStatusExpired.
  ///
  /// In fr, this message translates to:
  /// **'Trajet terminé'**
  String get soloStatusExpired;

  /// No description provided for @soloStatusLate.
  ///
  /// In fr, this message translates to:
  /// **'Pas encore arrivé (prévu à {time})'**
  String soloStatusLate(String time);

  /// No description provided for @soloStatusOnTheWay.
  ///
  /// In fr, this message translates to:
  /// **'En route · arrivée prévue à {time}'**
  String soloStatusOnTheWay(String time);

  /// No description provided for @soloAskSent.
  ///
  /// In fr, this message translates to:
  /// **'Demande envoyée.'**
  String get soloAskSent;

  /// No description provided for @soloTripNotFound.
  ///
  /// In fr, this message translates to:
  /// **'Trajet introuvable'**
  String get soloTripNotFound;

  /// No description provided for @soloTripNotFoundBody.
  ///
  /// In fr, this message translates to:
  /// **'Ce trajet est terminé depuis longtemps, ou vous ne le suivez plus.'**
  String get soloTripNotFoundBody;

  /// No description provided for @soloStartedAt.
  ///
  /// In fr, this message translates to:
  /// **'Parti à {time}'**
  String soloStartedAt(String time);

  /// No description provided for @soloLastNews.
  ///
  /// In fr, this message translates to:
  /// **'Dernières nouvelles : {ago}'**
  String soloLastNews(String ago);

  /// No description provided for @soloLastPosition.
  ///
  /// In fr, this message translates to:
  /// **'Dernière position : {ago}'**
  String soloLastPosition(String ago);

  /// No description provided for @soloNoPosition.
  ///
  /// In fr, this message translates to:
  /// **'Position non partagée'**
  String get soloNoPosition;

  /// No description provided for @soloSharingLive.
  ///
  /// In fr, this message translates to:
  /// **'Partage en cours pendant le trajet'**
  String get soloSharingLive;

  /// No description provided for @soloOpenMap.
  ///
  /// In fr, this message translates to:
  /// **'Carte'**
  String get soloOpenMap;

  /// No description provided for @soloAskNews.
  ///
  /// In fr, this message translates to:
  /// **'Demander de ses nouvelles'**
  String get soloAskNews;

  /// No description provided for @soloAskPosition.
  ///
  /// In fr, this message translates to:
  /// **'Demander sa position'**
  String get soloAskPosition;

  /// No description provided for @soloLateHelp.
  ///
  /// In fr, this message translates to:
  /// **'Sans réponse, essayez de l\'appeler. En cas de doute sérieux, prévenez les secours.'**
  String get soloLateHelp;

  /// No description provided for @soloCallEmergency.
  ///
  /// In fr, this message translates to:
  /// **'Appeler le {number}'**
  String soloCallEmergency(String number);

  /// No description provided for @soloContactRequested.
  ///
  /// In fr, this message translates to:
  /// **'Demande envoyée à {name}.'**
  String soloContactRequested(String name);

  /// No description provided for @soloContactsIntro.
  ///
  /// In fr, this message translates to:
  /// **'Vos proches sont prévenus quand vous partez et arrivez en mode solo. Chacun doit accepter.'**
  String get soloContactsIntro;

  /// No description provided for @soloContactSearch.
  ///
  /// In fr, this message translates to:
  /// **'Chercher un motard'**
  String get soloContactSearch;

  /// No description provided for @soloMyContacts.
  ///
  /// In fr, this message translates to:
  /// **'Suivent mes trajets'**
  String get soloMyContacts;

  /// No description provided for @soloMyContactsEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Personne pour l\'instant.'**
  String get soloMyContactsEmpty;

  /// No description provided for @soloContactAccepted.
  ///
  /// In fr, this message translates to:
  /// **'A accepté'**
  String get soloContactAccepted;

  /// No description provided for @soloContactPending.
  ///
  /// In fr, this message translates to:
  /// **'En attente de réponse'**
  String get soloContactPending;

  /// No description provided for @soloIWatch.
  ///
  /// In fr, this message translates to:
  /// **'Je suis le proche de'**
  String get soloIWatch;

  /// No description provided for @soloIWatchAccepted.
  ///
  /// In fr, this message translates to:
  /// **'Vous suivez ses trajets solo'**
  String get soloIWatchAccepted;

  /// No description provided for @soloContactAsk.
  ///
  /// In fr, this message translates to:
  /// **'{name} vous demande de suivre ses trajets en mode solo.'**
  String soloContactAsk(String name);

  /// No description provided for @soloRemoveContact.
  ///
  /// In fr, this message translates to:
  /// **'Retirer'**
  String get soloRemoveContact;

  /// No description provided for @soloHomeMineLate.
  ///
  /// In fr, this message translates to:
  /// **'Heure dépassée : êtes-vous bien arrivé ?'**
  String get soloHomeMineLate;

  /// No description provided for @soloHomeMine.
  ///
  /// In fr, this message translates to:
  /// **'Trajet solo · arrivée prévue à {time}'**
  String soloHomeMine(String time);

  /// No description provided for @errorSoloAlreadyActive.
  ///
  /// In fr, this message translates to:
  /// **'Vous avez déjà un trajet solo en cours.'**
  String get errorSoloAlreadyActive;

  /// No description provided for @notifSoloContactRequest.
  ///
  /// In fr, this message translates to:
  /// **'{who} vous demande de suivre ses trajets en mode solo'**
  String notifSoloContactRequest(String who);

  /// No description provided for @notifSoloContactAccepted.
  ///
  /// In fr, this message translates to:
  /// **'{who} suivra vos trajets en mode solo'**
  String notifSoloContactAccepted(String who);

  /// No description provided for @notifSoloTripStarted.
  ///
  /// In fr, this message translates to:
  /// **'{who} rentre seul, arrivée prévue à {time}'**
  String notifSoloTripStarted(String who, String time);

  /// No description provided for @notifSoloTripArrived.
  ///
  /// In fr, this message translates to:
  /// **'{who} est bien arrivé ✅'**
  String notifSoloTripArrived(String who);

  /// No description provided for @notifSoloTripCancelled.
  ///
  /// In fr, this message translates to:
  /// **'{who} a annulé son trajet solo'**
  String notifSoloTripCancelled(String who);

  /// No description provided for @notifSoloTripOverdue.
  ///
  /// In fr, this message translates to:
  /// **'{who} n\'a pas encore confirmé son arrivée'**
  String notifSoloTripOverdue(String who);

  /// No description provided for @notifSoloTripNoNews.
  ///
  /// In fr, this message translates to:
  /// **'Toujours sans nouvelles de {who}'**
  String notifSoloTripNoNews(String who);

  /// No description provided for @notifSoloCheckIn.
  ///
  /// In fr, this message translates to:
  /// **'Êtes-vous bien arrivé ? Rassurez vos proches.'**
  String get notifSoloCheckIn;

  /// No description provided for @notifSoloNewsRequest.
  ///
  /// In fr, this message translates to:
  /// **'{who} demande de vos nouvelles'**
  String notifSoloNewsRequest(String who);

  /// No description provided for @notifSoloPositionRequest.
  ///
  /// In fr, this message translates to:
  /// **'{who} demande votre position'**
  String notifSoloPositionRequest(String who);

  /// No description provided for @notifSoloPositionShared.
  ///
  /// In fr, this message translates to:
  /// **'{who} a envoyé sa position'**
  String notifSoloPositionShared(String who);

  /// No description provided for @notifSoloOk.
  ///
  /// In fr, this message translates to:
  /// **'{who} va bien, encore en route'**
  String notifSoloOk(String who);

  /// No description provided for @badgesTitle.
  ///
  /// In fr, this message translates to:
  /// **'Mes badges'**
  String get badgesTitle;

  /// No description provided for @badgesCount.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{1 badge} other{{count} badges}}'**
  String badgesCount(int count);

  /// No description provided for @badgesNoneYet.
  ///
  /// In fr, this message translates to:
  /// **'Pas encore de badge : participez à une balade pour obtenir le premier.'**
  String get badgesNoneYet;

  /// No description provided for @badgesSummary.
  ///
  /// In fr, this message translates to:
  /// **'{earned} obtenus sur {total}'**
  String badgesSummary(int earned, int total);

  /// No description provided for @badgesEarned.
  ///
  /// In fr, this message translates to:
  /// **'Obtenus'**
  String get badgesEarned;

  /// No description provided for @badgesNext.
  ///
  /// In fr, this message translates to:
  /// **'Les prochains'**
  String get badgesNext;

  /// No description provided for @badgesNoRanking.
  ///
  /// In fr, this message translates to:
  /// **'Pas de classement entre motards : les badges récompensent la participation, la sécurité et les longues balades, jamais la vitesse.'**
  String get badgesNoRanking;

  /// No description provided for @challengesTitle.
  ///
  /// In fr, this message translates to:
  /// **'Défis'**
  String get challengesTitle;

  /// No description provided for @challengesRunning.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{1 défi en cours} other{{count} défis en cours}}'**
  String challengesRunning(int count);

  /// No description provided for @challengesNoneRunning.
  ///
  /// In fr, this message translates to:
  /// **'Aucun défi en cours'**
  String get challengesNoneRunning;

  /// No description provided for @challengesEmptyTitle.
  ///
  /// In fr, this message translates to:
  /// **'Pas de défi pour l\'instant'**
  String get challengesEmptyTitle;

  /// No description provided for @challengesEmptyBody.
  ///
  /// In fr, this message translates to:
  /// **'L\'équipe Rider Group propose régulièrement des défis. Vous serez prévenu.'**
  String get challengesEmptyBody;

  /// No description provided for @challengesHelp.
  ///
  /// In fr, this message translates to:
  /// **'Les défis comptent ce que vous faites dans l\'application : balades terminées, distance des balades, entretiens, trajets solo, événements, publications. Jamais la vitesse.'**
  String get challengesHelp;

  /// No description provided for @challengeDone.
  ///
  /// In fr, this message translates to:
  /// **'Réussi'**
  String get challengeDone;

  /// No description provided for @challengeEnded.
  ///
  /// In fr, this message translates to:
  /// **'Terminé'**
  String get challengeEnded;

  /// No description provided for @challengeRunning.
  ///
  /// In fr, this message translates to:
  /// **'En cours'**
  String get challengeRunning;

  /// No description provided for @challengeDaysLeft.
  ///
  /// In fr, this message translates to:
  /// **'{days, plural, =0{dernier jour} =1{encore 1 jour} other{encore {days} jours}}'**
  String challengeDaysLeft(int days);

  /// No description provided for @suspensionForever.
  ///
  /// In fr, this message translates to:
  /// **'Compte suspendu'**
  String get suspensionForever;

  /// No description provided for @suspensionUntil.
  ///
  /// In fr, this message translates to:
  /// **'Compte suspendu jusqu\'au {date}'**
  String suspensionUntil(String date);

  /// No description provided for @suspensionReason.
  ///
  /// In fr, this message translates to:
  /// **'Raison : {reason}'**
  String suspensionReason(String reason);

  /// No description provided for @suspensionHelp.
  ///
  /// In fr, this message translates to:
  /// **'Vous pouvez lire et utiliser le SOS, mais pas publier, écrire ni rejoindre de balade.'**
  String get suspensionHelp;

  /// No description provided for @errorAccountSuspended.
  ///
  /// In fr, this message translates to:
  /// **'Votre compte est suspendu : cette action n\'est pas possible pour l\'instant.'**
  String get errorAccountSuspended;

  /// No description provided for @postOfficialAuthor.
  ///
  /// In fr, this message translates to:
  /// **'Équipe Rider Group'**
  String get postOfficialAuthor;

  /// No description provided for @notifBadgeAwarded.
  ///
  /// In fr, this message translates to:
  /// **'Nouveau badge : {title} 🏅'**
  String notifBadgeAwarded(String title);

  /// No description provided for @notifChallengeStarted.
  ///
  /// In fr, this message translates to:
  /// **'Nouveau défi : {title}'**
  String notifChallengeStarted(String title);

  /// No description provided for @notifAccountSuspended.
  ///
  /// In fr, this message translates to:
  /// **'Votre compte est suspendu. Raison : {reason}'**
  String notifAccountSuspended(String reason);

  /// No description provided for @notifAccountRestored.
  ///
  /// In fr, this message translates to:
  /// **'Votre compte est rétabli.'**
  String get notifAccountRestored;

  /// No description provided for @legalPrivacy.
  ///
  /// In fr, this message translates to:
  /// **'Politique de confidentialité'**
  String get legalPrivacy;

  /// No description provided for @legalTerms.
  ///
  /// In fr, this message translates to:
  /// **'Conditions d\'utilisation'**
  String get legalTerms;

  /// No description provided for @legalContact.
  ///
  /// In fr, this message translates to:
  /// **'Contact'**
  String get legalContact;

  /// No description provided for @signUpAccept.
  ///
  /// In fr, this message translates to:
  /// **'J\'ai 16 ans ou plus et j\'accepte les conditions d\'utilisation (tolérance zéro pour les contenus abusifs) et la politique de confidentialité.'**
  String get signUpAccept;

  /// No description provided for @signUpMustAccept.
  ///
  /// In fr, this message translates to:
  /// **'Cochez la case pour accepter les conditions d\'utilisation et la politique de confidentialité.'**
  String get signUpMustAccept;

  /// No description provided for @guideTitle.
  ///
  /// In fr, this message translates to:
  /// **'Guide d\'utilisation'**
  String get guideTitle;

  /// No description provided for @guideSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Toutes les fonctionnalités expliquées pas à pas'**
  String get guideSubtitle;

  /// No description provided for @cityAll.
  ///
  /// In fr, this message translates to:
  /// **'Toute la RDC'**
  String get cityAll;

  /// No description provided for @cityMine.
  ///
  /// In fr, this message translates to:
  /// **'Ma ville · {city}'**
  String cityMine(String city);

  /// No description provided for @chooseCityTitle.
  ///
  /// In fr, this message translates to:
  /// **'Dans quelle ville roulez-vous ?'**
  String get chooseCityTitle;

  /// No description provided for @chooseCityBody.
  ///
  /// In fr, this message translates to:
  /// **'Les balades, événements et annonces de votre ville s\'afficheront en premier. Vous pourrez toujours voir toute la RDC, et changer de ville dans votre profil.'**
  String get chooseCityBody;

  /// No description provided for @chooseCityOther.
  ///
  /// In fr, this message translates to:
  /// **'Autre ville'**
  String get chooseCityOther;

  /// No description provided for @chooseCityRequired.
  ///
  /// In fr, this message translates to:
  /// **'Indiquez votre ville.'**
  String get chooseCityRequired;

  /// No description provided for @errorAccountTooNew.
  ///
  /// In fr, this message translates to:
  /// **'Votre compte doit avoir au moins 7 jours pour publier une annonce.'**
  String get errorAccountTooNew;

  /// No description provided for @errorWeeklyListingLimit.
  ///
  /// In fr, this message translates to:
  /// **'Limite atteinte : 5 nouvelles annonces par semaine sans profil vérifié. Faites vérifier votre profil pour vendre davantage.'**
  String get errorWeeklyListingLimit;

  /// No description provided for @listingMotoVerifiedOnly.
  ///
  /// In fr, this message translates to:
  /// **'La vente de motos est réservée aux motards vérifiés.'**
  String get listingMotoVerifiedOnly;

  /// No description provided for @listingSellerNotVerified.
  ///
  /// In fr, this message translates to:
  /// **'Vendeur non vérifié'**
  String get listingSellerNotVerified;

  /// No description provided for @listingScamWarning.
  ///
  /// In fr, this message translates to:
  /// **'Ne payez jamais d\'avance : voyez l\'objet et le vendeur avant de payer.'**
  String get listingScamWarning;

  /// No description provided for @rideStatusExpired.
  ///
  /// In fr, this message translates to:
  /// **'Expirée'**
  String get rideStatusExpired;

  /// No description provided for @rideExpiredBody.
  ///
  /// In fr, this message translates to:
  /// **'Cette balade n\'a pas été démarrée à la date prévue. Organisez-en une nouvelle si la sortie est reportée.'**
  String get rideExpiredBody;

  /// No description provided for @notifRideExpired.
  ///
  /// In fr, this message translates to:
  /// **'« {ride} » n\'a pas été démarrée à la date prévue : elle est expirée.'**
  String notifRideExpired(String ride);

  /// No description provided for @chatPhoto.
  ///
  /// In fr, this message translates to:
  /// **'📷 Photo'**
  String get chatPhoto;

  /// No description provided for @chatAddPhoto.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer une photo'**
  String get chatAddPhoto;

  /// No description provided for @chatPhotoSending.
  ///
  /// In fr, this message translates to:
  /// **'Envoi de la photo…'**
  String get chatPhotoSending;

  /// No description provided for @chatSeeClub.
  ///
  /// In fr, this message translates to:
  /// **'Voir le club'**
  String get chatSeeClub;

  /// No description provided for @chatBadgeRide.
  ///
  /// In fr, this message translates to:
  /// **'Balade'**
  String get chatBadgeRide;

  /// No description provided for @chatBadgeGroup.
  ///
  /// In fr, this message translates to:
  /// **'Groupe'**
  String get chatBadgeGroup;

  /// No description provided for @openSphereSignature.
  ///
  /// In fr, this message translates to:
  /// **'by OpenSphere'**
  String get openSphereSignature;

  /// No description provided for @chatBadgeClub.
  ///
  /// In fr, this message translates to:
  /// **'Club'**
  String get chatBadgeClub;

  /// No description provided for @regroupementCreateTitle.
  ///
  /// In fr, this message translates to:
  /// **'Créer un regroupement moto'**
  String get regroupementCreateTitle;

  /// No description provided for @groupCreateFab.
  ///
  /// In fr, this message translates to:
  /// **'Créer'**
  String get groupCreateFab;

  /// No description provided for @groupCreateSheetTitle.
  ///
  /// In fr, this message translates to:
  /// **'Que voulez-vous créer ?'**
  String get groupCreateSheetTitle;

  /// No description provided for @groupCreateCardTitle.
  ///
  /// In fr, this message translates to:
  /// **'Créer un club ou un regroupement moto'**
  String get groupCreateCardTitle;

  /// No description provided for @clubImageUpdated.
  ///
  /// In fr, this message translates to:
  /// **'Photo du club mise à jour'**
  String get clubImageUpdated;

  /// No description provided for @clubChat.
  ///
  /// In fr, this message translates to:
  /// **'Discussion du club'**
  String get clubChat;

  /// No description provided for @clubBanMember.
  ///
  /// In fr, this message translates to:
  /// **'Bannir du club'**
  String get clubBanMember;

  /// No description provided for @clubBanTitle.
  ///
  /// In fr, this message translates to:
  /// **'Bannir {name} ?'**
  String clubBanTitle(String name);

  /// No description provided for @clubBanReason.
  ///
  /// In fr, this message translates to:
  /// **'Raison (facultatif, visible des responsables seulement)'**
  String get clubBanReason;

  /// No description provided for @clubBanConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Bannir'**
  String get clubBanConfirm;

  /// No description provided for @clubBanDone.
  ///
  /// In fr, this message translates to:
  /// **'{name} est banni du club'**
  String clubBanDone(String name);

  /// No description provided for @clubBansTitle.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =0{Aucun motard banni} =1{1 motard banni} other{{count} motards bannis}}'**
  String clubBansTitle(int count);

  /// No description provided for @clubBansHelp.
  ///
  /// In fr, this message translates to:
  /// **'Ils ne peuvent plus rejoindre le club, le demander, ni y être invités.'**
  String get clubBansHelp;

  /// No description provided for @clubBansEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Personne n\'est banni.'**
  String get clubBansEmpty;

  /// No description provided for @clubUnban.
  ///
  /// In fr, this message translates to:
  /// **'Lever'**
  String get clubUnban;

  /// No description provided for @clubUnbanDone.
  ///
  /// In fr, this message translates to:
  /// **'Bannissement de {name} levé'**
  String clubUnbanDone(String name);

  /// No description provided for @clubCoverChange.
  ///
  /// In fr, this message translates to:
  /// **'Changer la photo de couverture'**
  String get clubCoverChange;

  /// No description provided for @clubLogoChange.
  ///
  /// In fr, this message translates to:
  /// **'Changer la photo de profil du club'**
  String get clubLogoChange;

  /// No description provided for @clubNewPostHint.
  ///
  /// In fr, this message translates to:
  /// **'Quoi de neuf dans le club ?'**
  String get clubNewPostHint;

  /// No description provided for @clubNewPostShort.
  ///
  /// In fr, this message translates to:
  /// **'Publier'**
  String get clubNewPostShort;

  /// No description provided for @errorJoinNotAllowed.
  ///
  /// In fr, this message translates to:
  /// **'Vous ne pouvez pas rejoindre ce groupe.'**
  String get errorJoinNotAllowed;

  /// No description provided for @errorUserBanned.
  ///
  /// In fr, this message translates to:
  /// **'Ce motard est banni de ce club. Levez d\'abord le bannissement.'**
  String get errorUserBanned;

  /// No description provided for @settingsWebPush.
  ///
  /// In fr, this message translates to:
  /// **'Notifications sur ce navigateur'**
  String get settingsWebPush;

  /// No description provided for @settingsWebPushHint.
  ///
  /// In fr, this message translates to:
  /// **'Recevez les alertes (balades, messages du club, SOS…) même quand l\'onglet est fermé.'**
  String get settingsWebPushHint;

  /// No description provided for @settingsWebPushOn.
  ///
  /// In fr, this message translates to:
  /// **'Activées sur ce navigateur ✅'**
  String get settingsWebPushOn;

  /// No description provided for @settingsWebPushRefused.
  ///
  /// In fr, this message translates to:
  /// **'Autorisation refusée ou impossible. Sur iPhone : ajoutez d\'abord Rider Group à l\'écran d\'accueil (Partager → Sur l\'écran d\'accueil), puis réessayez depuis l\'icône.'**
  String get settingsWebPushRefused;

  /// No description provided for @settingsWebPushUnavailable.
  ///
  /// In fr, this message translates to:
  /// **'Pas encore disponibles dans cette version web.'**
  String get settingsWebPushUnavailable;

  /// No description provided for @settingsWebPushEnable.
  ///
  /// In fr, this message translates to:
  /// **'Activer'**
  String get settingsWebPushEnable;

  /// No description provided for @settingsWebPushError.
  ///
  /// In fr, this message translates to:
  /// **'Activation impossible ({detail}). Réessayez ; si le problème continue, envoyez une capture de cet écran.'**
  String settingsWebPushError(String detail);

  /// No description provided for @shareAction.
  ///
  /// In fr, this message translates to:
  /// **'Partager'**
  String get shareAction;

  /// No description provided for @shareTitle.
  ///
  /// In fr, this message translates to:
  /// **'Partager sur…'**
  String get shareTitle;

  /// No description provided for @shareWhatsApp.
  ///
  /// In fr, this message translates to:
  /// **'WhatsApp'**
  String get shareWhatsApp;

  /// No description provided for @shareFacebook.
  ///
  /// In fr, this message translates to:
  /// **'Facebook'**
  String get shareFacebook;

  /// No description provided for @shareCopyLink.
  ///
  /// In fr, this message translates to:
  /// **'Copier le lien'**
  String get shareCopyLink;

  /// No description provided for @shareMore.
  ///
  /// In fr, this message translates to:
  /// **'Autres applications'**
  String get shareMore;

  /// No description provided for @shareLinkCopied.
  ///
  /// In fr, this message translates to:
  /// **'Lien copié. Collez-le dans WhatsApp, Facebook…'**
  String get shareLinkCopied;

  /// No description provided for @shareClubMessage.
  ///
  /// In fr, this message translates to:
  /// **'Rejoins le club {name} sur Rider Group 🏍️'**
  String shareClubMessage(String name);

  /// No description provided for @shareRideMessage.
  ///
  /// In fr, this message translates to:
  /// **'Balade « {title} » sur Rider Group : rejoins le convoi 🏍️'**
  String shareRideMessage(String title);

  /// No description provided for @sharePostMessage.
  ///
  /// In fr, this message translates to:
  /// **'Regarde la publication de {author} sur Rider Group 🏍️'**
  String sharePostMessage(String author);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'fr':
      return AppLocalizationsFr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
