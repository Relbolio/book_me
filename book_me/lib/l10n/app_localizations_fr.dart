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
  String get sessionCreateTitle => 'Créer une session';

  @override
  String get stepInfos => 'Infos';

  @override
  String get stepServices => 'Services';

  @override
  String get stepSchedule => 'Créneaux';

  @override
  String get stepConfig => 'Config';

  @override
  String get stepSummary => 'Résumé';

  @override
  String get back => 'Retour';

  @override
  String get sessionNameLabel => 'Nom de la session';

  @override
  String get sessionNameHint => 'Ex: Consultation générale';

  @override
  String get sessionNameRequired => 'Le nom est requis';

  @override
  String get sessionDescLabel => 'Description détaillée';

  @override
  String get sessionDescHint => 'Décrivez votre session...';

  @override
  String get sessionDescRequired => 'La description est requise';

  @override
  String get sessionCoverImage => 'Image de couverture';

  @override
  String get sessionCoverImageHint => 'Appuyez pour ajouter une image';

  @override
  String get sessionSectorLabel => 'Secteur d\'activité';

  @override
  String get sessionSectorChangeTitle => 'Changer de secteur ?';

  @override
  String get sessionSectorChangeDesc =>
      'Les données des étapes Services et Créneaux seront réinitialisées.';

  @override
  String charCounter(String current, String max) {
    return '$current/$max';
  }

  @override
  String get serviceNameLabel => 'Nom du service';

  @override
  String get serviceNameHint => 'Ex: Service standard';

  @override
  String get serviceDescLabel => 'Description';

  @override
  String get serviceDescHint => 'Décrivez le service...';

  @override
  String get serviceNameRequired => 'Le nom du service est requis';

  @override
  String get serviceAtLeastOne => 'Ajoutez au moins un service';

  @override
  String serviceCount(String count) {
    return '$count service(s)';
  }

  @override
  String get editService => 'Modifier le service';

  @override
  String get deleteService => 'Supprimer le service';

  @override
  String get deleteServiceConfirm => 'Supprimer ce service ?';

  @override
  String get scheduleTitle => 'Disponibilités';

  @override
  String get scheduleDays => 'Jours d\'ouverture';

  @override
  String get scheduleStartTime => 'Début';

  @override
  String get scheduleEndTime => 'Fin';

  @override
  String get scheduleSlotDuration => 'Durée du créneau';

  @override
  String get schedulePreview => 'Aperçu des créneaux';

  @override
  String get scheduleNoSlots => 'Aucun créneau généré';

  @override
  String scheduleSlotsCount(String count) {
    return '$count créneau(x)';
  }

  @override
  String get scheduleDateRange => 'Plage de dates';

  @override
  String get scheduleDateRangeStart => 'Date d\'arrivée';

  @override
  String get scheduleDateRangeEnd => 'Date de départ';

  @override
  String get scheduleLargePlages => 'Plages horaires';

  @override
  String get scheduleMorning => 'Matin (8h-12h)';

  @override
  String get scheduleAfternoon => 'Après-midi (13h-18h)';

  @override
  String get scheduleFullDay => 'Journée (8h-18h)';

  @override
  String get scheduleSpecificDates => 'Dates spécifiques';

  @override
  String get scheduleAddDate => 'Ajouter une date';

  @override
  String get scheduleRecurrence => 'Session récurrente';

  @override
  String get scheduleRecurrenceWeeks => 'Horizon (semaines)';

  @override
  String get scheduleRecurrence4w => '4 semaines';

  @override
  String get scheduleRecurrence8w => '8 semaines';

  @override
  String get scheduleRecurrence12w => '12 semaines';

  @override
  String get schedulePauseBetween => 'Pause entre RDV (min)';

  @override
  String get configCapacity => 'Capacité par créneau';

  @override
  String get configCapacityHint => '1';

  @override
  String configCapacityForced(String count) {
    return 'Capacité fixée à $count';
  }

  @override
  String get configReservationType => 'Type de réservation';

  @override
  String get configPresentiel => 'Présentiel';

  @override
  String get configOnline => 'En ligne';

  @override
  String get configHybrid => 'Hybride';

  @override
  String get configVisioLink => 'Lien visioconférence';

  @override
  String get configVisioLinkHint => 'https://...';

  @override
  String get configCancellationPolicy => 'Politique d\'annulation';

  @override
  String get configCancellation24h => '24 heures';

  @override
  String get configCancellation48h => '48 heures';

  @override
  String get configCancellation72h => '72 heures';

  @override
  String get configCancellationCustom => 'Personnalisé';

  @override
  String get configConfirmationMode => 'Mode de confirmation';

  @override
  String get configConfirmationInstant => 'Confirmation instantanée';

  @override
  String get configConfirmationManual => 'Validation manuelle';

  @override
  String get configVisibility => 'Visibilité';

  @override
  String get configVisibilityPublic => 'Publique';

  @override
  String get configVisibilityPublicDesc =>
      'Visible dans l\'exploration et le moteur de recherche';

  @override
  String get configVisibilityPrivate => 'Privée';

  @override
  String get configVisibilityPrivateDesc =>
      'Accessible uniquement via le lien direct';

  @override
  String get summaryTitle => 'Récapitulatif';

  @override
  String get summaryInfoSection => 'Informations générales';

  @override
  String get summaryServicesSection => 'Services';

  @override
  String get summaryScheduleSection => 'Créneaux & Horaires';

  @override
  String get summaryConfigSection => 'Configuration';

  @override
  String get summaryModify => 'Modifier';

  @override
  String get summaryPublish => 'Publier la session';

  @override
  String get summaryPublishing => 'Publication en cours...';

  @override
  String get summarySector => 'Secteur';

  @override
  String get summaryNoCoverImage => 'Aucune image';

  @override
  String get summaryScheduleWeekly => 'Hebdomadaire';

  @override
  String get summaryScheduleContinuous => 'Continu (nuitées)';

  @override
  String get summaryScheduleLargePlages => 'Plages larges';

  @override
  String get summaryScheduleSpecificDates => 'Dates spécifiques';

  @override
  String summaryOpenDays(String count) {
    return '$count jour(s) actif(s)';
  }

  @override
  String summaryDateFrom(String start, String end) {
    return 'Du $start au $end';
  }

  @override
  String summarySpecificDatesCount(String count) {
    return '$count date(s)';
  }

  @override
  String summaryRecurrenceInfo(String weeks) {
    return 'Récurrence : $weeks sem.';
  }

  @override
  String summaryPauseBetween(String minutes) {
    return 'Pause : $minutes min';
  }

  @override
  String get summaryCapacity => 'Capacité / créneau';

  @override
  String get summaryReservationType => 'Type de réservation';

  @override
  String get summaryCancellation => 'Annulation';

  @override
  String summaryCancellationHours(String hours) {
    return '${hours}h avant';
  }

  @override
  String get summaryConfirmation => 'Confirmation';

  @override
  String get summaryVisibility => 'Visibilité';

  @override
  String get publishedTitle => 'Session publiée !';

  @override
  String get publishedDesc => 'Votre session est maintenant disponible';

  @override
  String get publishedLink => 'Lien de votre session';

  @override
  String get publishedQrCode => 'QR Code';

  @override
  String get publishedShare => 'Partager';

  @override
  String get publishedViewSessions => 'Voir mes sessions';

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
  String get sectorBeaute => 'Beauté & Bien-être';

  @override
  String get sectorSport => 'Sport & Fitness';

  @override
  String get sectorFormation => 'Formation';

  @override
  String get sectorConseil => 'Conseil';

  @override
  String get sectorDomicile => 'Services à domicile';

  @override
  String get sectorServicesDomicile => 'Services à domicile';

  @override
  String get sectorTourisme => 'Tourisme & Loisirs';

  @override
  String get sectorHotellerieServiceName => 'Nom du type de chambre';

  @override
  String get sectorHotellerieServiceNameHint => 'Ex: Suite Deluxe vue mer';

  @override
  String get sectorHotellerieServiceDesc => 'Description de la chambre';

  @override
  String get sectorHotellerieServiceDescHint =>
      'Lit king-size, balcon, minibar...';

  @override
  String get sectorHotellerieRoomType => 'Type de chambre';

  @override
  String get sectorHotellerieRoomTypeHint => 'Ex: Standard, Supérieure, Suite';

  @override
  String get sectorHotellerieCapacityPerRoom => 'Capacité par chambre';

  @override
  String get sectorHotellerieCapacityPerRoomHint => 'Ex: 2';

  @override
  String get sectorHotelleriePricePerNight => 'Tarif par nuitée (FCFA)';

  @override
  String get sectorHotelleriePricePerNightHint => 'Ex: 25000';

  @override
  String get sectorRestaurationServiceName => 'Nom du service';

  @override
  String get sectorRestaurationServiceNameHint =>
      'Ex: Menu dégustation 5 plats';

  @override
  String get sectorRestaurationServiceDesc => 'Description du menu';

  @override
  String get sectorRestaurationServiceDescHint =>
      'Entrée, plat, fromage, dessert, mignardises';

  @override
  String get sectorRestaurationCovers => 'Nombre de couverts';

  @override
  String get sectorRestaurationCoversHint => 'Ex: 4';

  @override
  String get sectorRestaurationMenu => 'Menu associé';

  @override
  String get sectorRestaurationMenuHint => 'Détail du menu proposé';

  @override
  String get sectorRestaurationPricePerPerson => 'Prix par personne (FCFA)';

  @override
  String get sectorRestaurationPricePerPersonHint => 'Ex: 15000';

  @override
  String get sectorMedicalServiceName => 'Nom de la consultation';

  @override
  String get sectorMedicalServiceNameHint => 'Ex: Consultation généraliste';

  @override
  String get sectorMedicalServiceDesc => 'Détails de la consultation';

  @override
  String get sectorMedicalServiceDescHint =>
      'Bilan de santé complet avec prise de sang';

  @override
  String get sectorMedicalConsultationType => 'Type de consultation';

  @override
  String get sectorMedicalConsultationTypeHint => 'Sélectionnez le type';

  @override
  String get sectorMedicalTypeGeneral => 'Généraliste';

  @override
  String get sectorMedicalTypeSpecialist => 'Spécialiste';

  @override
  String get sectorMedicalTypeTeleconsultation => 'Téléconsultation';

  @override
  String get sectorMedicalTypeFollowUp => 'Suivi';

  @override
  String get sectorMedicalDuration => 'Durée de la consultation';

  @override
  String get sectorMedicalDurationHint => 'Sélectionnez la durée';

  @override
  String get sectorMedicalDuration15 => '15 minutes';

  @override
  String get sectorMedicalDuration30 => '30 minutes';

  @override
  String get sectorMedicalDuration45 => '45 minutes';

  @override
  String get sectorMedicalDuration60 => '60 minutes';

  @override
  String get sectorMedicalPrice => 'Tarif consultation (FCFA)';

  @override
  String get sectorMedicalPriceHint => 'Ex: 10000';

  @override
  String get sectorBeauteServiceName => 'Nom de la prestation';

  @override
  String get sectorBeauteServiceNameHint => 'Ex: Coloration + Brushing';

  @override
  String get sectorBeauteServiceDesc => 'Détails de la prestation';

  @override
  String get sectorBeauteServiceDescHint =>
      'Coloration racines + brushing lisse';

  @override
  String get sectorBeauteDuration => 'Durée (minutes)';

  @override
  String get sectorBeauteDurationHint => 'Ex: 45';

  @override
  String get sectorBeautePrice => 'Prix (FCFA)';

  @override
  String get sectorBeautePriceHint => 'Ex: 5000';

  @override
  String get sectorBeauteCombinable => 'Combinable';

  @override
  String get sectorBeauteCombinableHint =>
      'Le client peut combiner avec d\'autres prestations';

  @override
  String get sectorSportServiceName => 'Nom du cours';

  @override
  String get sectorSportServiceNameHint => 'Ex: Cours collectif HIIT';

  @override
  String get sectorSportServiceDesc => 'Description du cours';

  @override
  String get sectorSportServiceDescHint =>
      'Séance de 45min, tous niveaux, matériel fourni';

  @override
  String get sectorSportType => 'Type de séance';

  @override
  String get sectorSportTypeHint => 'Sélectionnez le type';

  @override
  String get sectorSportTypeIndividual => 'Séance individuelle';

  @override
  String get sectorSportTypeGroup => 'Cours collectif';

  @override
  String get sectorSportTypeCoaching => 'Coaching personnalisé';

  @override
  String get sectorSportTypeTrial => 'Séance d\'essai';

  @override
  String get sectorSportTypeIntensive => 'Stage intensif';

  @override
  String get sectorSportDuration => 'Durée (minutes)';

  @override
  String get sectorSportDurationHint => 'Ex: 60';

  @override
  String get sectorSportPrice => 'Tarif unitaire (FCFA)';

  @override
  String get sectorSportPriceHint => 'Ex: 3000';

  @override
  String get sectorFormationServiceName => 'Nom de la formation';

  @override
  String get sectorFormationServiceNameHint => 'Ex: Masterclass UX Design';

  @override
  String get sectorFormationServiceDesc => 'Programme de la formation';

  @override
  String get sectorFormationServiceDescHint =>
      'Module 1: Recherche utilisateur, Module 2: Prototypage...';

  @override
  String get sectorFormationFormat => 'Format';

  @override
  String get sectorFormationFormatHint => 'Sélectionnez le format';

  @override
  String get sectorFormationFormatOnline => 'En ligne';

  @override
  String get sectorFormationFormatInPerson => 'Présentiel';

  @override
  String get sectorFormationFormatHybrid => 'Hybride';

  @override
  String get sectorFormationDuration => 'Durée (minutes)';

  @override
  String get sectorFormationDurationHint => 'Ex: 120';

  @override
  String get sectorFormationMaterials => 'Supports pédagogiques';

  @override
  String get sectorFormationMaterialsHint =>
      'Ex: Slides, exercices pratiques, vidéo';

  @override
  String get sectorFormationPrice => 'Tarif par session (FCFA)';

  @override
  String get sectorFormationPriceHint => 'Ex: 25000';

  @override
  String get sectorConseilServiceName => 'Type de consultation';

  @override
  String get sectorConseilServiceNameHint =>
      'Ex: Consultation en droit des affaires';

  @override
  String get sectorConseilServiceDesc => 'Domaine d\'expertise';

  @override
  String get sectorConseilServiceDescHint =>
      'Rédaction de contrats, litiges commerciaux...';

  @override
  String get sectorConseilPricingType => 'Mode de tarification';

  @override
  String get sectorConseilPricingTypeHint => 'Sélectionnez le mode';

  @override
  String get sectorConseilPricingHourly => 'Tarif horaire';

  @override
  String get sectorConseilPricingFlat => 'Forfait';

  @override
  String get sectorConseilDuration => 'Durée de la consultation';

  @override
  String get sectorConseilDurationHint => 'Sélectionnez la durée';

  @override
  String get sectorConseilDuration30 => '30 minutes';

  @override
  String get sectorConseilDuration60 => '1 heure';

  @override
  String get sectorConseilDuration90 => '1h30';

  @override
  String get sectorConseilDuration120 => '2 heures';

  @override
  String get sectorConseilPrice => 'Tarif (FCFA)';

  @override
  String get sectorConseilPriceHint => 'Ex: 15000';

  @override
  String get sectorDomicileServiceName => 'Nom de l\'intervention';

  @override
  String get sectorDomicileServiceNameHint => 'Ex: Dépannage plomberie';

  @override
  String get sectorDomicileServiceDesc => 'Description de l\'intervention';

  @override
  String get sectorDomicileServiceDescHint =>
      'Réparation fuite, remplacement robinet...';

  @override
  String get sectorDomicileTimeSlot => 'Plage horaire';

  @override
  String get sectorDomicileTimeSlotHint => 'Sélectionnez la plage';

  @override
  String get sectorDomicileMorning => 'Matin (8h-12h)';

  @override
  String get sectorDomicileAfternoon => 'Après-midi (13h-18h)';

  @override
  String get sectorDomicileFullDay => 'Journée (8h-18h)';

  @override
  String get sectorDomicileQuoteOnSite => 'Devis sur place';

  @override
  String get sectorDomicileQuoteOnSiteHint =>
      'Le tarif sera établi après visite';

  @override
  String get sectorDomicilePrice => 'Prix fixe (FCFA)';

  @override
  String get sectorDomicilePriceHint => 'Ex: 10000';

  @override
  String get sectorTourismeServiceName => 'Nom de l\'activité';

  @override
  String get sectorTourismeServiceNameHint =>
      'Ex: Excursion en pirogue dans la mangrove';

  @override
  String get sectorTourismeServiceDesc => 'Description de l\'activité';

  @override
  String get sectorTourismeServiceDescHint =>
      'Départ 8h, retour 12h, guide francophone inclus';

  @override
  String get sectorTourismeGroupCapacity => 'Capacité par groupe';

  @override
  String get sectorTourismeGroupCapacityHint => 'Ex: 15';

  @override
  String get sectorTourismePricePerPerson => 'Tarif par personne (FCFA)';

  @override
  String get sectorTourismePricePerPersonHint => 'Ex: 8000';

  @override
  String get sectorTourismeConditions => 'Conditions / Recommandations';

  @override
  String get sectorTourismeConditionsHint => 'Ex: Prévoir chaussures de marche';

  @override
  String get sectorTourismeMeetingPoint => 'Point de rendez-vous';

  @override
  String get sectorTourismeMeetingPointHint => 'Ex: Parking du port';

  @override
  String get dayLundi => 'L';

  @override
  String get dayMardi => 'M';

  @override
  String get dayMercredi => 'M';

  @override
  String get dayJeudi => 'J';

  @override
  String get dayVendredi => 'V';

  @override
  String get daySamedi => 'S';

  @override
  String get dayDimanche => 'D';

  @override
  String get dayLundiFull => 'Lundi';

  @override
  String get dayMardiFull => 'Mardi';

  @override
  String get dayMercrediFull => 'Mercredi';

  @override
  String get dayJeudiFull => 'Jeudi';

  @override
  String get dayVendrediFull => 'Vendredi';

  @override
  String get daySamediFull => 'Samedi';

  @override
  String get dayDimancheFull => 'Dimanche';

  @override
  String get scheduleNoDaysSelected => 'Sélectionnez au moins un jour';

  @override
  String scheduleContinuousNights(String count) {
    return '$count nuit(s)';
  }

  @override
  String get configCancellationCustomHours => 'Délai personnalisé (heures)';

  @override
  String get configConfirmationInstantDesc =>
      'Le créneau est confirmé automatiquement à la réservation';

  @override
  String get configConfirmationManualDesc =>
      'Vous devez valider manuellement chaque demande';

  @override
  String get validationStepInfoName => 'Le nom de la session est requis';

  @override
  String get validationStepInfoDesc => 'La description est requise';

  @override
  String get validationStepServices =>
      'Ajoutez au moins un service pour continuer';

  @override
  String get validationStepScheduleWeekly =>
      'Sélectionnez au moins un jour et configurez les horaires';

  @override
  String get validationStepScheduleDateRange =>
      'Sélectionnez les dates d\'arrivée et de départ';

  @override
  String get validationStepScheduleSpecificDates =>
      'Sélectionnez au moins une date';

  @override
  String get validationStepScheduleLargePlages =>
      'Sélectionnez une plage horaire';

  @override
  String get validationStepConfigCapacity =>
      'La capacité doit être entre 1 et 500';

  @override
  String get draftExitTitle => 'Quitter la création ?';

  @override
  String get draftExitDesc =>
      'Votre session n\'est pas terminée. Votre brouillon sera sauvegardé.';

  @override
  String get draftExitQuit => 'Quitter';

  @override
  String get draftExitContinue => 'Continuer';

  @override
  String get draftRestoreTitle => 'Brouillon disponible';

  @override
  String get draftRestoreDesc =>
      'Vous avez une session en cours de création. Souhaitez-vous la reprendre ?';

  @override
  String get draftRestoreRestore => 'Restaurer';

  @override
  String get draftRestoreIgnore => 'Ignorer';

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

  @override
  String get statusDraft => 'Brouillon';

  @override
  String get statusPublished => 'Publié';

  @override
  String get statusArchived => 'Archivé';

  @override
  String sessionCreatedOn(String date) {
    return 'Créée le $date';
  }

  @override
  String sessionPublishedOn(String date) {
    return 'Publiée le $date';
  }

  @override
  String get sessionsLoadError => 'Impossible de charger les sessions';

  @override
  String get sessionsRetry => 'Réessayer';

  @override
  String publishedSessionsCount(String count) {
    return '$count publiée(s)';
  }

  @override
  String get viewAllSessions => 'Voir toutes les sessions';

  @override
  String get allSessions => 'Toutes les sessions';

  @override
  String get noMoreSessions => 'Fin de la liste';

  @override
  String get loadingMore => 'Chargement...';

  @override
  String mySessionsWithCount(String count) {
    return 'Mes sessions ($count)';
  }

  @override
  String get sessionDetailTitle => 'Détail de la session';

  @override
  String get servicesSection => 'Services';

  @override
  String get shareSessionSection => 'Partager la session';

  @override
  String get lastReservationsSection => 'Dernières réservations';

  @override
  String get linkCopied => 'Lien copié !';

  @override
  String get qrCodeLabel => 'Code QR';

  @override
  String get downloadQr => 'Télécharger';

  @override
  String get qrSaved => 'QR code téléchargé dans votre galerie';

  @override
  String get sessionActive => 'Active';

  @override
  String get sessionDraft => 'Brouillon';

  @override
  String get dateLabel => 'Date';

  @override
  String get scheduleLabel => 'Horaires';

  @override
  String get locationLabel => 'Lieu';

  @override
  String get onlineLabel => 'En ligne';

  @override
  String get hybridLabel => 'Hybride';

  @override
  String get inPersonLabel => 'Présentiel';

  @override
  String get noReservationsYet => 'Aucune réservation pour le moment';

  @override
  String get reservationsLoadError => 'Impossible de charger les réservations';

  @override
  String get reservationsRetry => 'Réessayer';

  @override
  String get fillRateRooms => 'Chambres réservées';

  @override
  String get fillRateCovers => 'Couverts réservés';

  @override
  String get fillRatePlaces => 'Places réservées';

  @override
  String get fillRateSlots => 'Créneaux réservés';

  @override
  String get fillRateInterventions => 'Interventions réservées';

  @override
  String pricePerNight(String price) {
    return '$price FCFA/nuit';
  }

  @override
  String pricePerPerson(String price) {
    return '$price FCFA/pers';
  }

  @override
  String pricePerGroup(String price) {
    return '$price FCFA/groupe';
  }

  @override
  String pricePerHour(String price) {
    return '$price FCFA/h';
  }

  @override
  String priceFixed(String price) {
    return '$price FCFA';
  }

  @override
  String get priceOnQuote => 'Sur devis';

  @override
  String whatsappShareMessage(String name, String url) {
    return 'Réservez \"$name\" sur BookMe : $url';
  }

  @override
  String smsShareMessage(String name, String url) {
    return 'Réservez \"$name\" sur BookMe : $url';
  }

  @override
  String scheduleContinuous(String start, String end) {
    return 'Du $start au $end';
  }

  @override
  String get scheduleWeekly => 'Chaque semaine';

  @override
  String get scheduleLargePlagesLabel => 'Plages horaires';

  @override
  String get scheduleSpecificDatesLabel => 'Dates spécifiques';

  @override
  String get viewSession => 'Voir la session';

  @override
  String get switchToBookerMode => 'Passer en mode réservant';

  @override
  String get switchToBookerDesc =>
      'Pour réserver cette session, activez le mode réservant';

  @override
  String get roleUpgradeSuccess => 'Mode réservant activé !';

  @override
  String get deepLinkLoading => 'Chargement...';

  @override
  String get sessionNotFound => 'Session introuvable';

  @override
  String get categories => 'Catégories';

  @override
  String get seeAll => 'Voir tout';

  @override
  String get nearbySection => 'À proximité';

  @override
  String get featuredSection => 'En vedette';

  @override
  String get welcomeBooker => 'Bienvenue,';

  @override
  String get enableLocation => 'Activer la localisation';

  @override
  String get locationDenied => 'Localisation désactivée';

  @override
  String get locationDeniedMessage =>
      'Activez la localisation pour voir les sessions proches de vous';

  @override
  String kmAway(String distance) {
    return '$distance km';
  }

  @override
  String withinRadius(String radius) {
    return 'Dans un rayon de $radius km';
  }

  @override
  String noResultsFor(String query) {
    return 'Aucun résultat pour \"$query\"';
  }

  @override
  String resultsCount(String count) {
    return '$count résultat(s)';
  }

  @override
  String get filterCategory => 'Catégorie';

  @override
  String get filterPrice => 'Prix';

  @override
  String get filterRating => 'Note';

  @override
  String get filterSort => 'Trier par';

  @override
  String get filterCity => 'Ville';

  @override
  String get allCategories => 'Toutes';

  @override
  String get sortRelevance => 'Pertinence';

  @override
  String get sortRating => 'Meilleure note';

  @override
  String get sortPriceAsc => 'Prix croissant';

  @override
  String get sortPriceDesc => 'Prix décroissant';

  @override
  String get sortDistance => 'Distance';

  @override
  String pricePerSession(String price) {
    return '$price FCFA/séance';
  }

  @override
  String priceFrom(String price) {
    return 'À partir de $price FCFA';
  }

  @override
  String get priceRangeAll => 'Tous les prix';

  @override
  String get priceRange1 => 'Moins de 5 000 FCFA';

  @override
  String get priceRange2 => '5 000 - 15 000 FCFA';

  @override
  String get priceRange3 => '15 000 - 50 000 FCFA';

  @override
  String get priceRange4 => 'Plus de 50 000 FCFA';

  @override
  String get ratingAll => 'Toutes les notes';

  @override
  String ratingMin(String rating) {
    return '$rating+ étoiles';
  }

  @override
  String get tabExplore => 'Explorer';

  @override
  String get tabReservations => 'Réservations';

  @override
  String get tabFavorites => 'Favoris';

  @override
  String get bookerMode => 'Mode réservant';

  @override
  String get switchToCreator => 'Passer en mode créateur';

  @override
  String get switchToBooker => 'Passer en mode réservant';

  @override
  String get filters => 'Filtres';

  @override
  String get resetFilters => 'Réinitialiser';

  @override
  String get applyFilters => 'Appliquer';
}
