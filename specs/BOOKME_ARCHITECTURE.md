# BookMe — Architecture Technique (Proposition)

> **Version** : 1.0
> **Date** : 14 mars 2026
> **Stack** : Flutter + Riverpod + Firestore + Firebase Auth + Firebase Storage
> **Pattern** : MVVM + Repository + Data Sources

---

## 1. Structure des Repertoires

```
lib/
├── main.dart                          # Point d'entree, Firebase.initializeApp, ProviderScope
├── app.dart                           # MaterialApp.router + GoRouter + Theme
│
├── config/
│   ├── theme/
│   │   ├── app_theme.dart             # ThemeData light (couleurs, typo, shapes)
│   │   ├── app_colors.dart            # Palette de couleurs BookMe
│   │   ├── app_text_styles.dart       # Styles de texte reuitlisables
│   │   └── app_dimensions.dart        # Spacings, radius, elevations
│   ├── routes/
│   │   ├── app_router.dart            # GoRouter config + redirect auth
│   │   └── route_names.dart           # Constantes de noms de routes
│   ├── constants/
│   │   ├── firestore_paths.dart       # Collections et sous-collections Firestore
│   │   ├── app_constants.dart         # Constantes metier (commission %, delais, etc.)
│   │   └── asset_paths.dart           # Chemins des assets (images, icons)
│   └── firebase/
│       └── firebase_options.dart      # Genere par FlutterFire CLI
│
├── core/
│   ├── extensions/
│   │   ├── datetime_ext.dart          # Extensions sur DateTime
│   │   ├── string_ext.dart            # Extensions sur String
│   │   └── context_ext.dart           # Extensions sur BuildContext (theme, nav)
│   ├── utils/
│   │   ├── validators.dart            # Validateurs de formulaires (email, phone, etc.)
│   │   ├── formatters.dart            # Formatage prix FCFA, dates, durees
│   │   └── reference_generator.dart   # Generation de references BM-YYYYMMDD-XXXXX
│   ├── exceptions/
│   │   └── app_exception.dart         # Exceptions metier typees
│   └── providers/
│       ├── firebase_providers.dart    # Providers : FirebaseFirestore, FirebaseAuth, FirebaseStorage
│       └── shared_providers.dart      # Providers partages cross-features
│
├── shared/
│   ├── widgets/
│   │   ├── buttons/
│   │   │   ├── bm_primary_button.dart      # Bouton principal BookMe
│   │   │   ├── bm_outline_button.dart      # Bouton secondaire
│   │   │   ├── bm_icon_button.dart         # Bouton icone
│   │   │   └── bm_social_button.dart       # Bouton Google/WhatsApp/etc
│   │   ├── inputs/
│   │   │   ├── bm_text_field.dart          # Champ texte stylise
│   │   │   ├── bm_phone_field.dart         # Champ telephone avec indicatif
│   │   │   ├── bm_search_field.dart        # Barre de recherche
│   │   │   └── bm_dropdown_field.dart      # Menu deroulant stylise
│   │   ├── cards/
│   │   │   ├── bm_session_card.dart        # Carte de session (exploration, favoris)
│   │   │   ├── bm_service_card.dart        # Carte de service (dans une session)
│   │   │   ├── bm_reservation_card.dart    # Carte de reservation (liste)
│   │   │   └── bm_review_card.dart         # Carte d'avis (etoiles + commentaire)
│   │   ├── feedback/
│   │   │   ├── bm_loading.dart             # Indicateur de chargement
│   │   │   ├── bm_error_widget.dart        # Affichage d'erreur avec retry
│   │   │   ├── bm_empty_state.dart         # Etat vide (aucune donnee)
│   │   │   └── bm_snackbar.dart            # Snackbar succes/erreur/info
│   │   ├── layout/
│   │   │   ├── bm_scaffold.dart            # Scaffold custom BookMe
│   │   │   ├── bm_app_bar.dart             # AppBar custom
│   │   │   ├── bm_bottom_nav.dart          # Bottom navigation bar
│   │   │   └── bm_section_header.dart      # Titre de section avec action
│   │   ├── media/
│   │   │   ├── bm_avatar.dart              # Avatar rond (user/business)
│   │   │   ├── bm_image_picker.dart        # Selecteur d'image (camera/galerie)
│   │   │   └── bm_cached_image.dart        # Image reseau avec cache
│   │   ├── rating/
│   │   │   ├── bm_star_rating.dart         # Affichage etoiles (lecture seule)
│   │   │   └── bm_star_rating_input.dart   # Saisie etoiles (interactif)
│   │   └── calendar/
│   │       ├── bm_calendar.dart            # Calendrier interactif (selection date)
│   │       └── bm_time_slot_grid.dart      # Grille de creneaux horaires
│   └── dialogs/
│       ├── bm_confirm_dialog.dart          # Dialog de confirmation (annulation, suppression)
│       └── bm_bottom_sheet.dart            # Bottom sheet reuitlisable
│
├── data/
│   └── Datamodel/                          # (EXISTANT — ne pas modifier)
│       ├── datamodel.dart
│       ├── enums/
│       │   ├── enums.dart
│       │   ├── auth_provider.dart
│       │   ├── cancelled_by.dart
│       │   ├── ... (tous les enums existants)
│       └── models/
│           ├── models.dart
│           ├── user.dart
│           ├── creator_profile.dart
│           ├── ... (tous les modeles existants)
│
├── services/
│   ├── firestore/
│   │   ├── base_firestore_service.dart     # Classe abstraite : CRUD generique Firestore
│   │   ├── user_firestore_service.dart     # CRUD Users
│   │   ├── session_firestore_service.dart  # CRUD Sessions + Services + Slots
│   │   ├── reservation_firestore_service.dart # CRUD Reservations
│   │   ├── payment_firestore_service.dart  # CRUD Payments + Payouts
│   │   ├── review_firestore_service.dart   # CRUD Reviews
│   │   ├── favorite_firestore_service.dart # CRUD Favorites
│   │   └── notification_firestore_service.dart # CRUD Notifications
│   ├── auth/
│   │   └── auth_service.dart              # Firebase Auth (email, phone, Google)
│   ├── storage/
│   │   └── storage_service.dart           # Firebase Storage (upload images)
│   ├── notification/
│   │   └── push_notification_service.dart  # FCM setup + token management
│   ├── sharing/
│   │   └── sharing_service.dart           # Deep linking, partage, QR code
│   └── payment/
│       └── payment_gateway_service.dart   # Integration PSP (Mobile Money, Carte)
│
├── features/
│   ├── auth/
│   │   ├── providers/
│   │   │   ├── auth_provider.dart          # AuthState stream, current user
│   │   │   └── auth_controller.dart        # SignIn, SignUp, SignOut, Reset
│   │   └── presentation/
│   │       ├── screens/
│   │       │   ├── splash_screen.dart
│   │       │   ├── onboarding_screen.dart
│   │       │   ├── login_screen.dart
│   │       │   ├── register_screen.dart
│   │       │   ├── role_selection_screen.dart
│   │       │   └── forgot_password_screen.dart
│   │       └── widgets/
│   │           ├── auth_form.dart
│   │           └── otp_input.dart
│   │
│   ├── creator/
│   │   ├── providers/
│   │   │   ├── creator_profile_provider.dart
│   │   │   ├── creator_sessions_provider.dart
│   │   │   ├── creator_reservations_provider.dart
│   │   │   ├── creator_stats_provider.dart
│   │   │   └── creator_payout_provider.dart
│   │   └── presentation/
│   │       ├── screens/
│   │       │   ├── creator_home_screen.dart         # Ecran 5
│   │       │   ├── creator_profile_screen.dart      # Ecran 15
│   │       │   ├── session_create/
│   │       │   │   ├── session_create_screen.dart   # Stepper parent
│   │       │   │   ├── step_info_screen.dart        # Etape 1 — Infos generales
│   │       │   │   ├── step_services_screen.dart    # Etape 2 — Services
│   │       │   │   ├── step_schedule_screen.dart    # Etape 3 — Creneaux
│   │       │   │   └── step_config_screen.dart      # Etape 4 — Config avancee
│   │       │   ├── session_detail_screen.dart       # Ecran 10 (detail + partage)
│   │       │   ├── reservations_list_screen.dart    # Ecran 11
│   │       │   ├── reservation_detail_screen.dart   # Ecran 12
│   │       │   ├── dashboard_screen.dart            # Ecran 13
│   │       │   └── payout_screen.dart               # Ecran 14
│   │       └── widgets/
│   │           ├── session_form_widgets.dart
│   │           ├── reservation_action_buttons.dart
│   │           ├── stats_chart_widget.dart
│   │           └── share_options_widget.dart
│   │
│   ├── booker/
│   │   ├── providers/
│   │   │   ├── explore_provider.dart
│   │   │   ├── search_provider.dart
│   │   │   ├── booking_provider.dart
│   │   │   ├── booker_reservations_provider.dart
│   │   │   └── favorites_provider.dart
│   │   └── presentation/
│   │       ├── screens/
│   │       │   ├── booker_home_screen.dart           # Ecran 16
│   │       │   ├── search_results_screen.dart        # Ecran 17
│   │       │   ├── session_page_screen.dart          # Ecran 18
│   │       │   ├── booking/
│   │       │   │   ├── select_service_screen.dart    # Ecran 19
│   │       │   │   ├── booking_form_screen.dart      # Ecran 20
│   │       │   │   ├── payment_screen.dart           # Ecran 21
│   │       │   │   └── confirmation_screen.dart      # Ecran 22
│   │       │   ├── my_reservations_screen.dart       # Ecran 23
│   │       │   ├── favorites_screen.dart             # Ecran 24
│   │       │   ├── review_screen.dart                # Ecran 25
│   │       │   └── booker_profile_screen.dart        # Ecran 26
│   │       └── widgets/
│   │           ├── category_grid.dart
│   │           ├── session_list_tile.dart
│   │           ├── booking_summary.dart
│   │           └── payment_method_selector.dart
│   │
│   └── notifications/
│       ├── providers/
│       │   └── notifications_provider.dart
│       └── presentation/
│           └── screens/
│               └── notifications_screen.dart
│
└── generated/                              # Fichiers generes (freezed, json_serializable)
```

---

## 2. Couches et Responsabilites

### 2.1 Config (`config/`)

Contient toute la configuration de l'application, chargee au demarrage :

| Dossier | Role |
|---------|------|
| `theme/` | Couleurs, typographie, dimensions — un seul endroit pour tout modifier |
| `routes/` | GoRouter avec redirection auth automatique |
| `constants/` | Chemins Firestore, constantes metier, assets |
| `firebase/` | Options Firebase generees |

### 2.2 Core (`core/`)

Utilitaires partages sans dependance Flutter UI :

| Dossier | Role |
|---------|------|
| `extensions/` | Methodes utilitaires sur les types Dart/Flutter |
| `utils/` | Validateurs, formatages, generateurs |
| `exceptions/` | Exceptions metier typees pour un error handling propre |
| `providers/` | Instances Firebase (Firestore, Auth, Storage) en tant que providers Riverpod |

### 2.3 Shared (`shared/`)

**Composants UI reuitlisables** prefixes `bm_` (BookMe) :

- Tous les widgets sont **sans logique metier** — ils recoivent des donnees et emettent des callbacks
- Tous respectent le **theme** defini dans `config/theme/`
- Organises par categorie (buttons, inputs, cards, feedback, layout, media, rating, calendar)
- Chaque widget a des **parametres configurables** (couleur, taille, style) avec des defaults issus du theme

### 2.4 Data / Datamodel (`data/Datamodel/`)

**Conserve tel quel** — les modeles Freezed existants avec serialisation JSON.

### 2.5 Services (`services/`)

Couche d'acces aux donnees et services externes. **Aucune logique UI**.

#### Base Firestore Service (generique)

```dart
abstract class BaseFirestoreService<T> {
  final FirebaseFirestore firestore;
  final String collectionPath;

  BaseFirestoreService({required this.firestore, required this.collectionPath});

  CollectionReference<T> get collection;

  Future<T?> getById(String id);
  Future<List<T>> getAll({Query<T> Function(Query<T>)? queryBuilder});
  Stream<List<T>> watchAll({Query<T> Function(Query<T>)? queryBuilder});
  Stream<T?> watchById(String id);
  Future<void> create(String id, T data);
  Future<void> update(String id, Map<String, dynamic> data);
  Future<void> delete(String id);
}
```

Chaque service specifique herite de ce base et ajoute des methodes metier :

```dart
class SessionFirestoreService extends BaseFirestoreService<Session> {
  // Methodes specifiques
  Stream<List<Session>> watchByCreator(String creatorId);
  Stream<List<Session>> watchPublicBySector(Sector sector);
  Future<Session?> getByUniqueUrl(String url);
  Stream<List<Service>> watchServices(String sessionId);
  Stream<List<TimeSlot>> watchAvailableSlots(String sessionId, DateTime date);
}
```

### 2.6 Features (`features/`)

Organisees par **domaine fonctionnel** (auth, creator, booker, notifications).

Chaque feature contient :

| Dossier | Contenu | Role |
|---------|---------|------|
| `providers/` | Riverpod Notifiers + Providers | Logique UI, appel des services, gestion d'etat |
| `presentation/screens/` | Pages (ConsumerWidget) | Affichage, navigation |
| `presentation/widgets/` | Widgets specifiques a la feature | Composants non reuitlisables en dehors de la feature |

---

## 3. Structure Firestore

### 3.1 Collections

```
firestore-root/
├── users/                          # Collection principale
│   └── {userId}/
│       ├── ... (champs User)
│       └── creatorProfile/         # Sous-collection (1 doc max)
│           └── {profileId}/
│
├── sessions/                       # Collection principale
│   └── {sessionId}/
│       ├── ... (champs Session)
│       ├── services/               # Sous-collection
│       │   └── {serviceId}/
│       ├── weeklySchedules/        # Sous-collection
│       │   └── {scheduleId}/
│       ├── unavailabilities/       # Sous-collection
│       │   └── {periodId}/
│       └── timeSlots/              # Sous-collection
│           └── {slotId}/
│
├── reservations/                   # Collection principale
│   └── {reservationId}/
│       ├── ... (champs Reservation)
│       ├── services/               # Sous-collection (services reserves)
│       │   └── {resServiceId}/
│       └── sectorData/             # Sous-collection (1 doc max)
│           └── {dataId}/
│
├── payments/                       # Collection principale
│   └── {paymentId}/
│
├── payouts/                        # Collection principale
│   └── {payoutId}/
│
├── reviews/                        # Collection principale
│   └── {reviewId}/
│
├── favorites/                      # Collection principale
│   └── {favoriteId}/
│
├── notifications/                  # Collection principale
│   └── {notificationId}/
│
└── platformConfig/                 # Collection principale
    └── {configKey}/
```

### 3.2 Chemins Centralises

```dart
// firestore_paths.dart
class FirestorePaths {
  static const users = 'users';
  static String creatorProfile(String userId) => 'users/$userId/creatorProfile';

  static const sessions = 'sessions';
  static String services(String sessionId) => 'sessions/$sessionId/services';
  static String weeklySchedules(String sessionId) => 'sessions/$sessionId/weeklySchedules';
  static String unavailabilities(String sessionId) => 'sessions/$sessionId/unavailabilities';
  static String timeSlots(String sessionId) => 'sessions/$sessionId/timeSlots';

  static const reservations = 'reservations';
  static String reservationServices(String resId) => 'reservations/$resId/services';
  static String sectorData(String resId) => 'reservations/$resId/sectorData';

  static const payments = 'payments';
  static const payouts = 'payouts';
  static const reviews = 'reviews';
  static const favorites = 'favorites';
  static const notifications = 'notifications';
  static const platformConfig = 'platformConfig';
}
```

---

## 4. Gestion d'Etat — Riverpod

### 4.1 Providers Firebase (core)

```dart
// firebase_providers.dart
@riverpod
FirebaseFirestore firestore(Ref ref) => FirebaseFirestore.instance;

@riverpod
FirebaseAuth firebaseAuth(Ref ref) => FirebaseAuth.instance;

@riverpod
FirebaseStorage firebaseStorage(Ref ref) => FirebaseStorage.instance;
```

### 4.2 Providers Services (core)

```dart
// shared_providers.dart
@riverpod
AuthService authService(Ref ref) => AuthService(ref.watch(firebaseAuthProvider));

@riverpod
UserFirestoreService userService(Ref ref) =>
    UserFirestoreService(firestore: ref.watch(firestoreProvider));

@riverpod
SessionFirestoreService sessionService(Ref ref) =>
    SessionFirestoreService(firestore: ref.watch(firestoreProvider));

// ... un provider par service
```

### 4.3 Providers Features (par feature)

```dart
// Exemple : creator_sessions_provider.dart
@riverpod
Stream<List<Session>> creatorSessions(Ref ref) {
  final userId = ref.watch(currentUserProvider)?.id;
  if (userId == null) return Stream.value([]);
  return ref.watch(sessionServiceProvider).watchByCreator(userId);
}

// Exemple : booking_provider.dart (controller avec etat mutable)
@riverpod
class BookingController extends _$BookingController {
  @override
  FutureOr<void> build() {}

  Future<void> createReservation({
    required String sessionId,
    required String slotId,
    required List<String> serviceIds,
    required String notes,
  }) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final reservationService = ref.read(reservationServiceProvider);
      // ... logique de creation
    });
  }
}
```

---

## 5. Theme & Composants Reuitlisables

### 5.1 Configuration du Theme

```dart
// app_colors.dart
class AppColors {
  static const primary = Color(0xFF...);      // Couleur principale BookMe
  static const secondary = Color(0xFF...);
  static const surface = Color(0xFF...);
  static const error = Color(0xFF...);
  static const success = Color(0xFF...);
  static const warning = Color(0xFF...);
  static const textPrimary = Color(0xFF...);
  static const textSecondary = Color(0xFF...);
  static const divider = Color(0xFF...);
  static const background = Color(0xFF...);

  // Couleurs par secteur
  static const sectorColors = {
    Sector.hotellerie: Color(0xFF...),
    Sector.restauration: Color(0xFF...),
    // ...
  };
}

// app_dimensions.dart
class AppDimensions {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;
  static const double xxl = 48;

  static const double radiusSm = 8;
  static const double radiusMd = 12;
  static const double radiusLg = 16;
  static const double radiusXl = 24;

  static const double iconSm = 16;
  static const double iconMd = 24;
  static const double iconLg = 32;

  static const double buttonHeight = 48;
  static const double inputHeight = 52;
  static const double cardElevation = 2;
}
```

### 5.2 Approche Composants

Tous les composants partagees suivent ce pattern :

```dart
class BmPrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;
  final IconData? icon;

  const BmPrimaryButton({
    super.key,
    required this.label,
    this.onPressed,
    this.isLoading = false,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // Utilise theme + AppDimensions pour le style
    // ...
  }
}
```

**Principes** :
- Prefixe `Bm` pour tous les composants BookMe
- Parametres optionnels avec defaults du theme
- `const` constructors partout
- Pas de logique metier — uniquement affichage + callbacks

---

## 6. Routing — GoRouter

```dart
// app_router.dart
@riverpod
GoRouter appRouter(Ref ref) {
  final authState = ref.watch(authStateProvider);
  final userRole = ref.watch(currentUserRoleProvider);

  return GoRouter(
    initialLocation: '/',
    redirect: (context, state) {
      final isLoggedIn = authState.valueOrNull != null;
      final isAuthRoute = state.matchedLocation.startsWith('/auth');

      if (!isLoggedIn && !isAuthRoute) return '/auth/splash';
      if (isLoggedIn && isAuthRoute) {
        return userRole == UserRole.creator ? '/creator' : '/booker';
      }
      return null;
    },
    routes: [
      // Auth routes
      GoRoute(path: '/auth/splash', builder: (_, __) => const SplashScreen()),
      GoRoute(path: '/auth/onboarding', builder: (_, __) => const OnboardingScreen()),
      GoRoute(path: '/auth/login', builder: (_, __) => const LoginScreen()),
      // ...

      // Creator routes (ShellRoute avec bottom nav)
      ShellRoute(
        builder: (_, __, child) => CreatorShell(child: child),
        routes: [
          GoRoute(path: '/creator', builder: (_, __) => const CreatorHomeScreen()),
          GoRoute(path: '/creator/session/create', builder: (_, __) => const SessionCreateScreen()),
          GoRoute(path: '/creator/session/:id', builder: (_, state) => SessionDetailScreen(id: state.pathParameters['id']!)),
          // ...
        ],
      ),

      // Booker routes (ShellRoute avec bottom nav)
      ShellRoute(
        builder: (_, __, child) => BookerShell(child: child),
        routes: [
          GoRoute(path: '/booker', builder: (_, __) => const BookerHomeScreen()),
          GoRoute(path: '/booker/session/:id', builder: (_, state) => SessionPageScreen(id: state.pathParameters['id']!)),
          // ...
        ],
      ),
    ],
  );
}
```

---

## 7. Flux de Donnees (Diagramme)

```
┌──────────────┐     ┌──────────────┐     ┌──────────────────────┐     ┌─────────────┐
│   UI Screen  │────▶│   Provider   │────▶│  Firestore Service   │────▶│  Firestore   │
│ (Consumer)   │     │  (Notifier)  │     │  (withConverter)     │     │  (Cloud)     │
│              │◀────│              │◀────│                      │◀────│              │
└──────────────┘     └──────────────┘     └──────────────────────┘     └─────────────┘
       │                    │                       │
       │              ref.watch /              Utilise les
       │              ref.read               modeles Freezed
       │                    │               (fromJson/toJson)
       ▼                    ▼                       │
┌──────────────┐     ┌──────────────┐               │
│  Shared      │     │  Auth/Storage│               │
│  Widgets     │     │  Services    │───────────────┘
│  (Bm*)       │     │              │
└──────────────┘     └──────────────┘
```

**Flux typique — Reservant consulte une session :**

1. `SessionPageScreen` → `ref.watch(sessionDetailProvider(sessionId))`
2. `sessionDetailProvider` → `sessionService.watchById(sessionId)`
3. `SessionFirestoreService.watchById()` → `collection.doc(id).snapshots()` (avec `withConverter`)
4. Firestore renvoie un snapshot → converti en `Session` via `fromJson`
5. Le provider emet le `Session` → l'UI se reconstruit

---

## 8. Dependances a Ajouter (pubspec.yaml)

```yaml
dependencies:
  # State Management
  flutter_riverpod: ^2.6.1
  riverpod_annotation: ^2.6.1

  # Routing
  go_router: ^14.8.1

  # Firebase
  firebase_core: ^3.9.0
  cloud_firestore: ^5.6.0
  firebase_auth: ^5.4.0
  firebase_storage: ^12.4.0
  firebase_messaging: ^15.2.0

  # UI
  cached_network_image: ^3.4.1
  image_picker: ^1.1.2
  qr_flutter: ^4.1.0

  # Utils
  url_launcher: ^6.3.1
  share_plus: ^10.1.4
  geolocator: ^13.0.2
  intl: ^0.19.0

dev_dependencies:
  riverpod_generator: ^2.6.3
  build_runner: ^2.4.13
  custom_lint: ^0.7.0
  riverpod_lint: ^2.6.3
```

---

## 9. Regles de Developpement

| Regle | Detail |
|-------|--------|
| **Nommage fichiers** | `snake_case.dart` |
| **Nommage classes** | `PascalCase` |
| **Prefixe composants** | `Bm` pour tous les widgets partages |
| **1 classe publique / fichier** | Maximum |
| **Widgets < 100 lignes** | Extraire en sous-widgets si depasse |
| **const partout** | Utiliser `const` constructors systematiquement |
| **Pas de logique dans les widgets** | Toute logique dans les providers/services |
| **Services stateless** | Les services ne gardent aucun etat — tout passe par Firestore |
| **withConverter obligatoire** | Tout acces Firestore utilise `withConverter` pour le typage |
| **AsyncValue.when** | Toujours gerer les 3 etats (data, loading, error) dans l'UI |

---

## 10. Ordre d'Implementation Recommande

| Phase | Contenu |
|-------|---------|
| **Phase 1** | `config/` + `core/` + `shared/widgets/` (fondations) |
| **Phase 2** | `services/firestore/base` + `services/auth/` (infrastructure) |
| **Phase 3** | `features/auth/` (inscription, connexion, selection role) |
| **Phase 4** | `features/creator/` (profil, creation session, gestion) |
| **Phase 5** | `features/booker/` (exploration, reservation, paiement) |
| **Phase 6** | `features/notifications/` + integration FCM |
| **Phase 7** | Polissage, tests, optimisations |

---

*Document genere le 14 mars 2026 — BookMe Architecture Technique*
