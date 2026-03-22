import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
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
/// import 'l10n/app_localizations.dart';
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
  static const List<Locale> supportedLocales = <Locale>[
    Locale('fr'),
    Locale('en'),
  ];

  /// Nom de l'application
  ///
  /// In fr, this message translates to:
  /// **'BookMe'**
  String get appTitle;

  /// No description provided for @login.
  ///
  /// In fr, this message translates to:
  /// **'Connexion'**
  String get login;

  /// No description provided for @register.
  ///
  /// In fr, this message translates to:
  /// **'Inscription'**
  String get register;

  /// No description provided for @roleSelection.
  ///
  /// In fr, this message translates to:
  /// **'Sélection du rôle'**
  String get roleSelection;

  /// No description provided for @forgotPassword.
  ///
  /// In fr, this message translates to:
  /// **'Mot de passe oublié'**
  String get forgotPassword;

  /// No description provided for @onboarding.
  ///
  /// In fr, this message translates to:
  /// **'Onboarding'**
  String get onboarding;

  /// No description provided for @onboardingCreateSessions.
  ///
  /// In fr, this message translates to:
  /// **'Créez vos sessions'**
  String get onboardingCreateSessions;

  /// No description provided for @onboardingCreateSessionsDesc.
  ///
  /// In fr, this message translates to:
  /// **'Définissez vos services, horaires et tarifs en quelques clics.'**
  String get onboardingCreateSessionsDesc;

  /// No description provided for @onboardingShareOneClick.
  ///
  /// In fr, this message translates to:
  /// **'Partagez en un clic'**
  String get onboardingShareOneClick;

  /// No description provided for @onboardingShareOneClickDesc.
  ///
  /// In fr, this message translates to:
  /// **'Envoyez votre lien de booking par WhatsApp, SMS ou réseaux sociaux.'**
  String get onboardingShareOneClickDesc;

  /// No description provided for @onboardingReceiveBookings.
  ///
  /// In fr, this message translates to:
  /// **'Recevez des réservations'**
  String get onboardingReceiveBookings;

  /// No description provided for @onboardingReceiveBookingsDesc.
  ///
  /// In fr, this message translates to:
  /// **'Vos clients réservent en ligne, vous êtes notifié instantanément.'**
  String get onboardingReceiveBookingsDesc;

  /// No description provided for @onboardingGetPaid.
  ///
  /// In fr, this message translates to:
  /// **'Soyez payé facilement'**
  String get onboardingGetPaid;

  /// No description provided for @onboardingGetPaidDesc.
  ///
  /// In fr, this message translates to:
  /// **'Paiement Mobile Money ou carte, retirez vos gains à tout moment.'**
  String get onboardingGetPaidDesc;

  /// No description provided for @start.
  ///
  /// In fr, this message translates to:
  /// **'Commencer'**
  String get start;

  /// No description provided for @next.
  ///
  /// In fr, this message translates to:
  /// **'Suivant'**
  String get next;

  /// No description provided for @previous.
  ///
  /// In fr, this message translates to:
  /// **'Précédent'**
  String get previous;

  /// No description provided for @skip.
  ///
  /// In fr, this message translates to:
  /// **'Passer'**
  String get skip;

  /// No description provided for @iAmCreator.
  ///
  /// In fr, this message translates to:
  /// **'Je suis un créateur'**
  String get iAmCreator;

  /// No description provided for @iLookForService.
  ///
  /// In fr, this message translates to:
  /// **'Je cherche un service'**
  String get iLookForService;

  /// No description provided for @creatorHome.
  ///
  /// In fr, this message translates to:
  /// **'Accueil Créateur'**
  String get creatorHome;

  /// No description provided for @creatorProfile.
  ///
  /// In fr, this message translates to:
  /// **'Profil Créateur'**
  String get creatorProfile;

  /// No description provided for @createSession.
  ///
  /// In fr, this message translates to:
  /// **'Création de session'**
  String get createSession;

  /// No description provided for @sessionDetail.
  ///
  /// In fr, this message translates to:
  /// **'Détail Session'**
  String get sessionDetail;

  /// No description provided for @reservations.
  ///
  /// In fr, this message translates to:
  /// **'Réservations'**
  String get reservations;

  /// No description provided for @reservationDetail.
  ///
  /// In fr, this message translates to:
  /// **'Détail Réservation'**
  String get reservationDetail;

  /// No description provided for @dashboard.
  ///
  /// In fr, this message translates to:
  /// **'Dashboard'**
  String get dashboard;

  /// No description provided for @payout.
  ///
  /// In fr, this message translates to:
  /// **'Payout'**
  String get payout;

  /// No description provided for @createASession.
  ///
  /// In fr, this message translates to:
  /// **'Créer une session'**
  String get createASession;

  /// No description provided for @addService.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter un service'**
  String get addService;

  /// No description provided for @publish.
  ///
  /// In fr, this message translates to:
  /// **'Publier'**
  String get publish;

  /// No description provided for @copyLink.
  ///
  /// In fr, this message translates to:
  /// **'Copier le lien'**
  String get copyLink;

  /// No description provided for @shareViaWhatsApp.
  ///
  /// In fr, this message translates to:
  /// **'Partager via WhatsApp'**
  String get shareViaWhatsApp;

  /// No description provided for @shareViaSms.
  ///
  /// In fr, this message translates to:
  /// **'Partager via SMS'**
  String get shareViaSms;

  /// No description provided for @requestPayout.
  ///
  /// In fr, this message translates to:
  /// **'Demander un retrait'**
  String get requestPayout;

  /// No description provided for @bookerHome.
  ///
  /// In fr, this message translates to:
  /// **'Accueil Réservant'**
  String get bookerHome;

  /// No description provided for @searchResults.
  ///
  /// In fr, this message translates to:
  /// **'Résultats de recherche'**
  String get searchResults;

  /// No description provided for @sessionPage.
  ///
  /// In fr, this message translates to:
  /// **'Page Session'**
  String get sessionPage;

  /// No description provided for @selectServiceSlot.
  ///
  /// In fr, this message translates to:
  /// **'Sélection Service + Créneau'**
  String get selectServiceSlot;

  /// No description provided for @bookingForm.
  ///
  /// In fr, this message translates to:
  /// **'Formulaire de réservation'**
  String get bookingForm;

  /// No description provided for @payment.
  ///
  /// In fr, this message translates to:
  /// **'Paiement'**
  String get payment;

  /// No description provided for @confirmation.
  ///
  /// In fr, this message translates to:
  /// **'Confirmation'**
  String get confirmation;

  /// No description provided for @myReservations.
  ///
  /// In fr, this message translates to:
  /// **'Mes Réservations'**
  String get myReservations;

  /// No description provided for @myFavorites.
  ///
  /// In fr, this message translates to:
  /// **'Mes Favoris'**
  String get myFavorites;

  /// No description provided for @leaveReview.
  ///
  /// In fr, this message translates to:
  /// **'Laisser un avis'**
  String get leaveReview;

  /// No description provided for @bookerProfile.
  ///
  /// In fr, this message translates to:
  /// **'Profil Réservant'**
  String get bookerProfile;

  /// No description provided for @online.
  ///
  /// In fr, this message translates to:
  /// **'En ligne'**
  String get online;

  /// No description provided for @free.
  ///
  /// In fr, this message translates to:
  /// **'Gratuit'**
  String get free;

  /// No description provided for @viewAllSlots.
  ///
  /// In fr, this message translates to:
  /// **'Voir tous les créneaux'**
  String get viewAllSlots;

  /// No description provided for @viewAllReviews.
  ///
  /// In fr, this message translates to:
  /// **'Voir tous les avis'**
  String get viewAllReviews;

  /// No description provided for @book.
  ///
  /// In fr, this message translates to:
  /// **'Réserver'**
  String get book;

  /// No description provided for @noResults.
  ///
  /// In fr, this message translates to:
  /// **'Aucun résultat'**
  String get noResults;

  /// No description provided for @upcoming.
  ///
  /// In fr, this message translates to:
  /// **'À venir'**
  String get upcoming;

  /// No description provided for @past.
  ///
  /// In fr, this message translates to:
  /// **'Passées'**
  String get past;

  /// No description provided for @cancel.
  ///
  /// In fr, this message translates to:
  /// **'Annuler'**
  String get cancel;

  /// No description provided for @rebook.
  ///
  /// In fr, this message translates to:
  /// **'Re-réserver'**
  String get rebook;

  /// No description provided for @nearby.
  ///
  /// In fr, this message translates to:
  /// **'À proximité'**
  String get nearby;

  /// No description provided for @featured.
  ///
  /// In fr, this message translates to:
  /// **'En vedette'**
  String get featured;

  /// No description provided for @confirmAndPay.
  ///
  /// In fr, this message translates to:
  /// **'Confirmer & Payer'**
  String get confirmAndPay;

  /// No description provided for @confirm.
  ///
  /// In fr, this message translates to:
  /// **'Confirmer'**
  String get confirm;

  /// No description provided for @edit.
  ///
  /// In fr, this message translates to:
  /// **'Modifier'**
  String get edit;

  /// No description provided for @bookingConfirmed.
  ///
  /// In fr, this message translates to:
  /// **'Réservation confirmée !'**
  String get bookingConfirmed;

  /// No description provided for @viewMyReservations.
  ///
  /// In fr, this message translates to:
  /// **'Voir mes réservations'**
  String get viewMyReservations;

  /// No description provided for @backToHome.
  ///
  /// In fr, this message translates to:
  /// **'Retour à l\'accueil'**
  String get backToHome;

  /// No description provided for @thankYouForReview.
  ///
  /// In fr, this message translates to:
  /// **'Merci pour votre avis !'**
  String get thankYouForReview;

  /// No description provided for @payNow.
  ///
  /// In fr, this message translates to:
  /// **'Payer maintenant'**
  String get payNow;

  /// No description provided for @validationInProgress.
  ///
  /// In fr, this message translates to:
  /// **'Validation en cours...'**
  String get validationInProgress;

  /// No description provided for @notifications.
  ///
  /// In fr, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @markAllAsRead.
  ///
  /// In fr, this message translates to:
  /// **'Tout marquer comme lu'**
  String get markAllAsRead;

  /// No description provided for @email.
  ///
  /// In fr, this message translates to:
  /// **'E-mail'**
  String get email;

  /// No description provided for @password.
  ///
  /// In fr, this message translates to:
  /// **'Mot de passe'**
  String get password;

  /// No description provided for @fullName.
  ///
  /// In fr, this message translates to:
  /// **'Nom complet'**
  String get fullName;

  /// No description provided for @phoneNumber.
  ///
  /// In fr, this message translates to:
  /// **'Numéro de téléphone'**
  String get phoneNumber;

  /// No description provided for @error.
  ///
  /// In fr, this message translates to:
  /// **'Erreur'**
  String get error;

  /// No description provided for @retry.
  ///
  /// In fr, this message translates to:
  /// **'Réessayer'**
  String get retry;

  /// No description provided for @save.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer'**
  String get save;

  /// No description provided for @delete.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer'**
  String get delete;

  /// No description provided for @close.
  ///
  /// In fr, this message translates to:
  /// **'Fermer'**
  String get close;

  /// No description provided for @search.
  ///
  /// In fr, this message translates to:
  /// **'Rechercher'**
  String get search;

  /// Placeholder de la barre de recherche
  ///
  /// In fr, this message translates to:
  /// **'Rechercher…'**
  String get searchHint;

  /// No description provided for @loading.
  ///
  /// In fr, this message translates to:
  /// **'Chargement...'**
  String get loading;

  /// No description provided for @noData.
  ///
  /// In fr, this message translates to:
  /// **'Aucune donnée'**
  String get noData;

  /// Format d'affichage des prix en FCFA
  ///
  /// In fr, this message translates to:
  /// **'{amount} FCFA'**
  String priceFormat(String amount);

  /// No description provided for @registerTitle.
  ///
  /// In fr, this message translates to:
  /// **'Créer un compte'**
  String get registerTitle;

  /// No description provided for @registerSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Rejoignez BookMe et commencez à réserver ou créer des sessions'**
  String get registerSubtitle;

  /// No description provided for @firstName.
  ///
  /// In fr, this message translates to:
  /// **'Prénom'**
  String get firstName;

  /// No description provided for @lastName.
  ///
  /// In fr, this message translates to:
  /// **'Nom'**
  String get lastName;

  /// No description provided for @confirmPassword.
  ///
  /// In fr, this message translates to:
  /// **'Confirmer le mot de passe'**
  String get confirmPassword;

  /// No description provided for @createAccount.
  ///
  /// In fr, this message translates to:
  /// **'Créer un compte'**
  String get createAccount;

  /// No description provided for @alreadyHaveAccount.
  ///
  /// In fr, this message translates to:
  /// **'Déjà un compte ?'**
  String get alreadyHaveAccount;

  /// No description provided for @signInLink.
  ///
  /// In fr, this message translates to:
  /// **'Se connecter'**
  String get signInLink;

  /// No description provided for @continueWithGoogle.
  ///
  /// In fr, this message translates to:
  /// **'Continuer avec Google'**
  String get continueWithGoogle;

  /// No description provided for @orSeparator.
  ///
  /// In fr, this message translates to:
  /// **'ou'**
  String get orSeparator;

  /// No description provided for @passwordHint.
  ///
  /// In fr, this message translates to:
  /// **'8 caractères min., 1 majuscule, 1 chiffre'**
  String get passwordHint;

  /// No description provided for @emailAlreadyUsed.
  ///
  /// In fr, this message translates to:
  /// **'Cet e-mail est déjà utilisé'**
  String get emailAlreadyUsed;

  /// No description provided for @registrationSuccess.
  ///
  /// In fr, this message translates to:
  /// **'Compte créé avec succès !'**
  String get registrationSuccess;

  /// No description provided for @loginTitle.
  ///
  /// In fr, this message translates to:
  /// **'Bon retour !'**
  String get loginTitle;

  /// No description provided for @loginSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Connectez-vous pour accéder à votre espace'**
  String get loginSubtitle;

  /// No description provided for @signIn.
  ///
  /// In fr, this message translates to:
  /// **'Se connecter'**
  String get signIn;

  /// No description provided for @noAccount.
  ///
  /// In fr, this message translates to:
  /// **'Pas de compte ?'**
  String get noAccount;

  /// No description provided for @signUpLink.
  ///
  /// In fr, this message translates to:
  /// **'S\'inscrire'**
  String get signUpLink;

  /// No description provided for @forgotPasswordLink.
  ///
  /// In fr, this message translates to:
  /// **'Mot de passe oublié ?'**
  String get forgotPasswordLink;

  /// No description provided for @invalidCredentials.
  ///
  /// In fr, this message translates to:
  /// **'E-mail ou mot de passe incorrect'**
  String get invalidCredentials;

  /// No description provided for @loginSuccess.
  ///
  /// In fr, this message translates to:
  /// **'Connexion réussie !'**
  String get loginSuccess;

  /// No description provided for @forgotPasswordTitle.
  ///
  /// In fr, this message translates to:
  /// **'Mot de passe oublié'**
  String get forgotPasswordTitle;

  /// No description provided for @forgotPasswordSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Entrez votre e-mail pour recevoir un lien de réinitialisation'**
  String get forgotPasswordSubtitle;

  /// No description provided for @sendResetLink.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer le lien'**
  String get sendResetLink;

  /// No description provided for @resetLinkSent.
  ///
  /// In fr, this message translates to:
  /// **'Lien envoyé !'**
  String get resetLinkSent;

  /// No description provided for @resetLinkSentDesc.
  ///
  /// In fr, this message translates to:
  /// **'Vérifiez votre boîte e-mail pour réinitialiser votre mot de passe'**
  String get resetLinkSentDesc;

  /// No description provided for @backToLogin.
  ///
  /// In fr, this message translates to:
  /// **'Retour à la connexion'**
  String get backToLogin;

  /// No description provided for @emailVerificationTitle.
  ///
  /// In fr, this message translates to:
  /// **'Vérifiez votre e-mail'**
  String get emailVerificationTitle;

  /// No description provided for @emailVerificationDesc.
  ///
  /// In fr, this message translates to:
  /// **'Un e-mail de vérification a été envoyé à votre adresse. Cliquez sur le lien pour activer votre compte.'**
  String get emailVerificationDesc;

  /// No description provided for @resendEmail.
  ///
  /// In fr, this message translates to:
  /// **'Renvoyer l\'e-mail'**
  String get resendEmail;

  /// No description provided for @emailVerified.
  ///
  /// In fr, this message translates to:
  /// **'E-mail vérifié !'**
  String get emailVerified;

  /// No description provided for @verifyEmail.
  ///
  /// In fr, this message translates to:
  /// **'Vérifier'**
  String get verifyEmail;

  /// No description provided for @passwordWeak.
  ///
  /// In fr, this message translates to:
  /// **'Faible'**
  String get passwordWeak;

  /// No description provided for @passwordMedium.
  ///
  /// In fr, this message translates to:
  /// **'Moyen'**
  String get passwordMedium;

  /// No description provided for @passwordStrong.
  ///
  /// In fr, this message translates to:
  /// **'Fort'**
  String get passwordStrong;

  /// No description provided for @signOut.
  ///
  /// In fr, this message translates to:
  /// **'Déconnexion'**
  String get signOut;

  /// No description provided for @signOutConfirmTitle.
  ///
  /// In fr, this message translates to:
  /// **'Se déconnecter ?'**
  String get signOutConfirmTitle;

  /// No description provided for @signOutConfirmDesc.
  ///
  /// In fr, this message translates to:
  /// **'Vous devrez vous reconnecter pour accéder à votre compte'**
  String get signOutConfirmDesc;

  /// No description provided for @signOutConfirmYes.
  ///
  /// In fr, this message translates to:
  /// **'Se déconnecter'**
  String get signOutConfirmYes;

  /// No description provided for @signOutConfirmNo.
  ///
  /// In fr, this message translates to:
  /// **'Annuler'**
  String get signOutConfirmNo;

  /// No description provided for @emailRequired.
  ///
  /// In fr, this message translates to:
  /// **'L\'e-mail est requis'**
  String get emailRequired;

  /// No description provided for @passwordRequired.
  ///
  /// In fr, this message translates to:
  /// **'Le mot de passe est requis'**
  String get passwordRequired;

  /// No description provided for @firstNameRequired.
  ///
  /// In fr, this message translates to:
  /// **'Le prénom est requis'**
  String get firstNameRequired;

  /// No description provided for @lastNameRequired.
  ///
  /// In fr, this message translates to:
  /// **'Le nom est requis'**
  String get lastNameRequired;

  /// No description provided for @passwordTooShort.
  ///
  /// In fr, this message translates to:
  /// **'8 caractères minimum'**
  String get passwordTooShort;

  /// No description provided for @passwordNoUppercase.
  ///
  /// In fr, this message translates to:
  /// **'Une majuscule requise'**
  String get passwordNoUppercase;

  /// No description provided for @passwordNoDigit.
  ///
  /// In fr, this message translates to:
  /// **'Un chiffre requis'**
  String get passwordNoDigit;

  /// No description provided for @passwordMismatch.
  ///
  /// In fr, this message translates to:
  /// **'Les mots de passe ne correspondent pas'**
  String get passwordMismatch;

  /// No description provided for @roleSelectionTitle.
  ///
  /// In fr, this message translates to:
  /// **'Bienvenue !'**
  String get roleSelectionTitle;

  /// No description provided for @roleSelectionSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Comment souhaitez-vous utiliser BookMe ?'**
  String get roleSelectionSubtitle;

  /// No description provided for @roleCreatorDescription.
  ///
  /// In fr, this message translates to:
  /// **'Proposez vos services et gérez vos réservations'**
  String get roleCreatorDescription;

  /// No description provided for @roleBookerDescription.
  ///
  /// In fr, this message translates to:
  /// **'Découvrez et réservez des services près de vous'**
  String get roleBookerDescription;

  /// No description provided for @roleContinue.
  ///
  /// In fr, this message translates to:
  /// **'Continuer'**
  String get roleContinue;

  /// No description provided for @roleSwitcherCurrentMode.
  ///
  /// In fr, this message translates to:
  /// **'Mode actuel'**
  String get roleSwitcherCurrentMode;

  /// No description provided for @roleSwitcherSwitch.
  ///
  /// In fr, this message translates to:
  /// **'Changer d\'espace'**
  String get roleSwitcherSwitch;

  /// No description provided for @roleCreator.
  ///
  /// In fr, this message translates to:
  /// **'Créateur'**
  String get roleCreator;

  /// No description provided for @roleBooker.
  ///
  /// In fr, this message translates to:
  /// **'Réservant'**
  String get roleBooker;

  /// No description provided for @sessionCreateTitle.
  ///
  /// In fr, this message translates to:
  /// **'Créer une session'**
  String get sessionCreateTitle;

  /// No description provided for @stepInfos.
  ///
  /// In fr, this message translates to:
  /// **'Infos'**
  String get stepInfos;

  /// No description provided for @stepServices.
  ///
  /// In fr, this message translates to:
  /// **'Services'**
  String get stepServices;

  /// No description provided for @stepSchedule.
  ///
  /// In fr, this message translates to:
  /// **'Créneaux'**
  String get stepSchedule;

  /// No description provided for @stepConfig.
  ///
  /// In fr, this message translates to:
  /// **'Config'**
  String get stepConfig;

  /// No description provided for @stepSummary.
  ///
  /// In fr, this message translates to:
  /// **'Résumé'**
  String get stepSummary;

  /// No description provided for @back.
  ///
  /// In fr, this message translates to:
  /// **'Retour'**
  String get back;

  /// No description provided for @sessionNameLabel.
  ///
  /// In fr, this message translates to:
  /// **'Nom de la session'**
  String get sessionNameLabel;

  /// No description provided for @sessionNameHint.
  ///
  /// In fr, this message translates to:
  /// **'Ex: Consultation générale'**
  String get sessionNameHint;

  /// No description provided for @sessionNameRequired.
  ///
  /// In fr, this message translates to:
  /// **'Le nom est requis'**
  String get sessionNameRequired;

  /// No description provided for @sessionDescLabel.
  ///
  /// In fr, this message translates to:
  /// **'Description détaillée'**
  String get sessionDescLabel;

  /// No description provided for @sessionDescHint.
  ///
  /// In fr, this message translates to:
  /// **'Décrivez votre session...'**
  String get sessionDescHint;

  /// No description provided for @sessionDescRequired.
  ///
  /// In fr, this message translates to:
  /// **'La description est requise'**
  String get sessionDescRequired;

  /// No description provided for @sessionCoverImage.
  ///
  /// In fr, this message translates to:
  /// **'Image de couverture'**
  String get sessionCoverImage;

  /// No description provided for @sessionCoverImageHint.
  ///
  /// In fr, this message translates to:
  /// **'Appuyez pour ajouter une image'**
  String get sessionCoverImageHint;

  /// No description provided for @sessionSectorLabel.
  ///
  /// In fr, this message translates to:
  /// **'Secteur d\'activité'**
  String get sessionSectorLabel;

  /// No description provided for @sessionSectorChangeTitle.
  ///
  /// In fr, this message translates to:
  /// **'Changer de secteur ?'**
  String get sessionSectorChangeTitle;

  /// No description provided for @sessionSectorChangeDesc.
  ///
  /// In fr, this message translates to:
  /// **'Les données des étapes Services et Créneaux seront réinitialisées.'**
  String get sessionSectorChangeDesc;

  /// No description provided for @charCounter.
  ///
  /// In fr, this message translates to:
  /// **'{current}/{max}'**
  String charCounter(String current, String max);

  /// No description provided for @serviceNameLabel.
  ///
  /// In fr, this message translates to:
  /// **'Nom du service'**
  String get serviceNameLabel;

  /// No description provided for @serviceNameHint.
  ///
  /// In fr, this message translates to:
  /// **'Ex: Service standard'**
  String get serviceNameHint;

  /// No description provided for @serviceDescLabel.
  ///
  /// In fr, this message translates to:
  /// **'Description'**
  String get serviceDescLabel;

  /// No description provided for @serviceDescHint.
  ///
  /// In fr, this message translates to:
  /// **'Décrivez le service...'**
  String get serviceDescHint;

  /// No description provided for @serviceNameRequired.
  ///
  /// In fr, this message translates to:
  /// **'Le nom du service est requis'**
  String get serviceNameRequired;

  /// No description provided for @serviceAtLeastOne.
  ///
  /// In fr, this message translates to:
  /// **'Ajoutez au moins un service'**
  String get serviceAtLeastOne;

  /// No description provided for @serviceCount.
  ///
  /// In fr, this message translates to:
  /// **'{count} service(s)'**
  String serviceCount(String count);

  /// No description provided for @editService.
  ///
  /// In fr, this message translates to:
  /// **'Modifier le service'**
  String get editService;

  /// No description provided for @deleteService.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer le service'**
  String get deleteService;

  /// No description provided for @deleteServiceConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer ce service ?'**
  String get deleteServiceConfirm;

  /// No description provided for @scheduleTitle.
  ///
  /// In fr, this message translates to:
  /// **'Disponibilités'**
  String get scheduleTitle;

  /// No description provided for @scheduleDays.
  ///
  /// In fr, this message translates to:
  /// **'Jours d\'ouverture'**
  String get scheduleDays;

  /// No description provided for @scheduleStartTime.
  ///
  /// In fr, this message translates to:
  /// **'Début'**
  String get scheduleStartTime;

  /// No description provided for @scheduleEndTime.
  ///
  /// In fr, this message translates to:
  /// **'Fin'**
  String get scheduleEndTime;

  /// No description provided for @scheduleSlotDuration.
  ///
  /// In fr, this message translates to:
  /// **'Durée du créneau'**
  String get scheduleSlotDuration;

  /// No description provided for @schedulePreview.
  ///
  /// In fr, this message translates to:
  /// **'Aperçu des créneaux'**
  String get schedulePreview;

  /// No description provided for @scheduleNoSlots.
  ///
  /// In fr, this message translates to:
  /// **'Aucun créneau généré'**
  String get scheduleNoSlots;

  /// No description provided for @scheduleSlotsCount.
  ///
  /// In fr, this message translates to:
  /// **'{count} créneau(x)'**
  String scheduleSlotsCount(String count);

  /// No description provided for @scheduleDateRange.
  ///
  /// In fr, this message translates to:
  /// **'Plage de dates'**
  String get scheduleDateRange;

  /// No description provided for @scheduleDateRangeStart.
  ///
  /// In fr, this message translates to:
  /// **'Date d\'arrivée'**
  String get scheduleDateRangeStart;

  /// No description provided for @scheduleDateRangeEnd.
  ///
  /// In fr, this message translates to:
  /// **'Date de départ'**
  String get scheduleDateRangeEnd;

  /// No description provided for @scheduleLargePlages.
  ///
  /// In fr, this message translates to:
  /// **'Plages horaires'**
  String get scheduleLargePlages;

  /// No description provided for @scheduleMorning.
  ///
  /// In fr, this message translates to:
  /// **'Matin (8h-12h)'**
  String get scheduleMorning;

  /// No description provided for @scheduleAfternoon.
  ///
  /// In fr, this message translates to:
  /// **'Après-midi (13h-18h)'**
  String get scheduleAfternoon;

  /// No description provided for @scheduleFullDay.
  ///
  /// In fr, this message translates to:
  /// **'Journée (8h-18h)'**
  String get scheduleFullDay;

  /// No description provided for @scheduleSpecificDates.
  ///
  /// In fr, this message translates to:
  /// **'Dates spécifiques'**
  String get scheduleSpecificDates;

  /// No description provided for @scheduleAddDate.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter une date'**
  String get scheduleAddDate;

  /// No description provided for @scheduleRecurrence.
  ///
  /// In fr, this message translates to:
  /// **'Session récurrente'**
  String get scheduleRecurrence;

  /// No description provided for @scheduleRecurrenceWeeks.
  ///
  /// In fr, this message translates to:
  /// **'Horizon (semaines)'**
  String get scheduleRecurrenceWeeks;

  /// No description provided for @scheduleRecurrence4w.
  ///
  /// In fr, this message translates to:
  /// **'4 semaines'**
  String get scheduleRecurrence4w;

  /// No description provided for @scheduleRecurrence8w.
  ///
  /// In fr, this message translates to:
  /// **'8 semaines'**
  String get scheduleRecurrence8w;

  /// No description provided for @scheduleRecurrence12w.
  ///
  /// In fr, this message translates to:
  /// **'12 semaines'**
  String get scheduleRecurrence12w;

  /// No description provided for @schedulePauseBetween.
  ///
  /// In fr, this message translates to:
  /// **'Pause entre RDV (min)'**
  String get schedulePauseBetween;

  /// No description provided for @configCapacity.
  ///
  /// In fr, this message translates to:
  /// **'Capacité par créneau'**
  String get configCapacity;

  /// No description provided for @configCapacityHint.
  ///
  /// In fr, this message translates to:
  /// **'1'**
  String get configCapacityHint;

  /// No description provided for @configCapacityForced.
  ///
  /// In fr, this message translates to:
  /// **'Capacité fixée à {count}'**
  String configCapacityForced(String count);

  /// No description provided for @configReservationType.
  ///
  /// In fr, this message translates to:
  /// **'Type de réservation'**
  String get configReservationType;

  /// No description provided for @configPresentiel.
  ///
  /// In fr, this message translates to:
  /// **'Présentiel'**
  String get configPresentiel;

  /// No description provided for @configOnline.
  ///
  /// In fr, this message translates to:
  /// **'En ligne'**
  String get configOnline;

  /// No description provided for @configHybrid.
  ///
  /// In fr, this message translates to:
  /// **'Hybride'**
  String get configHybrid;

  /// No description provided for @configVisioLink.
  ///
  /// In fr, this message translates to:
  /// **'Lien visioconférence'**
  String get configVisioLink;

  /// No description provided for @configVisioLinkHint.
  ///
  /// In fr, this message translates to:
  /// **'https://...'**
  String get configVisioLinkHint;

  /// No description provided for @configCancellationPolicy.
  ///
  /// In fr, this message translates to:
  /// **'Politique d\'annulation'**
  String get configCancellationPolicy;

  /// No description provided for @configCancellation24h.
  ///
  /// In fr, this message translates to:
  /// **'24 heures'**
  String get configCancellation24h;

  /// No description provided for @configCancellation48h.
  ///
  /// In fr, this message translates to:
  /// **'48 heures'**
  String get configCancellation48h;

  /// No description provided for @configCancellation72h.
  ///
  /// In fr, this message translates to:
  /// **'72 heures'**
  String get configCancellation72h;

  /// No description provided for @configCancellationCustom.
  ///
  /// In fr, this message translates to:
  /// **'Personnalisé'**
  String get configCancellationCustom;

  /// No description provided for @configConfirmationMode.
  ///
  /// In fr, this message translates to:
  /// **'Mode de confirmation'**
  String get configConfirmationMode;

  /// No description provided for @configConfirmationInstant.
  ///
  /// In fr, this message translates to:
  /// **'Confirmation instantanée'**
  String get configConfirmationInstant;

  /// No description provided for @configConfirmationManual.
  ///
  /// In fr, this message translates to:
  /// **'Validation manuelle'**
  String get configConfirmationManual;

  /// No description provided for @configVisibility.
  ///
  /// In fr, this message translates to:
  /// **'Visibilité'**
  String get configVisibility;

  /// No description provided for @configVisibilityPublic.
  ///
  /// In fr, this message translates to:
  /// **'Publique'**
  String get configVisibilityPublic;

  /// No description provided for @configVisibilityPublicDesc.
  ///
  /// In fr, this message translates to:
  /// **'Visible dans l\'exploration et le moteur de recherche'**
  String get configVisibilityPublicDesc;

  /// No description provided for @configVisibilityPrivate.
  ///
  /// In fr, this message translates to:
  /// **'Privée'**
  String get configVisibilityPrivate;

  /// No description provided for @configVisibilityPrivateDesc.
  ///
  /// In fr, this message translates to:
  /// **'Accessible uniquement via le lien direct'**
  String get configVisibilityPrivateDesc;

  /// No description provided for @summaryTitle.
  ///
  /// In fr, this message translates to:
  /// **'Récapitulatif'**
  String get summaryTitle;

  /// No description provided for @summaryInfoSection.
  ///
  /// In fr, this message translates to:
  /// **'Informations générales'**
  String get summaryInfoSection;

  /// No description provided for @summaryServicesSection.
  ///
  /// In fr, this message translates to:
  /// **'Services'**
  String get summaryServicesSection;

  /// No description provided for @summaryScheduleSection.
  ///
  /// In fr, this message translates to:
  /// **'Créneaux & Horaires'**
  String get summaryScheduleSection;

  /// No description provided for @summaryConfigSection.
  ///
  /// In fr, this message translates to:
  /// **'Configuration'**
  String get summaryConfigSection;

  /// No description provided for @summaryModify.
  ///
  /// In fr, this message translates to:
  /// **'Modifier'**
  String get summaryModify;

  /// No description provided for @summaryPublish.
  ///
  /// In fr, this message translates to:
  /// **'Publier la session'**
  String get summaryPublish;

  /// No description provided for @summaryPublishing.
  ///
  /// In fr, this message translates to:
  /// **'Publication en cours...'**
  String get summaryPublishing;

  /// No description provided for @summarySector.
  ///
  /// In fr, this message translates to:
  /// **'Secteur'**
  String get summarySector;

  /// No description provided for @summaryNoCoverImage.
  ///
  /// In fr, this message translates to:
  /// **'Aucune image'**
  String get summaryNoCoverImage;

  /// No description provided for @summaryScheduleWeekly.
  ///
  /// In fr, this message translates to:
  /// **'Hebdomadaire'**
  String get summaryScheduleWeekly;

  /// No description provided for @summaryScheduleContinuous.
  ///
  /// In fr, this message translates to:
  /// **'Continu (nuitées)'**
  String get summaryScheduleContinuous;

  /// No description provided for @summaryScheduleLargePlages.
  ///
  /// In fr, this message translates to:
  /// **'Plages larges'**
  String get summaryScheduleLargePlages;

  /// No description provided for @summaryScheduleSpecificDates.
  ///
  /// In fr, this message translates to:
  /// **'Dates spécifiques'**
  String get summaryScheduleSpecificDates;

  /// No description provided for @summaryOpenDays.
  ///
  /// In fr, this message translates to:
  /// **'{count} jour(s) actif(s)'**
  String summaryOpenDays(String count);

  /// No description provided for @summaryDateFrom.
  ///
  /// In fr, this message translates to:
  /// **'Du {start} au {end}'**
  String summaryDateFrom(String start, String end);

  /// No description provided for @summarySpecificDatesCount.
  ///
  /// In fr, this message translates to:
  /// **'{count} date(s)'**
  String summarySpecificDatesCount(String count);

  /// No description provided for @summaryRecurrenceInfo.
  ///
  /// In fr, this message translates to:
  /// **'Récurrence : {weeks} sem.'**
  String summaryRecurrenceInfo(String weeks);

  /// No description provided for @summaryPauseBetween.
  ///
  /// In fr, this message translates to:
  /// **'Pause : {minutes} min'**
  String summaryPauseBetween(String minutes);

  /// No description provided for @summaryCapacity.
  ///
  /// In fr, this message translates to:
  /// **'Capacité / créneau'**
  String get summaryCapacity;

  /// No description provided for @summaryReservationType.
  ///
  /// In fr, this message translates to:
  /// **'Type de réservation'**
  String get summaryReservationType;

  /// No description provided for @summaryCancellation.
  ///
  /// In fr, this message translates to:
  /// **'Annulation'**
  String get summaryCancellation;

  /// No description provided for @summaryCancellationHours.
  ///
  /// In fr, this message translates to:
  /// **'{hours}h avant'**
  String summaryCancellationHours(String hours);

  /// No description provided for @summaryConfirmation.
  ///
  /// In fr, this message translates to:
  /// **'Confirmation'**
  String get summaryConfirmation;

  /// No description provided for @summaryVisibility.
  ///
  /// In fr, this message translates to:
  /// **'Visibilité'**
  String get summaryVisibility;

  /// No description provided for @publishedTitle.
  ///
  /// In fr, this message translates to:
  /// **'Session publiée !'**
  String get publishedTitle;

  /// No description provided for @publishedDesc.
  ///
  /// In fr, this message translates to:
  /// **'Votre session est maintenant disponible'**
  String get publishedDesc;

  /// No description provided for @publishedLink.
  ///
  /// In fr, this message translates to:
  /// **'Lien de votre session'**
  String get publishedLink;

  /// No description provided for @publishedQrCode.
  ///
  /// In fr, this message translates to:
  /// **'QR Code'**
  String get publishedQrCode;

  /// No description provided for @publishedShare.
  ///
  /// In fr, this message translates to:
  /// **'Partager'**
  String get publishedShare;

  /// No description provided for @publishedViewSessions.
  ///
  /// In fr, this message translates to:
  /// **'Voir mes sessions'**
  String get publishedViewSessions;

  /// No description provided for @businessProfileTitle.
  ///
  /// In fr, this message translates to:
  /// **'Profil Business'**
  String get businessProfileTitle;

  /// No description provided for @businessName.
  ///
  /// In fr, this message translates to:
  /// **'Nom du business'**
  String get businessName;

  /// No description provided for @businessNameHint.
  ///
  /// In fr, this message translates to:
  /// **'Ex : Studio Beauté Aya'**
  String get businessNameHint;

  /// No description provided for @businessDescription.
  ///
  /// In fr, this message translates to:
  /// **'Description'**
  String get businessDescription;

  /// No description provided for @businessDescriptionHint.
  ///
  /// In fr, this message translates to:
  /// **'Décrivez votre activité en quelques mots...'**
  String get businessDescriptionHint;

  /// No description provided for @sectorSelection.
  ///
  /// In fr, this message translates to:
  /// **'Secteur d\'activité'**
  String get sectorSelection;

  /// No description provided for @physicalAddress.
  ///
  /// In fr, this message translates to:
  /// **'Adresse physique'**
  String get physicalAddress;

  /// No description provided for @physicalAddressHint.
  ///
  /// In fr, this message translates to:
  /// **'Ex : 123 Rue de Cocody, Abidjan'**
  String get physicalAddressHint;

  /// No description provided for @visioLink.
  ///
  /// In fr, this message translates to:
  /// **'Lien visioconférence'**
  String get visioLink;

  /// No description provided for @visioLinkHint.
  ///
  /// In fr, this message translates to:
  /// **'Ex : https://meet.google.com/xxx'**
  String get visioLinkHint;

  /// No description provided for @createMyProfile.
  ///
  /// In fr, this message translates to:
  /// **'Créer mon profil'**
  String get createMyProfile;

  /// No description provided for @optionalLabel.
  ///
  /// In fr, this message translates to:
  /// **'Optionnel'**
  String get optionalLabel;

  /// No description provided for @requiredFields.
  ///
  /// In fr, this message translates to:
  /// **'Champs obligatoires'**
  String get requiredFields;

  /// No description provided for @addressOrVisioRequired.
  ///
  /// In fr, this message translates to:
  /// **'Veuillez renseigner une adresse ou un lien visio'**
  String get addressOrVisioRequired;

  /// No description provided for @sectorHotellerie.
  ///
  /// In fr, this message translates to:
  /// **'Hôtellerie'**
  String get sectorHotellerie;

  /// No description provided for @sectorRestauration.
  ///
  /// In fr, this message translates to:
  /// **'Restauration'**
  String get sectorRestauration;

  /// No description provided for @sectorMedical.
  ///
  /// In fr, this message translates to:
  /// **'Médical'**
  String get sectorMedical;

  /// No description provided for @sectorBeaute.
  ///
  /// In fr, this message translates to:
  /// **'Beauté & Bien-être'**
  String get sectorBeaute;

  /// No description provided for @sectorSport.
  ///
  /// In fr, this message translates to:
  /// **'Sport & Fitness'**
  String get sectorSport;

  /// No description provided for @sectorFormation.
  ///
  /// In fr, this message translates to:
  /// **'Formation'**
  String get sectorFormation;

  /// No description provided for @sectorConseil.
  ///
  /// In fr, this message translates to:
  /// **'Conseil'**
  String get sectorConseil;

  /// No description provided for @sectorDomicile.
  ///
  /// In fr, this message translates to:
  /// **'Services à domicile'**
  String get sectorDomicile;

  /// No description provided for @sectorServicesDomicile.
  ///
  /// In fr, this message translates to:
  /// **'Services à domicile'**
  String get sectorServicesDomicile;

  /// No description provided for @sectorTourisme.
  ///
  /// In fr, this message translates to:
  /// **'Tourisme & Loisirs'**
  String get sectorTourisme;

  /// No description provided for @sectorHotellerieServiceName.
  ///
  /// In fr, this message translates to:
  /// **'Nom du type de chambre'**
  String get sectorHotellerieServiceName;

  /// No description provided for @sectorHotellerieServiceNameHint.
  ///
  /// In fr, this message translates to:
  /// **'Ex: Suite Deluxe vue mer'**
  String get sectorHotellerieServiceNameHint;

  /// No description provided for @sectorHotellerieServiceDesc.
  ///
  /// In fr, this message translates to:
  /// **'Description de la chambre'**
  String get sectorHotellerieServiceDesc;

  /// No description provided for @sectorHotellerieServiceDescHint.
  ///
  /// In fr, this message translates to:
  /// **'Lit king-size, balcon, minibar...'**
  String get sectorHotellerieServiceDescHint;

  /// No description provided for @sectorHotellerieRoomType.
  ///
  /// In fr, this message translates to:
  /// **'Type de chambre'**
  String get sectorHotellerieRoomType;

  /// No description provided for @sectorHotellerieRoomTypeHint.
  ///
  /// In fr, this message translates to:
  /// **'Ex: Standard, Supérieure, Suite'**
  String get sectorHotellerieRoomTypeHint;

  /// No description provided for @sectorHotellerieCapacityPerRoom.
  ///
  /// In fr, this message translates to:
  /// **'Capacité par chambre'**
  String get sectorHotellerieCapacityPerRoom;

  /// No description provided for @sectorHotellerieCapacityPerRoomHint.
  ///
  /// In fr, this message translates to:
  /// **'Ex: 2'**
  String get sectorHotellerieCapacityPerRoomHint;

  /// No description provided for @sectorHotelleriePricePerNight.
  ///
  /// In fr, this message translates to:
  /// **'Tarif par nuitée (FCFA)'**
  String get sectorHotelleriePricePerNight;

  /// No description provided for @sectorHotelleriePricePerNightHint.
  ///
  /// In fr, this message translates to:
  /// **'Ex: 25000'**
  String get sectorHotelleriePricePerNightHint;

  /// No description provided for @sectorRestaurationServiceName.
  ///
  /// In fr, this message translates to:
  /// **'Nom du service'**
  String get sectorRestaurationServiceName;

  /// No description provided for @sectorRestaurationServiceNameHint.
  ///
  /// In fr, this message translates to:
  /// **'Ex: Menu dégustation 5 plats'**
  String get sectorRestaurationServiceNameHint;

  /// No description provided for @sectorRestaurationServiceDesc.
  ///
  /// In fr, this message translates to:
  /// **'Description du menu'**
  String get sectorRestaurationServiceDesc;

  /// No description provided for @sectorRestaurationServiceDescHint.
  ///
  /// In fr, this message translates to:
  /// **'Entrée, plat, fromage, dessert, mignardises'**
  String get sectorRestaurationServiceDescHint;

  /// No description provided for @sectorRestaurationCovers.
  ///
  /// In fr, this message translates to:
  /// **'Nombre de couverts'**
  String get sectorRestaurationCovers;

  /// No description provided for @sectorRestaurationCoversHint.
  ///
  /// In fr, this message translates to:
  /// **'Ex: 4'**
  String get sectorRestaurationCoversHint;

  /// No description provided for @sectorRestaurationMenu.
  ///
  /// In fr, this message translates to:
  /// **'Menu associé'**
  String get sectorRestaurationMenu;

  /// No description provided for @sectorRestaurationMenuHint.
  ///
  /// In fr, this message translates to:
  /// **'Détail du menu proposé'**
  String get sectorRestaurationMenuHint;

  /// No description provided for @sectorRestaurationPricePerPerson.
  ///
  /// In fr, this message translates to:
  /// **'Prix par personne (FCFA)'**
  String get sectorRestaurationPricePerPerson;

  /// No description provided for @sectorRestaurationPricePerPersonHint.
  ///
  /// In fr, this message translates to:
  /// **'Ex: 15000'**
  String get sectorRestaurationPricePerPersonHint;

  /// No description provided for @sectorMedicalServiceName.
  ///
  /// In fr, this message translates to:
  /// **'Nom de la consultation'**
  String get sectorMedicalServiceName;

  /// No description provided for @sectorMedicalServiceNameHint.
  ///
  /// In fr, this message translates to:
  /// **'Ex: Consultation généraliste'**
  String get sectorMedicalServiceNameHint;

  /// No description provided for @sectorMedicalServiceDesc.
  ///
  /// In fr, this message translates to:
  /// **'Détails de la consultation'**
  String get sectorMedicalServiceDesc;

  /// No description provided for @sectorMedicalServiceDescHint.
  ///
  /// In fr, this message translates to:
  /// **'Bilan de santé complet avec prise de sang'**
  String get sectorMedicalServiceDescHint;

  /// No description provided for @sectorMedicalConsultationType.
  ///
  /// In fr, this message translates to:
  /// **'Type de consultation'**
  String get sectorMedicalConsultationType;

  /// No description provided for @sectorMedicalConsultationTypeHint.
  ///
  /// In fr, this message translates to:
  /// **'Sélectionnez le type'**
  String get sectorMedicalConsultationTypeHint;

  /// No description provided for @sectorMedicalTypeGeneral.
  ///
  /// In fr, this message translates to:
  /// **'Généraliste'**
  String get sectorMedicalTypeGeneral;

  /// No description provided for @sectorMedicalTypeSpecialist.
  ///
  /// In fr, this message translates to:
  /// **'Spécialiste'**
  String get sectorMedicalTypeSpecialist;

  /// No description provided for @sectorMedicalTypeTeleconsultation.
  ///
  /// In fr, this message translates to:
  /// **'Téléconsultation'**
  String get sectorMedicalTypeTeleconsultation;

  /// No description provided for @sectorMedicalTypeFollowUp.
  ///
  /// In fr, this message translates to:
  /// **'Suivi'**
  String get sectorMedicalTypeFollowUp;

  /// No description provided for @sectorMedicalDuration.
  ///
  /// In fr, this message translates to:
  /// **'Durée de la consultation'**
  String get sectorMedicalDuration;

  /// No description provided for @sectorMedicalDurationHint.
  ///
  /// In fr, this message translates to:
  /// **'Sélectionnez la durée'**
  String get sectorMedicalDurationHint;

  /// No description provided for @sectorMedicalDuration15.
  ///
  /// In fr, this message translates to:
  /// **'15 minutes'**
  String get sectorMedicalDuration15;

  /// No description provided for @sectorMedicalDuration30.
  ///
  /// In fr, this message translates to:
  /// **'30 minutes'**
  String get sectorMedicalDuration30;

  /// No description provided for @sectorMedicalDuration45.
  ///
  /// In fr, this message translates to:
  /// **'45 minutes'**
  String get sectorMedicalDuration45;

  /// No description provided for @sectorMedicalDuration60.
  ///
  /// In fr, this message translates to:
  /// **'60 minutes'**
  String get sectorMedicalDuration60;

  /// No description provided for @sectorMedicalPrice.
  ///
  /// In fr, this message translates to:
  /// **'Tarif consultation (FCFA)'**
  String get sectorMedicalPrice;

  /// No description provided for @sectorMedicalPriceHint.
  ///
  /// In fr, this message translates to:
  /// **'Ex: 10000'**
  String get sectorMedicalPriceHint;

  /// No description provided for @sectorBeauteServiceName.
  ///
  /// In fr, this message translates to:
  /// **'Nom de la prestation'**
  String get sectorBeauteServiceName;

  /// No description provided for @sectorBeauteServiceNameHint.
  ///
  /// In fr, this message translates to:
  /// **'Ex: Coloration + Brushing'**
  String get sectorBeauteServiceNameHint;

  /// No description provided for @sectorBeauteServiceDesc.
  ///
  /// In fr, this message translates to:
  /// **'Détails de la prestation'**
  String get sectorBeauteServiceDesc;

  /// No description provided for @sectorBeauteServiceDescHint.
  ///
  /// In fr, this message translates to:
  /// **'Coloration racines + brushing lisse'**
  String get sectorBeauteServiceDescHint;

  /// No description provided for @sectorBeauteDuration.
  ///
  /// In fr, this message translates to:
  /// **'Durée (minutes)'**
  String get sectorBeauteDuration;

  /// No description provided for @sectorBeauteDurationHint.
  ///
  /// In fr, this message translates to:
  /// **'Ex: 45'**
  String get sectorBeauteDurationHint;

  /// No description provided for @sectorBeautePrice.
  ///
  /// In fr, this message translates to:
  /// **'Prix (FCFA)'**
  String get sectorBeautePrice;

  /// No description provided for @sectorBeautePriceHint.
  ///
  /// In fr, this message translates to:
  /// **'Ex: 5000'**
  String get sectorBeautePriceHint;

  /// No description provided for @sectorBeauteCombinable.
  ///
  /// In fr, this message translates to:
  /// **'Combinable'**
  String get sectorBeauteCombinable;

  /// No description provided for @sectorBeauteCombinableHint.
  ///
  /// In fr, this message translates to:
  /// **'Le client peut combiner avec d\'autres prestations'**
  String get sectorBeauteCombinableHint;

  /// No description provided for @sectorSportServiceName.
  ///
  /// In fr, this message translates to:
  /// **'Nom du cours'**
  String get sectorSportServiceName;

  /// No description provided for @sectorSportServiceNameHint.
  ///
  /// In fr, this message translates to:
  /// **'Ex: Cours collectif HIIT'**
  String get sectorSportServiceNameHint;

  /// No description provided for @sectorSportServiceDesc.
  ///
  /// In fr, this message translates to:
  /// **'Description du cours'**
  String get sectorSportServiceDesc;

  /// No description provided for @sectorSportServiceDescHint.
  ///
  /// In fr, this message translates to:
  /// **'Séance de 45min, tous niveaux, matériel fourni'**
  String get sectorSportServiceDescHint;

  /// No description provided for @sectorSportType.
  ///
  /// In fr, this message translates to:
  /// **'Type de séance'**
  String get sectorSportType;

  /// No description provided for @sectorSportTypeHint.
  ///
  /// In fr, this message translates to:
  /// **'Sélectionnez le type'**
  String get sectorSportTypeHint;

  /// No description provided for @sectorSportTypeIndividual.
  ///
  /// In fr, this message translates to:
  /// **'Séance individuelle'**
  String get sectorSportTypeIndividual;

  /// No description provided for @sectorSportTypeGroup.
  ///
  /// In fr, this message translates to:
  /// **'Cours collectif'**
  String get sectorSportTypeGroup;

  /// No description provided for @sectorSportTypeCoaching.
  ///
  /// In fr, this message translates to:
  /// **'Coaching personnalisé'**
  String get sectorSportTypeCoaching;

  /// No description provided for @sectorSportTypeTrial.
  ///
  /// In fr, this message translates to:
  /// **'Séance d\'essai'**
  String get sectorSportTypeTrial;

  /// No description provided for @sectorSportTypeIntensive.
  ///
  /// In fr, this message translates to:
  /// **'Stage intensif'**
  String get sectorSportTypeIntensive;

  /// No description provided for @sectorSportDuration.
  ///
  /// In fr, this message translates to:
  /// **'Durée (minutes)'**
  String get sectorSportDuration;

  /// No description provided for @sectorSportDurationHint.
  ///
  /// In fr, this message translates to:
  /// **'Ex: 60'**
  String get sectorSportDurationHint;

  /// No description provided for @sectorSportPrice.
  ///
  /// In fr, this message translates to:
  /// **'Tarif unitaire (FCFA)'**
  String get sectorSportPrice;

  /// No description provided for @sectorSportPriceHint.
  ///
  /// In fr, this message translates to:
  /// **'Ex: 3000'**
  String get sectorSportPriceHint;

  /// No description provided for @sectorFormationServiceName.
  ///
  /// In fr, this message translates to:
  /// **'Nom de la formation'**
  String get sectorFormationServiceName;

  /// No description provided for @sectorFormationServiceNameHint.
  ///
  /// In fr, this message translates to:
  /// **'Ex: Masterclass UX Design'**
  String get sectorFormationServiceNameHint;

  /// No description provided for @sectorFormationServiceDesc.
  ///
  /// In fr, this message translates to:
  /// **'Programme de la formation'**
  String get sectorFormationServiceDesc;

  /// No description provided for @sectorFormationServiceDescHint.
  ///
  /// In fr, this message translates to:
  /// **'Module 1: Recherche utilisateur, Module 2: Prototypage...'**
  String get sectorFormationServiceDescHint;

  /// No description provided for @sectorFormationFormat.
  ///
  /// In fr, this message translates to:
  /// **'Format'**
  String get sectorFormationFormat;

  /// No description provided for @sectorFormationFormatHint.
  ///
  /// In fr, this message translates to:
  /// **'Sélectionnez le format'**
  String get sectorFormationFormatHint;

  /// No description provided for @sectorFormationFormatOnline.
  ///
  /// In fr, this message translates to:
  /// **'En ligne'**
  String get sectorFormationFormatOnline;

  /// No description provided for @sectorFormationFormatInPerson.
  ///
  /// In fr, this message translates to:
  /// **'Présentiel'**
  String get sectorFormationFormatInPerson;

  /// No description provided for @sectorFormationFormatHybrid.
  ///
  /// In fr, this message translates to:
  /// **'Hybride'**
  String get sectorFormationFormatHybrid;

  /// No description provided for @sectorFormationDuration.
  ///
  /// In fr, this message translates to:
  /// **'Durée (minutes)'**
  String get sectorFormationDuration;

  /// No description provided for @sectorFormationDurationHint.
  ///
  /// In fr, this message translates to:
  /// **'Ex: 120'**
  String get sectorFormationDurationHint;

  /// No description provided for @sectorFormationMaterials.
  ///
  /// In fr, this message translates to:
  /// **'Supports pédagogiques'**
  String get sectorFormationMaterials;

  /// No description provided for @sectorFormationMaterialsHint.
  ///
  /// In fr, this message translates to:
  /// **'Ex: Slides, exercices pratiques, vidéo'**
  String get sectorFormationMaterialsHint;

  /// No description provided for @sectorFormationPrice.
  ///
  /// In fr, this message translates to:
  /// **'Tarif par session (FCFA)'**
  String get sectorFormationPrice;

  /// No description provided for @sectorFormationPriceHint.
  ///
  /// In fr, this message translates to:
  /// **'Ex: 25000'**
  String get sectorFormationPriceHint;

  /// No description provided for @sectorConseilServiceName.
  ///
  /// In fr, this message translates to:
  /// **'Type de consultation'**
  String get sectorConseilServiceName;

  /// No description provided for @sectorConseilServiceNameHint.
  ///
  /// In fr, this message translates to:
  /// **'Ex: Consultation en droit des affaires'**
  String get sectorConseilServiceNameHint;

  /// No description provided for @sectorConseilServiceDesc.
  ///
  /// In fr, this message translates to:
  /// **'Domaine d\'expertise'**
  String get sectorConseilServiceDesc;

  /// No description provided for @sectorConseilServiceDescHint.
  ///
  /// In fr, this message translates to:
  /// **'Rédaction de contrats, litiges commerciaux...'**
  String get sectorConseilServiceDescHint;

  /// No description provided for @sectorConseilPricingType.
  ///
  /// In fr, this message translates to:
  /// **'Mode de tarification'**
  String get sectorConseilPricingType;

  /// No description provided for @sectorConseilPricingTypeHint.
  ///
  /// In fr, this message translates to:
  /// **'Sélectionnez le mode'**
  String get sectorConseilPricingTypeHint;

  /// No description provided for @sectorConseilPricingHourly.
  ///
  /// In fr, this message translates to:
  /// **'Tarif horaire'**
  String get sectorConseilPricingHourly;

  /// No description provided for @sectorConseilPricingFlat.
  ///
  /// In fr, this message translates to:
  /// **'Forfait'**
  String get sectorConseilPricingFlat;

  /// No description provided for @sectorConseilDuration.
  ///
  /// In fr, this message translates to:
  /// **'Durée de la consultation'**
  String get sectorConseilDuration;

  /// No description provided for @sectorConseilDurationHint.
  ///
  /// In fr, this message translates to:
  /// **'Sélectionnez la durée'**
  String get sectorConseilDurationHint;

  /// No description provided for @sectorConseilDuration30.
  ///
  /// In fr, this message translates to:
  /// **'30 minutes'**
  String get sectorConseilDuration30;

  /// No description provided for @sectorConseilDuration60.
  ///
  /// In fr, this message translates to:
  /// **'1 heure'**
  String get sectorConseilDuration60;

  /// No description provided for @sectorConseilDuration90.
  ///
  /// In fr, this message translates to:
  /// **'1h30'**
  String get sectorConseilDuration90;

  /// No description provided for @sectorConseilDuration120.
  ///
  /// In fr, this message translates to:
  /// **'2 heures'**
  String get sectorConseilDuration120;

  /// No description provided for @sectorConseilPrice.
  ///
  /// In fr, this message translates to:
  /// **'Tarif (FCFA)'**
  String get sectorConseilPrice;

  /// No description provided for @sectorConseilPriceHint.
  ///
  /// In fr, this message translates to:
  /// **'Ex: 15000'**
  String get sectorConseilPriceHint;

  /// No description provided for @sectorDomicileServiceName.
  ///
  /// In fr, this message translates to:
  /// **'Nom de l\'intervention'**
  String get sectorDomicileServiceName;

  /// No description provided for @sectorDomicileServiceNameHint.
  ///
  /// In fr, this message translates to:
  /// **'Ex: Dépannage plomberie'**
  String get sectorDomicileServiceNameHint;

  /// No description provided for @sectorDomicileServiceDesc.
  ///
  /// In fr, this message translates to:
  /// **'Description de l\'intervention'**
  String get sectorDomicileServiceDesc;

  /// No description provided for @sectorDomicileServiceDescHint.
  ///
  /// In fr, this message translates to:
  /// **'Réparation fuite, remplacement robinet...'**
  String get sectorDomicileServiceDescHint;

  /// No description provided for @sectorDomicileTimeSlot.
  ///
  /// In fr, this message translates to:
  /// **'Plage horaire'**
  String get sectorDomicileTimeSlot;

  /// No description provided for @sectorDomicileTimeSlotHint.
  ///
  /// In fr, this message translates to:
  /// **'Sélectionnez la plage'**
  String get sectorDomicileTimeSlotHint;

  /// No description provided for @sectorDomicileMorning.
  ///
  /// In fr, this message translates to:
  /// **'Matin (8h-12h)'**
  String get sectorDomicileMorning;

  /// No description provided for @sectorDomicileAfternoon.
  ///
  /// In fr, this message translates to:
  /// **'Après-midi (13h-18h)'**
  String get sectorDomicileAfternoon;

  /// No description provided for @sectorDomicileFullDay.
  ///
  /// In fr, this message translates to:
  /// **'Journée (8h-18h)'**
  String get sectorDomicileFullDay;

  /// No description provided for @sectorDomicileQuoteOnSite.
  ///
  /// In fr, this message translates to:
  /// **'Devis sur place'**
  String get sectorDomicileQuoteOnSite;

  /// No description provided for @sectorDomicileQuoteOnSiteHint.
  ///
  /// In fr, this message translates to:
  /// **'Le tarif sera établi après visite'**
  String get sectorDomicileQuoteOnSiteHint;

  /// No description provided for @sectorDomicilePrice.
  ///
  /// In fr, this message translates to:
  /// **'Prix fixe (FCFA)'**
  String get sectorDomicilePrice;

  /// No description provided for @sectorDomicilePriceHint.
  ///
  /// In fr, this message translates to:
  /// **'Ex: 10000'**
  String get sectorDomicilePriceHint;

  /// No description provided for @sectorTourismeServiceName.
  ///
  /// In fr, this message translates to:
  /// **'Nom de l\'activité'**
  String get sectorTourismeServiceName;

  /// No description provided for @sectorTourismeServiceNameHint.
  ///
  /// In fr, this message translates to:
  /// **'Ex: Excursion en pirogue dans la mangrove'**
  String get sectorTourismeServiceNameHint;

  /// No description provided for @sectorTourismeServiceDesc.
  ///
  /// In fr, this message translates to:
  /// **'Description de l\'activité'**
  String get sectorTourismeServiceDesc;

  /// No description provided for @sectorTourismeServiceDescHint.
  ///
  /// In fr, this message translates to:
  /// **'Départ 8h, retour 12h, guide francophone inclus'**
  String get sectorTourismeServiceDescHint;

  /// No description provided for @sectorTourismeGroupCapacity.
  ///
  /// In fr, this message translates to:
  /// **'Capacité par groupe'**
  String get sectorTourismeGroupCapacity;

  /// No description provided for @sectorTourismeGroupCapacityHint.
  ///
  /// In fr, this message translates to:
  /// **'Ex: 15'**
  String get sectorTourismeGroupCapacityHint;

  /// No description provided for @sectorTourismePricePerPerson.
  ///
  /// In fr, this message translates to:
  /// **'Tarif par personne (FCFA)'**
  String get sectorTourismePricePerPerson;

  /// No description provided for @sectorTourismePricePerPersonHint.
  ///
  /// In fr, this message translates to:
  /// **'Ex: 8000'**
  String get sectorTourismePricePerPersonHint;

  /// No description provided for @sectorTourismeConditions.
  ///
  /// In fr, this message translates to:
  /// **'Conditions / Recommandations'**
  String get sectorTourismeConditions;

  /// No description provided for @sectorTourismeConditionsHint.
  ///
  /// In fr, this message translates to:
  /// **'Ex: Prévoir chaussures de marche'**
  String get sectorTourismeConditionsHint;

  /// No description provided for @sectorTourismeMeetingPoint.
  ///
  /// In fr, this message translates to:
  /// **'Point de rendez-vous'**
  String get sectorTourismeMeetingPoint;

  /// No description provided for @sectorTourismeMeetingPointHint.
  ///
  /// In fr, this message translates to:
  /// **'Ex: Parking du port'**
  String get sectorTourismeMeetingPointHint;

  /// No description provided for @dayLundi.
  ///
  /// In fr, this message translates to:
  /// **'L'**
  String get dayLundi;

  /// No description provided for @dayMardi.
  ///
  /// In fr, this message translates to:
  /// **'M'**
  String get dayMardi;

  /// No description provided for @dayMercredi.
  ///
  /// In fr, this message translates to:
  /// **'M'**
  String get dayMercredi;

  /// No description provided for @dayJeudi.
  ///
  /// In fr, this message translates to:
  /// **'J'**
  String get dayJeudi;

  /// No description provided for @dayVendredi.
  ///
  /// In fr, this message translates to:
  /// **'V'**
  String get dayVendredi;

  /// No description provided for @daySamedi.
  ///
  /// In fr, this message translates to:
  /// **'S'**
  String get daySamedi;

  /// No description provided for @dayDimanche.
  ///
  /// In fr, this message translates to:
  /// **'D'**
  String get dayDimanche;

  /// No description provided for @dayLundiFull.
  ///
  /// In fr, this message translates to:
  /// **'Lundi'**
  String get dayLundiFull;

  /// No description provided for @dayMardiFull.
  ///
  /// In fr, this message translates to:
  /// **'Mardi'**
  String get dayMardiFull;

  /// No description provided for @dayMercrediFull.
  ///
  /// In fr, this message translates to:
  /// **'Mercredi'**
  String get dayMercrediFull;

  /// No description provided for @dayJeudiFull.
  ///
  /// In fr, this message translates to:
  /// **'Jeudi'**
  String get dayJeudiFull;

  /// No description provided for @dayVendrediFull.
  ///
  /// In fr, this message translates to:
  /// **'Vendredi'**
  String get dayVendrediFull;

  /// No description provided for @daySamediFull.
  ///
  /// In fr, this message translates to:
  /// **'Samedi'**
  String get daySamediFull;

  /// No description provided for @dayDimancheFull.
  ///
  /// In fr, this message translates to:
  /// **'Dimanche'**
  String get dayDimancheFull;

  /// No description provided for @scheduleNoDaysSelected.
  ///
  /// In fr, this message translates to:
  /// **'Sélectionnez au moins un jour'**
  String get scheduleNoDaysSelected;

  /// No description provided for @scheduleContinuousNights.
  ///
  /// In fr, this message translates to:
  /// **'{count} nuit(s)'**
  String scheduleContinuousNights(String count);

  /// No description provided for @configCancellationCustomHours.
  ///
  /// In fr, this message translates to:
  /// **'Délai personnalisé (heures)'**
  String get configCancellationCustomHours;

  /// No description provided for @configConfirmationInstantDesc.
  ///
  /// In fr, this message translates to:
  /// **'Le créneau est confirmé automatiquement à la réservation'**
  String get configConfirmationInstantDesc;

  /// No description provided for @configConfirmationManualDesc.
  ///
  /// In fr, this message translates to:
  /// **'Vous devez valider manuellement chaque demande'**
  String get configConfirmationManualDesc;

  /// No description provided for @validationStepInfoName.
  ///
  /// In fr, this message translates to:
  /// **'Le nom de la session est requis'**
  String get validationStepInfoName;

  /// No description provided for @validationStepInfoDesc.
  ///
  /// In fr, this message translates to:
  /// **'La description est requise'**
  String get validationStepInfoDesc;

  /// No description provided for @validationStepServices.
  ///
  /// In fr, this message translates to:
  /// **'Ajoutez au moins un service pour continuer'**
  String get validationStepServices;

  /// No description provided for @validationStepScheduleWeekly.
  ///
  /// In fr, this message translates to:
  /// **'Sélectionnez au moins un jour et configurez les horaires'**
  String get validationStepScheduleWeekly;

  /// No description provided for @validationStepScheduleDateRange.
  ///
  /// In fr, this message translates to:
  /// **'Sélectionnez les dates d\'arrivée et de départ'**
  String get validationStepScheduleDateRange;

  /// No description provided for @validationStepScheduleSpecificDates.
  ///
  /// In fr, this message translates to:
  /// **'Sélectionnez au moins une date'**
  String get validationStepScheduleSpecificDates;

  /// No description provided for @validationStepScheduleLargePlages.
  ///
  /// In fr, this message translates to:
  /// **'Sélectionnez une plage horaire'**
  String get validationStepScheduleLargePlages;

  /// No description provided for @validationStepConfigCapacity.
  ///
  /// In fr, this message translates to:
  /// **'La capacité doit être entre 1 et 500'**
  String get validationStepConfigCapacity;

  /// No description provided for @draftExitTitle.
  ///
  /// In fr, this message translates to:
  /// **'Quitter la création ?'**
  String get draftExitTitle;

  /// No description provided for @draftExitDesc.
  ///
  /// In fr, this message translates to:
  /// **'Votre session n\'est pas terminée. Votre brouillon sera sauvegardé.'**
  String get draftExitDesc;

  /// No description provided for @draftExitQuit.
  ///
  /// In fr, this message translates to:
  /// **'Quitter'**
  String get draftExitQuit;

  /// No description provided for @draftExitContinue.
  ///
  /// In fr, this message translates to:
  /// **'Continuer'**
  String get draftExitContinue;

  /// No description provided for @draftRestoreTitle.
  ///
  /// In fr, this message translates to:
  /// **'Brouillon disponible'**
  String get draftRestoreTitle;

  /// No description provided for @draftRestoreDesc.
  ///
  /// In fr, this message translates to:
  /// **'Vous avez une session en cours de création. Souhaitez-vous la reprendre ?'**
  String get draftRestoreDesc;

  /// No description provided for @draftRestoreRestore.
  ///
  /// In fr, this message translates to:
  /// **'Restaurer'**
  String get draftRestoreRestore;

  /// No description provided for @draftRestoreIgnore.
  ///
  /// In fr, this message translates to:
  /// **'Ignorer'**
  String get draftRestoreIgnore;

  /// No description provided for @uploadLogo.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter un logo'**
  String get uploadLogo;

  /// No description provided for @chooseFromGallery.
  ///
  /// In fr, this message translates to:
  /// **'Choisir depuis la galerie'**
  String get chooseFromGallery;

  /// No description provided for @takePhoto.
  ///
  /// In fr, this message translates to:
  /// **'Prendre une photo'**
  String get takePhoto;

  /// No description provided for @removeImage.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer l\'image'**
  String get removeImage;

  /// No description provided for @imageTooLarge.
  ///
  /// In fr, this message translates to:
  /// **'L\'image ne doit pas dépasser 2 Mo'**
  String get imageTooLarge;

  /// No description provided for @invalidImageFormat.
  ///
  /// In fr, this message translates to:
  /// **'Format invalide. Utilisez JPG, PNG ou WEBP'**
  String get invalidImageFormat;

  /// No description provided for @fieldRequired.
  ///
  /// In fr, this message translates to:
  /// **'Ce champ est requis'**
  String get fieldRequired;

  /// No description provided for @descriptionTooLong.
  ///
  /// In fr, this message translates to:
  /// **'300 caractères maximum'**
  String get descriptionTooLong;

  /// No description provided for @characterCount.
  ///
  /// In fr, this message translates to:
  /// **'{count}/300'**
  String characterCount(int count);

  /// No description provided for @greetingCreator.
  ///
  /// In fr, this message translates to:
  /// **'Bonjour,'**
  String get greetingCreator;

  /// No description provided for @totalSessions.
  ///
  /// In fr, this message translates to:
  /// **'Sessions'**
  String get totalSessions;

  /// No description provided for @fillRate.
  ///
  /// In fr, this message translates to:
  /// **'Taux remplissage'**
  String get fillRate;

  /// No description provided for @revenue.
  ///
  /// In fr, this message translates to:
  /// **'Revenus'**
  String get revenue;

  /// No description provided for @todayReservations.
  ///
  /// In fr, this message translates to:
  /// **'Réservations du jour'**
  String get todayReservations;

  /// No description provided for @mySessions.
  ///
  /// In fr, this message translates to:
  /// **'Mes sessions'**
  String get mySessions;

  /// No description provided for @noSessionsYet.
  ///
  /// In fr, this message translates to:
  /// **'Aucune session créée'**
  String get noSessionsYet;

  /// No description provided for @noReservationsToday.
  ///
  /// In fr, this message translates to:
  /// **'Aucune réservation aujourd\'hui'**
  String get noReservationsToday;

  /// No description provided for @tabHome.
  ///
  /// In fr, this message translates to:
  /// **'Accueil'**
  String get tabHome;

  /// No description provided for @tabBookings.
  ///
  /// In fr, this message translates to:
  /// **'Réservations'**
  String get tabBookings;

  /// No description provided for @tabStats.
  ///
  /// In fr, this message translates to:
  /// **'Stats'**
  String get tabStats;

  /// No description provided for @tabProfile.
  ///
  /// In fr, this message translates to:
  /// **'Profil'**
  String get tabProfile;

  /// No description provided for @statusDraft.
  ///
  /// In fr, this message translates to:
  /// **'Brouillon'**
  String get statusDraft;

  /// No description provided for @statusPublished.
  ///
  /// In fr, this message translates to:
  /// **'Publié'**
  String get statusPublished;

  /// No description provided for @statusArchived.
  ///
  /// In fr, this message translates to:
  /// **'Archivé'**
  String get statusArchived;

  /// No description provided for @sessionCreatedOn.
  ///
  /// In fr, this message translates to:
  /// **'Créée le {date}'**
  String sessionCreatedOn(String date);

  /// No description provided for @sessionPublishedOn.
  ///
  /// In fr, this message translates to:
  /// **'Publiée le {date}'**
  String sessionPublishedOn(String date);

  /// No description provided for @sessionsLoadError.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de charger les sessions'**
  String get sessionsLoadError;

  /// No description provided for @sessionsRetry.
  ///
  /// In fr, this message translates to:
  /// **'Réessayer'**
  String get sessionsRetry;

  /// No description provided for @publishedSessionsCount.
  ///
  /// In fr, this message translates to:
  /// **'{count} publiée(s)'**
  String publishedSessionsCount(String count);

  /// No description provided for @viewAllSessions.
  ///
  /// In fr, this message translates to:
  /// **'Voir toutes les sessions'**
  String get viewAllSessions;

  /// No description provided for @allSessions.
  ///
  /// In fr, this message translates to:
  /// **'Toutes les sessions'**
  String get allSessions;

  /// No description provided for @noMoreSessions.
  ///
  /// In fr, this message translates to:
  /// **'Fin de la liste'**
  String get noMoreSessions;

  /// No description provided for @loadingMore.
  ///
  /// In fr, this message translates to:
  /// **'Chargement...'**
  String get loadingMore;

  /// En-tête section sessions avec le nombre total
  ///
  /// In fr, this message translates to:
  /// **'Mes sessions ({count})'**
  String mySessionsWithCount(String count);

  /// No description provided for @sessionDetailTitle.
  ///
  /// In fr, this message translates to:
  /// **'Détail de la session'**
  String get sessionDetailTitle;

  /// No description provided for @servicesSection.
  ///
  /// In fr, this message translates to:
  /// **'Services'**
  String get servicesSection;

  /// No description provided for @shareSessionSection.
  ///
  /// In fr, this message translates to:
  /// **'Partager la session'**
  String get shareSessionSection;

  /// No description provided for @lastReservationsSection.
  ///
  /// In fr, this message translates to:
  /// **'Dernières réservations'**
  String get lastReservationsSection;

  /// No description provided for @linkCopied.
  ///
  /// In fr, this message translates to:
  /// **'Lien copié !'**
  String get linkCopied;

  /// No description provided for @qrCodeLabel.
  ///
  /// In fr, this message translates to:
  /// **'Code QR'**
  String get qrCodeLabel;

  /// No description provided for @downloadQr.
  ///
  /// In fr, this message translates to:
  /// **'Télécharger'**
  String get downloadQr;

  /// No description provided for @qrSaved.
  ///
  /// In fr, this message translates to:
  /// **'QR code téléchargé dans votre galerie'**
  String get qrSaved;

  /// No description provided for @sessionActive.
  ///
  /// In fr, this message translates to:
  /// **'Active'**
  String get sessionActive;

  /// No description provided for @sessionDraft.
  ///
  /// In fr, this message translates to:
  /// **'Brouillon'**
  String get sessionDraft;

  /// No description provided for @dateLabel.
  ///
  /// In fr, this message translates to:
  /// **'Date'**
  String get dateLabel;

  /// No description provided for @scheduleLabel.
  ///
  /// In fr, this message translates to:
  /// **'Horaires'**
  String get scheduleLabel;

  /// No description provided for @locationLabel.
  ///
  /// In fr, this message translates to:
  /// **'Lieu'**
  String get locationLabel;

  /// No description provided for @onlineLabel.
  ///
  /// In fr, this message translates to:
  /// **'En ligne'**
  String get onlineLabel;

  /// No description provided for @hybridLabel.
  ///
  /// In fr, this message translates to:
  /// **'Hybride'**
  String get hybridLabel;

  /// No description provided for @inPersonLabel.
  ///
  /// In fr, this message translates to:
  /// **'Présentiel'**
  String get inPersonLabel;

  /// No description provided for @noReservationsYet.
  ///
  /// In fr, this message translates to:
  /// **'Aucune réservation pour le moment'**
  String get noReservationsYet;

  /// No description provided for @reservationsLoadError.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de charger les réservations'**
  String get reservationsLoadError;

  /// No description provided for @reservationsRetry.
  ///
  /// In fr, this message translates to:
  /// **'Réessayer'**
  String get reservationsRetry;

  /// No description provided for @fillRateRooms.
  ///
  /// In fr, this message translates to:
  /// **'Chambres réservées'**
  String get fillRateRooms;

  /// No description provided for @fillRateCovers.
  ///
  /// In fr, this message translates to:
  /// **'Couverts réservés'**
  String get fillRateCovers;

  /// No description provided for @fillRatePlaces.
  ///
  /// In fr, this message translates to:
  /// **'Places réservées'**
  String get fillRatePlaces;

  /// No description provided for @fillRateSlots.
  ///
  /// In fr, this message translates to:
  /// **'Créneaux réservés'**
  String get fillRateSlots;

  /// No description provided for @fillRateInterventions.
  ///
  /// In fr, this message translates to:
  /// **'Interventions réservées'**
  String get fillRateInterventions;

  /// No description provided for @pricePerNight.
  ///
  /// In fr, this message translates to:
  /// **'{price} FCFA/nuit'**
  String pricePerNight(String price);

  /// No description provided for @pricePerPerson.
  ///
  /// In fr, this message translates to:
  /// **'{price} FCFA/pers'**
  String pricePerPerson(String price);

  /// No description provided for @pricePerGroup.
  ///
  /// In fr, this message translates to:
  /// **'{price} FCFA/groupe'**
  String pricePerGroup(String price);

  /// No description provided for @pricePerHour.
  ///
  /// In fr, this message translates to:
  /// **'{price} FCFA/h'**
  String pricePerHour(String price);

  /// No description provided for @priceFixed.
  ///
  /// In fr, this message translates to:
  /// **'{price} FCFA'**
  String priceFixed(String price);

  /// No description provided for @priceOnQuote.
  ///
  /// In fr, this message translates to:
  /// **'Sur devis'**
  String get priceOnQuote;

  /// No description provided for @whatsappShareMessage.
  ///
  /// In fr, this message translates to:
  /// **'Réservez \"{name}\" sur BookMe : {url}'**
  String whatsappShareMessage(String name, String url);

  /// No description provided for @smsShareMessage.
  ///
  /// In fr, this message translates to:
  /// **'Réservez \"{name}\" sur BookMe : {url}'**
  String smsShareMessage(String name, String url);

  /// No description provided for @scheduleContinuous.
  ///
  /// In fr, this message translates to:
  /// **'Du {start} au {end}'**
  String scheduleContinuous(String start, String end);

  /// No description provided for @scheduleWeekly.
  ///
  /// In fr, this message translates to:
  /// **'Chaque semaine'**
  String get scheduleWeekly;

  /// No description provided for @scheduleLargePlagesLabel.
  ///
  /// In fr, this message translates to:
  /// **'Plages horaires'**
  String get scheduleLargePlagesLabel;

  /// No description provided for @scheduleSpecificDatesLabel.
  ///
  /// In fr, this message translates to:
  /// **'Dates spécifiques'**
  String get scheduleSpecificDatesLabel;

  /// No description provided for @viewSession.
  ///
  /// In fr, this message translates to:
  /// **'Voir la session'**
  String get viewSession;

  /// No description provided for @switchToBookerMode.
  ///
  /// In fr, this message translates to:
  /// **'Passer en mode réservant'**
  String get switchToBookerMode;

  /// No description provided for @switchToBookerDesc.
  ///
  /// In fr, this message translates to:
  /// **'Pour réserver cette session, activez le mode réservant'**
  String get switchToBookerDesc;

  /// No description provided for @roleUpgradeSuccess.
  ///
  /// In fr, this message translates to:
  /// **'Mode réservant activé !'**
  String get roleUpgradeSuccess;

  /// No description provided for @deepLinkLoading.
  ///
  /// In fr, this message translates to:
  /// **'Chargement...'**
  String get deepLinkLoading;

  /// No description provided for @sessionNotFound.
  ///
  /// In fr, this message translates to:
  /// **'Session introuvable'**
  String get sessionNotFound;

  /// No description provided for @categories.
  ///
  /// In fr, this message translates to:
  /// **'Catégories'**
  String get categories;

  /// No description provided for @seeAll.
  ///
  /// In fr, this message translates to:
  /// **'Voir tout'**
  String get seeAll;

  /// No description provided for @nearbySection.
  ///
  /// In fr, this message translates to:
  /// **'À proximité'**
  String get nearbySection;

  /// No description provided for @featuredSection.
  ///
  /// In fr, this message translates to:
  /// **'En vedette'**
  String get featuredSection;

  /// No description provided for @welcomeBooker.
  ///
  /// In fr, this message translates to:
  /// **'Bienvenue,'**
  String get welcomeBooker;

  /// No description provided for @enableLocation.
  ///
  /// In fr, this message translates to:
  /// **'Activer la localisation'**
  String get enableLocation;

  /// No description provided for @locationDenied.
  ///
  /// In fr, this message translates to:
  /// **'Localisation désactivée'**
  String get locationDenied;

  /// No description provided for @locationDeniedMessage.
  ///
  /// In fr, this message translates to:
  /// **'Activez la localisation pour voir les sessions proches de vous'**
  String get locationDeniedMessage;

  /// No description provided for @kmAway.
  ///
  /// In fr, this message translates to:
  /// **'{distance} km'**
  String kmAway(String distance);

  /// No description provided for @withinRadius.
  ///
  /// In fr, this message translates to:
  /// **'Dans un rayon de {radius} km'**
  String withinRadius(String radius);

  /// No description provided for @noResultsFor.
  ///
  /// In fr, this message translates to:
  /// **'Aucun résultat pour \"{query}\"'**
  String noResultsFor(String query);

  /// No description provided for @resultsCount.
  ///
  /// In fr, this message translates to:
  /// **'{count} résultat(s)'**
  String resultsCount(String count);

  /// No description provided for @filterCategory.
  ///
  /// In fr, this message translates to:
  /// **'Catégorie'**
  String get filterCategory;

  /// No description provided for @filterPrice.
  ///
  /// In fr, this message translates to:
  /// **'Prix'**
  String get filterPrice;

  /// No description provided for @filterRating.
  ///
  /// In fr, this message translates to:
  /// **'Note'**
  String get filterRating;

  /// No description provided for @filterSort.
  ///
  /// In fr, this message translates to:
  /// **'Trier par'**
  String get filterSort;

  /// No description provided for @filterCity.
  ///
  /// In fr, this message translates to:
  /// **'Ville'**
  String get filterCity;

  /// No description provided for @allCategories.
  ///
  /// In fr, this message translates to:
  /// **'Toutes'**
  String get allCategories;

  /// No description provided for @sortRelevance.
  ///
  /// In fr, this message translates to:
  /// **'Pertinence'**
  String get sortRelevance;

  /// No description provided for @sortRating.
  ///
  /// In fr, this message translates to:
  /// **'Meilleure note'**
  String get sortRating;

  /// No description provided for @sortPriceAsc.
  ///
  /// In fr, this message translates to:
  /// **'Prix croissant'**
  String get sortPriceAsc;

  /// No description provided for @sortPriceDesc.
  ///
  /// In fr, this message translates to:
  /// **'Prix décroissant'**
  String get sortPriceDesc;

  /// No description provided for @sortDistance.
  ///
  /// In fr, this message translates to:
  /// **'Distance'**
  String get sortDistance;

  /// No description provided for @pricePerSession.
  ///
  /// In fr, this message translates to:
  /// **'{price} FCFA/séance'**
  String pricePerSession(String price);

  /// No description provided for @priceFrom.
  ///
  /// In fr, this message translates to:
  /// **'À partir de {price} FCFA'**
  String priceFrom(String price);

  /// No description provided for @priceRangeAll.
  ///
  /// In fr, this message translates to:
  /// **'Tous les prix'**
  String get priceRangeAll;

  /// No description provided for @priceRange1.
  ///
  /// In fr, this message translates to:
  /// **'Moins de 5 000 FCFA'**
  String get priceRange1;

  /// No description provided for @priceRange2.
  ///
  /// In fr, this message translates to:
  /// **'5 000 - 15 000 FCFA'**
  String get priceRange2;

  /// No description provided for @priceRange3.
  ///
  /// In fr, this message translates to:
  /// **'15 000 - 50 000 FCFA'**
  String get priceRange3;

  /// No description provided for @priceRange4.
  ///
  /// In fr, this message translates to:
  /// **'Plus de 50 000 FCFA'**
  String get priceRange4;

  /// No description provided for @ratingAll.
  ///
  /// In fr, this message translates to:
  /// **'Toutes les notes'**
  String get ratingAll;

  /// No description provided for @ratingMin.
  ///
  /// In fr, this message translates to:
  /// **'{rating}+ étoiles'**
  String ratingMin(String rating);

  /// No description provided for @tabExplore.
  ///
  /// In fr, this message translates to:
  /// **'Explorer'**
  String get tabExplore;

  /// No description provided for @tabReservations.
  ///
  /// In fr, this message translates to:
  /// **'Réservations'**
  String get tabReservations;

  /// No description provided for @tabFavorites.
  ///
  /// In fr, this message translates to:
  /// **'Favoris'**
  String get tabFavorites;

  /// No description provided for @bookerMode.
  ///
  /// In fr, this message translates to:
  /// **'Mode réservant'**
  String get bookerMode;

  /// No description provided for @switchToCreator.
  ///
  /// In fr, this message translates to:
  /// **'Passer en mode créateur'**
  String get switchToCreator;

  /// No description provided for @switchToBooker.
  ///
  /// In fr, this message translates to:
  /// **'Passer en mode réservant'**
  String get switchToBooker;

  /// No description provided for @filters.
  ///
  /// In fr, this message translates to:
  /// **'Filtres'**
  String get filters;

  /// No description provided for @resetFilters.
  ///
  /// In fr, this message translates to:
  /// **'Réinitialiser'**
  String get resetFilters;

  /// No description provided for @applyFilters.
  ///
  /// In fr, this message translates to:
  /// **'Appliquer'**
  String get applyFilters;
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
      <String>['en', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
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
