// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'BookMe';

  @override
  String get login => 'Connexion';

  @override
  String get register => 'Inscription';

  @override
  String get roleSelection => 'Sélection du rôle';

  @override
  String get forgotPassword => 'Mot de passe oublié';

  @override
  String get onboarding => 'Onboarding';

  @override
  String get onboardingCreateSessions => 'Créez vos sessions';

  @override
  String get onboardingCreateSessionsDesc =>
      'Définissez vos services, horaires et tarifs en quelques clics.';

  @override
  String get onboardingShareOneClick => 'Partagez en un clic';

  @override
  String get onboardingShareOneClickDesc =>
      'Envoyez votre lien de booking par WhatsApp, SMS ou réseaux sociaux.';

  @override
  String get onboardingReceiveBookings => 'Recevez des réservations';

  @override
  String get onboardingReceiveBookingsDesc =>
      'Vos clients réservent en ligne, vous êtes notifié instantanément.';

  @override
  String get onboardingGetPaid => 'Soyez payé facilement';

  @override
  String get onboardingGetPaidDesc =>
      'Paiement Mobile Money ou carte, retirez vos gains à tout moment.';

  @override
  String get start => 'Commencer';

  @override
  String get next => 'Suivant';

  @override
  String get previous => 'Précédent';

  @override
  String get skip => 'Passer';

  @override
  String get iAmCreator => 'Je suis un créateur';

  @override
  String get iLookForService => 'Je cherche un service';

  @override
  String get creatorHome => 'Accueil Créateur';

  @override
  String get creatorProfile => 'Profil Créateur';

  @override
  String get createSession => 'Création de session';

  @override
  String get sessionDetail => 'Détail Session';

  @override
  String get reservations => 'Réservations';

  @override
  String get reservationDetail => 'Détail Réservation';

  @override
  String get dashboard => 'Dashboard';

  @override
  String get payout => 'Payout';

  @override
  String get createASession => 'Créer une session';

  @override
  String get addService => 'Ajouter un service';

  @override
  String get publish => 'Publier';

  @override
  String get copyLink => 'Copier le lien';

  @override
  String get shareViaWhatsApp => 'Partager via WhatsApp';

  @override
  String get shareViaSms => 'Partager via SMS';

  @override
  String get requestPayout => 'Demander un retrait';

  @override
  String get bookerHome => 'Accueil Réservant';

  @override
  String get searchResults => 'Résultats de recherche';

  @override
  String get sessionPage => 'Page Session';

  @override
  String get selectServiceSlot => 'Sélection Service + Créneau';

  @override
  String get bookingForm => 'Formulaire de réservation';

  @override
  String get payment => 'Paiement';

  @override
  String get confirmation => 'Confirmation';

  @override
  String get myReservations => 'Mes Réservations';

  @override
  String get myFavorites => 'Mes Favoris';

  @override
  String get leaveReview => 'Laisser un avis';

  @override
  String get bookerProfile => 'Profil Réservant';

  @override
  String get online => 'En ligne';

  @override
  String get free => 'Gratuit';

  @override
  String get viewAllSlots => 'Voir tous les créneaux';

  @override
  String get viewAllReviews => 'Voir tous les avis';

  @override
  String get book => 'Réserver';

  @override
  String get noResults => 'Aucun résultat';

  @override
  String get upcoming => 'À venir';

  @override
  String get past => 'Passées';

  @override
  String get cancel => 'Annuler';

  @override
  String get rebook => 'Re-réserver';

  @override
  String get nearby => 'À proximité';

  @override
  String get featured => 'En vedette';

  @override
  String get confirmAndPay => 'Confirmer & Payer';

  @override
  String get confirm => 'Confirmer';

  @override
  String get edit => 'Modifier';

  @override
  String get bookingConfirmed => 'Réservation confirmée !';

  @override
  String get viewMyReservations => 'Voir mes réservations';

  @override
  String get backToHome => 'Retour à l\'accueil';

  @override
  String get thankYouForReview => 'Merci pour votre avis !';

  @override
  String get payNow => 'Payer maintenant';

  @override
  String get validationInProgress => 'Validation en cours...';

  @override
  String get notifications => 'Notifications';

  @override
  String get markAllAsRead => 'Tout marquer comme lu';

  @override
  String get email => 'E-mail';

  @override
  String get password => 'Mot de passe';

  @override
  String get fullName => 'Nom complet';

  @override
  String get phoneNumber => 'Numéro de téléphone';

  @override
  String get error => 'Erreur';

  @override
  String get retry => 'Réessayer';

  @override
  String get save => 'Enregistrer';

  @override
  String get delete => 'Supprimer';

  @override
  String get close => 'Fermer';

  @override
  String get search => 'Rechercher';

  @override
  String get searchHint => 'Rechercher…';

  @override
  String get loading => 'Chargement...';

  @override
  String get noData => 'Aucune donnée';

  @override
  String priceFormat(String amount) {
    return '$amount FCFA';
  }

  @override
  String get registerTitle => 'Créer un compte';

  @override
  String get registerSubtitle =>
      'Rejoignez BookMe et commencez à réserver ou créer des sessions';

  @override
  String get firstName => 'Prénom';

  @override
  String get lastName => 'Nom';

  @override
  String get confirmPassword => 'Confirmer le mot de passe';

  @override
  String get createAccount => 'Créer un compte';

  @override
  String get alreadyHaveAccount => 'Déjà un compte ?';

  @override
  String get signInLink => 'Se connecter';

  @override
  String get continueWithGoogle => 'Continuer avec Google';

  @override
  String get orSeparator => 'ou';

  @override
  String get passwordHint => '8 caractères min., 1 majuscule, 1 chiffre';

  @override
  String get emailAlreadyUsed => 'Cet e-mail est déjà utilisé';

  @override
  String get registrationSuccess => 'Compte créé avec succès !';

  @override
  String get loginTitle => 'Bon retour !';

  @override
  String get loginSubtitle => 'Connectez-vous pour accéder à votre espace';

  @override
  String get signIn => 'Se connecter';

  @override
  String get noAccount => 'Pas de compte ?';

  @override
  String get signUpLink => 'S\'inscrire';

  @override
  String get forgotPasswordLink => 'Mot de passe oublié ?';

  @override
  String get invalidCredentials => 'E-mail ou mot de passe incorrect';

  @override
  String get loginSuccess => 'Connexion réussie !';

  @override
  String get forgotPasswordTitle => 'Mot de passe oublié';

  @override
  String get forgotPasswordSubtitle =>
      'Entrez votre e-mail pour recevoir un lien de réinitialisation';

  @override
  String get sendResetLink => 'Envoyer le lien';

  @override
  String get resetLinkSent => 'Lien envoyé !';

  @override
  String get resetLinkSentDesc =>
      'Vérifiez votre boîte e-mail pour réinitialiser votre mot de passe';

  @override
  String get backToLogin => 'Retour à la connexion';

  @override
  String get emailVerificationTitle => 'Vérifiez votre e-mail';

  @override
  String get emailVerificationDesc =>
      'Un e-mail de vérification a été envoyé à votre adresse. Cliquez sur le lien pour activer votre compte.';

  @override
  String get resendEmail => 'Renvoyer l\'e-mail';

  @override
  String get emailVerified => 'E-mail vérifié !';

  @override
  String get verifyEmail => 'Vérifier';

  @override
  String get passwordWeak => 'Faible';

  @override
  String get passwordMedium => 'Moyen';

  @override
  String get passwordStrong => 'Fort';

  @override
  String get signOut => 'Déconnexion';

  @override
  String get signOutConfirmTitle => 'Se déconnecter ?';

  @override
  String get signOutConfirmDesc =>
      'Vous devrez vous reconnecter pour accéder à votre compte';

  @override
  String get signOutConfirmYes => 'Se déconnecter';

  @override
  String get signOutConfirmNo => 'Annuler';

  @override
  String get emailRequired => 'L\'e-mail est requis';

  @override
  String get passwordRequired => 'Le mot de passe est requis';

  @override
  String get firstNameRequired => 'Le prénom est requis';

  @override
  String get lastNameRequired => 'Le nom est requis';

  @override
  String get passwordTooShort => '8 caractères minimum';

  @override
  String get passwordNoUppercase => 'Une majuscule requise';

  @override
  String get passwordNoDigit => 'Un chiffre requis';

  @override
  String get passwordMismatch => 'Les mots de passe ne correspondent pas';

  @override
  String get roleSelectionTitle => 'Bienvenue !';

  @override
  String get roleSelectionSubtitle =>
      'Comment souhaitez-vous utiliser BookMe ?';

  @override
  String get roleCreatorDescription =>
      'Proposez vos services et gérez vos réservations';

  @override
  String get roleBookerDescription =>
      'Découvrez et réservez des services près de vous';

  @override
  String get roleContinue => 'Continuer';

  @override
  String get roleSwitcherCurrentMode => 'Mode actuel';

  @override
  String get roleSwitcherSwitch => 'Changer d\'espace';

  @override
  String get roleCreator => 'Créateur';

  @override
  String get roleBooker => 'Réservant';

  @override
  String get businessProfileTitle => 'Profil Business';

  @override
  String get businessName => 'Nom du business';

  @override
  String get businessNameHint => 'Ex : Studio Beauté Aya';

  @override
  String get businessDescription => 'Description';

  @override
  String get businessDescriptionHint =>
      'Décrivez votre activité en quelques mots...';

  @override
  String get sectorSelection => 'Secteur d\'activité';

  @override
  String get physicalAddress => 'Adresse physique';

  @override
  String get physicalAddressHint => 'Ex : 123 Rue de Cocody, Abidjan';

  @override
  String get visioLink => 'Lien visioconférence';

  @override
  String get visioLinkHint => 'Ex : https://meet.google.com/xxx';

  @override
  String get createMyProfile => 'Créer mon profil';

  @override
  String get optionalLabel => 'Optionnel';

  @override
  String get requiredFields => 'Champs obligatoires';

  @override
  String get addressOrVisioRequired =>
      'Veuillez renseigner une adresse ou un lien visio';

  @override
  String get sectorHotellerie => 'Hôtellerie';

  @override
  String get sectorRestauration => 'Restauration';

  @override
  String get sectorMedical => 'Médical';

  @override
  String get sectorBeaute => 'Beauté';

  @override
  String get sectorSport => 'Sport';

  @override
  String get sectorFormation => 'Formation';

  @override
  String get sectorConseil => 'Conseil';

  @override
  String get sectorServicesDomicile => 'Services à domicile';

  @override
  String get sectorTourisme => 'Tourisme';

  @override
  String get uploadLogo => 'Ajouter un logo';

  @override
  String get chooseFromGallery => 'Choisir depuis la galerie';

  @override
  String get takePhoto => 'Prendre une photo';

  @override
  String get removeImage => 'Supprimer l\'image';

  @override
  String get imageTooLarge => 'L\'image ne doit pas dépasser 2 Mo';

  @override
  String get invalidImageFormat => 'Format invalide. Utilisez JPG, PNG ou WEBP';

  @override
  String get fieldRequired => 'Ce champ est requis';

  @override
  String get descriptionTooLong => '300 caractères maximum';

  @override
  String characterCount(int count) {
    return '$count/300';
  }

  @override
  String get greetingCreator => 'Bonjour,';

  @override
  String get totalSessions => 'Sessions';

  @override
  String get fillRate => 'Taux remplissage';

  @override
  String get revenue => 'Revenus';

  @override
  String get todayReservations => 'Réservations du jour';

  @override
  String get mySessions => 'Mes sessions';

  @override
  String get noSessionsYet => 'Aucune session créée';

  @override
  String get noReservationsToday => 'Aucune réservation aujourd\'hui';

  @override
  String get tabHome => 'Accueil';

  @override
  String get tabBookings => 'Réservations';

  @override
  String get tabStats => 'Stats';

  @override
  String get tabProfile => 'Profil';
}
