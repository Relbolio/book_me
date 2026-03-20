# Implementation Plan — Booker Home, Search & Navigation

**Spec source:** `_specs/booker-home-search.md`
**User stories:** US-120, US-121, US-122, US-123, US-130, US-131, US-132, US-133, US-031
**Branch:** `claude/feature/booker-home-search`

---

## Context

Phase 3 — Reservant Core. L'objectif est d'implementer l'accueil du reservant (grille categories, sessions a proximite, sessions en vedette), l'ecran de recherche avec filtres combinables, la bottom tab bar du reservant, et le mecanisme de bascule createur/reservant. Les ecrans existent comme placeholders (TODO). Les providers de base (`searchProvider`, `publicSessionsBySectorProvider`, `favoritesProvider`) existent mais doivent etre completes. Le rendu des cartes doit s'adapter au secteur d'activite (label prix, icone, sous-titre).

---

## Current code state

| Element | Status | File |
|---|---|---|
| BookerHomeScreen | Placeholder (TODO) | `features/booker/presentation/screens/booker_home_screen.dart` |
| SearchResultsScreen | Placeholder (TODO) | `features/booker/presentation/screens/search_results_screen.dart` |
| searchProvider (query/sector/city) | OK — basique | `features/booker/providers/search_provider.dart` |
| publicSessionsBySectorProvider | OK — BUG filtre visibility duplique | `features/booker/providers/explore_provider.dart` |
| favoritesProvider + controller | OK | `features/booker/providers/favorites_provider.dart` |
| bookerReservationsProvider | OK | `features/booker/providers/booker_reservations_provider.dart` |
| activeModeProvider | OK | `features/auth/providers/active_mode_provider.dart` |
| BmBottomTabBar | OK — supporte fabIcon | `shared/widgets/layout/bm_bottom_tab_bar.dart` |
| BmSearchBar | OK — supporte readOnly | `shared/widgets/inputs/bm_search_bar.dart` |
| BmCategoryItem | OK — emoji + label + isSelected | `shared/widgets/selection/bm_category_item.dart` |
| BmSessionItem | OK — icon + title + meta + price | `shared/widgets/cards/bm_session_item.dart` |
| BmSectionHeader | OK — title + actionLabel | `shared/widgets/layout/bm_section_header.dart` |
| BmFilterChip | OK — label + onRemove | `shared/widgets/selection/bm_filter_chip.dart` |
| BmRoleSwitcher | OK | `shared/widgets/cards/bm_role_switcher.dart` |
| BmTopBar | OK — greeting + actions | `shared/widgets/layout/bm_top_bar.dart` |
| BmBadge | OK — variants green/amber/red/blue | `shared/widgets/feedback/bm_badge.dart` |
| BmCard | OK — glassmorphism | `shared/widgets/cards/bm_card.dart` |
| BmFeaturedSessionCard | Missing | A creer dans `shared/widgets/cards/` |
| BmSelectField | Missing | A creer dans `shared/widgets/inputs/` |
| BookerTabNavigation | Missing | A creer dans `features/booker/providers/` |
| SearchResultsProvider | Missing | A creer dans `features/booker/providers/` |
| NearbySessionsProvider | Missing | A creer dans `features/booker/providers/` |
| FeaturedSessionsProvider | Missing | A creer dans `features/booker/providers/` |
| LocationService | Missing | A creer dans `services/location/` |
| Session.latitude/longitude | Missing | A ajouter au modele Session |
| Geolocation constants | Missing | A ajouter dans `config/constants/` |
| Booker routes (GoRouter) | OK — routes plates | `config/routes/app_router.dart` |
| RouteNames booker | OK | `config/routes/route_names.dart` |
| SectorConfigRegistry | OK | `data/Datamodel/sector_config/sector_config_registry.dart` |
| geolocator package | OK — v14.0.2 dans pubspec | `pubspec.yaml` |
| Firestore search methods | Missing | A ajouter dans `services/firestore/session_firestore_service.dart` |

---

## Implementation steps

### Step 1 — Ajouter les champs de geolocalisation au modele Session

- [ ] Ajouter `double? latitude` et `double? longitude` au modele Session (Freezed)
- [ ] Regenerer le code avec `dart run build_runner build --delete-conflicting-outputs`
- [ ] Mettre a jour `specs/BOOKME_DATA_MODEL.md` pour documenter les nouveaux champs
- [ ] Note : les sessions existantes auront latitude/longitude null — les exclure de "A proximite"

### Step 2 — Ajouter les constantes de geolocalisation

- [ ] Ajouter dans `config/constants/app_constants.dart` :
  - `defaultSearchRadiusKm = 10.0`
  - `searchRadiusOptions = [5.0, 10.0, 25.0, 50.0]`
  - `nearbySessionsLimit = 10`
  - `featuredSessionsMin = 3`
  - `featuredSessionsMax = 6`
  - `searchDebounceMs = 300`
  - `searchPageSize = 20`

### Step 3 — Creer le LocationService

- [ ] Creer `services/location/location_service.dart`
  - Wrapper autour du package `geolocator` (deja en dependency)
  - Methodes : `checkPermission()`, `requestPermission()`, `getCurrentPosition()`, `calculateDistance(lat1, lng1, lat2, lng2)`
  - Retourne un objet simple `({double latitude, double longitude})` ou null si permission refusee
- [ ] Creer le provider Riverpod `locationServiceProvider` dans `core/providers/shared_providers.dart`

### Step 4 — Corriger et etendre le SessionFirestoreService

- [ ] Corriger le BUG dans `watchPublicBySector()` : le premier `.where('visibility', ...)` devrait etre `.where('sector', isEqualTo: sector.name)`
- [ ] Ajouter methode `watchPublicSessions()` — toutes sessions publiques publiees (sans filtre secteur)
- [ ] Ajouter methode `watchFeaturedSessions({int limit})` — sessions publiees triees par `averageRating` desc, limitees a 6
- [ ] Ajouter methode `searchPublicSessions({String? query, Sector? sector, String? city, int limit, DocumentSnapshot? startAfter})` — recherche paginee avec filtres combinables
- [ ] Note : la recherche full-text sera basique (startsWith sur nom) pour V1 — Algolia est hors scope

### Step 5 — Ajouter les traductions i18n

- [ ] Ajouter dans `app_fr.arb` et `app_en.arb` les cles manquantes :
  - Accueil : `categories`, `seeAll`, `nearbySection`, `featuredSection`, `welcomeBooker`
  - Geolocation : `enableLocation`, `locationDenied`, `locationDeniedMessage`, `kmAway`, `withinRadius`
  - Recherche : `noResults`, `noResultsFor`, `resultsCount`, `filterCategory`, `filterPrice`, `filterRating`, `filterSort`, `filterCity`, `allCategories`
  - Tri : `sortRelevance`, `sortRating`, `sortPriceAsc`, `sortPriceDesc`, `sortDistance`
  - Prix par secteur : `pricePerNight`, `pricePerSession`, `pricePerPerson`, `pricePerGroup`, `pricePerHour`, `priceOnQuote`, `priceFrom`
  - Fourchettes de prix : `priceRangeAll`, `priceRange1`, `priceRange2`, `priceRange3`, `priceRange4`
  - Notes minimum : `ratingAll`, `ratingMin`
  - Tab bar : `tabExplore`, `tabReservations`
  - Role : `bookerMode`, `switchToCreator`, `switchToBooker`
- [ ] Executer `flutter gen-l10n`

### Step 6 — Creer les providers booker manquants

- [ ] Creer `features/booker/providers/booker_tab_navigation.dart`
  - Classe statique `BookerTabNavigation` (meme pattern que `CreatorTabNavigation`)
  - 4 onglets : Accueil (index 0), Explorer (index 1), Reservations (index 2), Profil (index 3)
  - FAB : navigue vers SearchResultsScreen
  - `currentIndex(context)` determine l'onglet actif selon la route
  - `onTabTap(context, index)` navigue vers la route correspondante
  - `onFabTap(context)` push vers `/booker/search`

- [ ] Creer `features/booker/providers/location_provider.dart`
  - `userLocationProvider` : AsyncProvider qui demande la permission et retourne la position GPS
  - Gere les cas : permission accordee, refusee, service desactive

- [ ] Creer `features/booker/providers/nearby_sessions_provider.dart`
  - `nearbySessionsProvider` : depend de `userLocationProvider` et des sessions publiques
  - Filtre les sessions avec lat/lng non null et `reservationType != en_ligne`
  - Calcule la distance et trie par proximite
  - Limite a `nearbySessionsLimit` resultats

- [ ] Creer `features/booker/providers/featured_sessions_provider.dart`
  - `featuredSessionsProvider` : StreamProvider des sessions les mieux notees/plus reservees
  - Limite entre 3 et 6 resultats

- [ ] Etendre `features/booker/providers/search_provider.dart`
  - Ajouter a `SearchState` : `priceRange`, `minRating`, `sortBy` (enum `SearchSortBy`)
  - Ajouter methodes : `updatePriceRange()`, `updateMinRating()`, `updateSortBy()`, `resetFilters()`
  - Creer `searchResultsProvider` : FutureProvider qui combine les filtres et interroge Firestore avec pagination
  - Creer `searchResultsCountProvider` : Provider du nombre total de resultats
  - Creer `paginatedSearchProvider` : Notifier pour le scroll infini (pattern similaire a `paginatedSessionsProvider` du createur)

### Step 7 — Creer le helper d'affichage specifique par secteur

- [ ] Creer `features/booker/presentation/helpers/sector_display_helper.dart`
  - `sectorEmoji(Sector)` : retourne l'emoji associe (utilise dans BmCategoryItem)
  - `sectorIconColor(Sector, AppColors)` : retourne la couleur dim du fond d'icone (amber-dim pour beaute, green-dim pour medical, red-dim pour restauration, blue-dim pour formation, etc.)
  - `sectorPriceLabel(Sector, int? price, AppLocalizations)` : retourne le label prix formate ("5 000 F/nuit", "3 000 F/seance", "Sur devis", etc.) en utilisant `SectorConfigRegistry.getConfig(sector).pricingMode`
  - `sectorIcon(Sector)` : retourne l'IconData Material associe au secteur

### Step 8 — Creer les nouveaux composants shared (BmFeaturedSessionCard + BmSelectField)

- [ ] **Deleguer au `design-ui` agent** la creation de :
  - `shared/widgets/cards/bm_featured_session_card.dart` — Carte session en vedette
    - BmCard avec padding zero + Clip.antiAlias
    - Image 100px en haut (BmCoverImage ou gradient placeholder adapte dark/light)
    - Bloc contenu en bas (12px/14px padding) : titre bodySemibold, sous-titre "prix . categorie" bodyXs steel
    - Props : `title`, `subtitle`, `imageUrl?`, `onTap`
  - `shared/widgets/inputs/bm_select_field.dart` — Dropdown theme-aware
    - Style identique a BmTextField (night-light bg, glass border, radius-xs)
    - Wraps DropdownButtonFormField<T>
    - Props : `label?`, `value`, `items` (List<DropdownMenuItem<T>>), `onChanged`, `hint?`

### Step 9 — Implementer le BookerHomeScreen

- [ ] **Deleguer au `design-ui` agent** l'implementation de `BookerHomeScreen` :
  - Scaffold avec `BmBottomTabBar` (booker config : Accueil, Explorer, [FAB search], Reservations, Profil)
  - Body : `SingleChildScrollView` dans `BmContentConstraint`
  - Sections dans l'ordre :
    1. `BmTopBar` avec greeting utilisateur + badge "Reservant" (BmBadge blue) + icone notification
    2. `BmSearchBar(readOnly: true, onTap: → navigate to search)` avec mb 20px
    3. `BmSectionHeader` "Categories" + GridView.count(crossAxisCount: 3, gap: 10) avec 9 `BmCategoryItem` — chaque tap navigue vers SearchResultsScreen avec sector pre-selectionne
    4. `BmSectionHeader` "A proximite" + `_NearbySessionsList` widget (extrait) :
       - Consomme `nearbySessionsProvider` et `userLocationProvider`
       - Si permission refusee : message BmCard invitant a activer la localisation
       - Si OK : liste de `BmSessionItem` avec icone coloree par secteur + distance en meta
    5. `BmSectionHeader` "En vedette" + `_FeaturedSessionsList` widget (extrait) :
       - Consomme `featuredSessionsProvider`
       - Liste de `BmFeaturedSessionCard` (3-6 items)
       - Chaque tap navigue vers `/booker/session/:id`
- [ ] Extraire les sous-widgets dans `features/booker/presentation/widgets/` pour respecter la regle ~100 lignes :
  - `booker_categories_grid.dart`
  - `booker_nearby_section.dart`
  - `booker_featured_section.dart`

### Step 10 — Implementer le SearchResultsScreen

- [ ] **Deleguer au `design-ui` agent** l'implementation de `SearchResultsScreen` :
  - Scaffold avec `BmBottomTabBar` (meme config booker)
  - AppBar custom : `BmIconButton` retour + titre "Resultats" (ou nom categorie si pre-filtre)
  - Body : `CustomScrollView` avec slivers :
    1. `BmSearchBar(autofocus: true)` avec debounce 300ms via Timer
    2. Row de `BmFilterChip` pour les filtres actifs (Wrap, gap 8px)
    3. Panel filtres dans `BmCard` (collapsible) :
       - `BmSelectField` categorie (9 secteurs + "Toutes")
       - `BmTextField` ville
       - `BmSelectField` fourchette de prix
       - `BmSelectField` note minimum
       - `BmSelectField` tri (pertinence, note, prix asc, prix desc, distance)
    4. `BmSectionHeader` "Resultats" + compteur
    5. `SliverList` de `BmSessionItem` avec bouton favori (coeur) en trailing
    6. Skeleton loader pendant chargement (shimmer effect)
    7. Message "Aucun resultat pour [terme]" si liste vide
    8. Scroll infini : `ScrollController` + listener pour charger le batch suivant
- [ ] Extraire les sous-widgets :
  - `search_filter_panel.dart` — panel des 5 filtres
  - `search_results_list.dart` — liste paginee avec skeleton/empty state
  - `search_active_filters.dart` — row de filter chips actifs

### Step 11 — Integrer la bascule createur/reservant dans la navigation

- [ ] Verifier que `activeModeProvider` fonctionne correctement avec `switchMode()`
- [ ] Dans `app_router.dart`, utiliser `activeModeProvider` pour diriger vers `/creator` ou `/booker` apres login selon le mode actif
- [ ] Verifier que `BmRoleSwitcher` est integre dans `BookerProfileScreen` (ou a minima dans un ecran accessible)
- [ ] S'assurer que le switch mode redirige vers l'accueil du mode cible (`context.go(RouteNames.creatorHome)` ou `context.go(RouteNames.bookerHome)`)
- [ ] Tester que les donnees des deux espaces sont preservees (pas de perte d'etat Riverpod lors du switch)

### Step 12 — Verification et analyse statique

- [ ] Executer `flutter analyze` — zero erreurs
- [ ] Executer `flutter test` — tous les tests passent
- [ ] Verifier manuellement :
  - L'accueil affiche search bar + grille 9 categories + sections A proximite / En vedette
  - Le tap sur une categorie navigue vers resultats avec filtre pre-selectionne
  - La recherche avec debounce retourne les resultats filtres
  - Les filtres se combinent correctement
  - Le scroll infini charge les batches suivants
  - Le message "Aucun resultat" s'affiche quand la liste est vide
  - Le skeleton loader s'affiche pendant le chargement
  - Le bouton favori fonctionne
  - La bottom tab bar booker affiche 4 onglets + FAB recherche
  - La bascule createur/reservant change la navigation sans re-connexion
  - Le rendu des cartes s'adapte au secteur (label prix, icone, sous-titre)
  - Le comportement quand la geolocalisation est refusee (message d'invitation)
  - Dark mode et light mode sur les deux ecrans

### Step 13 — Revue complete et rapport de couverture

- [ ] **Revue systematique de chaque critere d'acceptation** — parcourir un a un tous les CA des user stories couverts (US-120 CA1-CA5, US-121 CA1-CA3, US-122 CA1-CA5, US-123 CA1-CA4, US-130 CA1-CA5, US-131 CA1-CA5, US-132 CA1-CA5, US-133 CA1-CA6, US-031 CA1-CA4) et verifier que chacun est implemente
- [ ] **Rapport de couverture** a generer sous forme de tableau :

| US | CA | Description | Status | Notes |
|---|---|---|---|---|
| US-120 | CA1 | Barre de recherche prominente | ? | |
| US-120 | CA2 | Grille 9 categories | ? | |
| US-120 | CA3 | Section A proximite | ? | |
| US-120 | CA4 | Section En vedette | ? | |
| US-120 | CA5 | Carte session : image, nom, createur, note, prix | ? | |
| US-121 | CA1 | 9 categories cliquables | ? | |
| US-121 | CA2 | Redirection vers resultats filtres | ? | |
| US-121 | CA3 | Nom categorie en titre | ? | |
| US-122 | CA1 | Demande permission geolocalisation | ? | |
| US-122 | CA2 | Tri par distance | ? | |
| US-122 | CA3 | Distance approximative affichee | ? | |
| US-122 | CA4 | Message si geo refusee | ? | |
| US-122 | CA5 | Sessions en ligne exclues du A proximite | ? | |
| US-123 | CA1 | Section En vedette avec meilleures sessions | ? | |
| US-123 | CA2 | Cartes : image, nom, createur, note, avis | ? | |
| US-123 | CA3 | Clic ouvre detail session | ? | |
| US-123 | CA4 | Entre 3 et 6 sessions | ? | |
| US-130 | CA1 | Barre de recherche depuis accueil et resultats | ? | |
| US-130 | CA2 | Recherche sur nom, business, service, description | ? | |
| US-130 | CA3 | Resultats en temps reel (debounce 300ms) | ? | |
| US-130 | CA4 | Message aucun resultat | ? | |
| US-130 | CA5 | Termes recents suggeres | Hors scope V1 | Differe |
| US-131 | CA1 | Filtre categorie disponible | ? | |
| US-131 | CA2 | 9 secteurs listees | ? | |
| US-131 | CA3 | Combinable avec autres filtres | ? | |
| US-131 | CA4 | Mise a jour instantanee | ? | |
| US-131 | CA5 | Nombre resultats par categorie | ? | |
| US-132 | CA1 | Filtre localisation disponible | ? | |
| US-132 | CA2 | Filtre par proximite GPS ou ville | ? | |
| US-132 | CA3 | Selecteur de rayon (5, 10, 25, 50 km) | ? | |
| US-132 | CA4 | Saisie ville (sans autocompletion Google V1) | ? | |
| US-132 | CA5 | Combinable avec autres filtres | ? | |
| US-133 | CA1 | Cartes resultats : image, nom, createur, note, prix | ? | |
| US-133 | CA2 | Nombre total de resultats | ? | |
| US-133 | CA3 | Triable : pertinence, note, prix, distance | ? | |
| US-133 | CA4 | Carte cliquable → detail session | ? | |
| US-133 | CA5 | Bouton favori sur chaque carte | ? | |
| US-133 | CA6 | Scroll infini | ? | |
| US-031 | CA1 | Mecanisme de bascule disponible | ? | |
| US-031 | CA2 | Pas de re-connexion | ? | |
| US-031 | CA3 | Navigation s'adapte au mode actif | ? | |
| US-031 | CA4 | Donnees preservees lors du basculement | ? | |

- [ ] Identifier les ecarts et creer des issues/TODOs pour les points non couverts
- [ ] Verifier la coherence i18n : toutes les chaines utilisateur passent par context.l10n
- [ ] Verifier la coherence design : dark/light mode fonctionne sur tous les composants
- [ ] Verifier que `flutter analyze` reste a zero erreurs apres toutes les modifications

---

## Files to create / modify

### New files

| File | Description |
|---|---|
| `services/location/location_service.dart` | Wrapper geolocator : permissions, position, distance |
| `features/booker/providers/booker_tab_navigation.dart` | Navigation bottom tab bar booker (pattern CreatorTabNavigation) |
| `features/booker/providers/location_provider.dart` | Provider position GPS utilisateur |
| `features/booker/providers/nearby_sessions_provider.dart` | Sessions a proximite triees par distance |
| `features/booker/providers/featured_sessions_provider.dart` | Sessions en vedette (mieux notees) |
| `features/booker/presentation/helpers/sector_display_helper.dart` | Helper affichage specifique par secteur (emoji, couleur, label prix, icone) |
| `features/booker/presentation/widgets/booker_categories_grid.dart` | Grille 3x3 des 9 categories |
| `features/booker/presentation/widgets/booker_nearby_section.dart` | Section A proximite avec gestion permission |
| `features/booker/presentation/widgets/booker_featured_section.dart` | Section En vedette |
| `features/booker/presentation/widgets/search_filter_panel.dart` | Panel des 5 filtres (categorie, ville, prix, note, tri) |
| `features/booker/presentation/widgets/search_results_list.dart` | Liste paginee avec skeleton/empty state |
| `features/booker/presentation/widgets/search_active_filters.dart` | Row de filter chips actifs |
| `shared/widgets/cards/bm_featured_session_card.dart` | Carte session en vedette (image + titre + sous-titre) |
| `shared/widgets/inputs/bm_select_field.dart` | Dropdown theme-aware (style BmTextField) |

### Files to modify

| File | Modification |
|---|---|
| `data/Datamodel/models/session.dart` | Ajouter `double? latitude`, `double? longitude` |
| `config/constants/app_constants.dart` | Ajouter constantes geolocalisation et recherche |
| `services/firestore/session_firestore_service.dart` | Corriger bug watchPublicBySector + ajouter methodes search/featured/public |
| `features/booker/providers/search_provider.dart` | Etendre SearchState (priceRange, minRating, sortBy) + ajouter searchResultsProvider paginee |
| `features/booker/providers/explore_provider.dart` | Ajouter commentaire sur le fix du bug |
| `features/booker/presentation/screens/booker_home_screen.dart` | Implementer l'ecran complet |
| `features/booker/presentation/screens/search_results_screen.dart` | Implementer l'ecran complet |
| `l10n/app_fr.arb` | Ajouter ~40 cles de traduction |
| `l10n/app_en.arb` | Ajouter ~40 cles de traduction |
| `core/providers/shared_providers.dart` | Ajouter locationServiceProvider |
| `specs/BOOKME_DATA_MODEL.md` | Documenter latitude/longitude sur Session |

### Read-only files (reference)

- `features/creator/providers/creator_tab_navigation.dart` — pattern a reproduire
- `features/auth/providers/active_mode_provider.dart` — logique bascule
- `features/auth/providers/auth_provider.dart` — user profile / role
- `data/Datamodel/sector_config/sector_config_registry.dart` — config par secteur
- `data/Datamodel/sector_config/sector_config.dart` — interface SectorConfig + PricingMode
- `data/Datamodel/enums/sector.dart` — 9 secteurs
- `config/routes/app_router.dart` — routes existantes
- `config/routes/route_names.dart` — noms de routes
- `config/theme/app_colors.dart` — palette couleurs
- `config/theme/app_text_styles.dart` — typographie
- `config/theme/app_dimensions.dart` — dimensions et spacing
- `shared/widgets/layout/bm_bottom_tab_bar.dart` — API bottom tab bar
- `shared/widgets/cards/bm_session_item.dart` — API carte session
- `shared/widgets/cards/bm_role_switcher.dart` — API role switcher

---

## Agent delegation

| Agent | Tasks |
|---|---|
| **design-ui** | Step 8 : Creer `BmFeaturedSessionCard` et `BmSelectField` dans shared/widgets/. Step 9 : Implementer `BookerHomeScreen` complet (layout, sections, bottom tab bar). Step 10 : Implementer `SearchResultsScreen` complet (filtres, resultats, skeleton, empty state). Extraire les sous-widgets pour chaque ecran. |
| **flutter-expert** | Step 1 : Modifier modele Session (Freezed + build_runner). Step 3 : Creer LocationService. Step 4 : Corriger et etendre SessionFirestoreService. Step 6 : Creer tous les providers manquants. Step 7 : Creer le sector display helper. Step 11 : Integrer bascule createur/reservant. |
| **code-review** | Step 13 : Revue complete de tout le code implemente, verification de l'architecture, des conventions, et generation du rapport de couverture des criteres d'acceptation. |

---

## Verification

1. `flutter analyze` — zero errors
2. `flutter test` — all tests pass
3. `flutter gen-l10n` — generation sans erreur
4. Accueil reservant : search bar + grille categories + sections A proximite / En vedette
5. Tap categorie → SearchResultsScreen avec filtre pre-selectionne + nom categorie en titre
6. Recherche debounce 300ms + resultats en temps reel
7. Filtres combinables (categorie + ville + prix + note + tri)
8. Scroll infini charge les batches suivants
9. Message "Aucun resultat" quand liste vide
10. Skeleton loader pendant chargement
11. Bouton favori fonctionne sur chaque carte
12. Bottom tab bar booker : 4 onglets + FAB search
13. Bascule createur/reservant sans re-connexion, navigation s'adapte
14. Cartes adaptees au secteur (label prix, icone coloree, sous-titre)
15. Geolocalisation refusee → message d'invitation dans section A proximite
16. Dark mode + light mode sur les deux ecrans
17. Rapport de couverture CA complet (Step 13)

---

## Recommended execution order

```
Step 1  (Session model lat/lng)
  ↓
Step 2  (Constants geolocalisation)
  ↓
Step 3  (LocationService)      ←── en parallele avec ──→  Step 5 (i18n traductions)
  ↓
Step 4  (Fix + extend SessionFirestoreService)
  ↓
Step 6  (Providers booker: tab nav, location, nearby, featured, search extended)
  ↓
Step 7  (Sector display helper)  ←── en parallele avec ──→  Step 8 (BmFeaturedSessionCard + BmSelectField via design-ui)
  ↓
Step 9  (BookerHomeScreen via design-ui)
  ↓
Step 10 (SearchResultsScreen via design-ui)
  ↓
Step 11 (Integration bascule createur/reservant)
  ↓
Step 12 (Verification + analyze + tests)
  ↓
Step 13 (Revue complete + rapport de couverture CA)
```

**Dependances critiques** :
- Steps 1-2 doivent etre faits en premier (le modele Session est utilise partout)
- Step 4 depend de Step 1 (les queries utilisent les nouveaux champs)
- Step 6 depend de Steps 3-4 (les providers consomment les services)
- Steps 9-10 dependent de Steps 6-8 (les ecrans consomment les providers et les composants)
- Step 13 est le dernier step et produit le rapport final de couverture
