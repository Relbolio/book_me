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
  /// **'Beauté'**
  String get sectorBeaute;

  /// No description provided for @sectorSport.
  ///
  /// In fr, this message translates to:
  /// **'Sport'**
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

  /// No description provided for @sectorServicesDomicile.
  ///
  /// In fr, this message translates to:
  /// **'Services à domicile'**
  String get sectorServicesDomicile;

  /// No description provided for @sectorTourisme.
  ///
  /// In fr, this message translates to:
  /// **'Tourisme'**
  String get sectorTourisme;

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
