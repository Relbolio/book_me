# Booker Home, Search & Navigation

## Status: Draft

## Context

Feature de Phase 3 — Reservant Core, priorite P0. Ce spec couvre les user stories US-120 a US-123 (`userStories/12_accueil_reservant.md`) et US-130 a US-133 (`userStories/13_recherche_filtres.md`), ainsi que la mise en place de la navigation bottom tab du reservant et le mecanisme de bascule createur/reservant (US-031 de `userStories/03_selection_role.md`).

L'objectif est d'implementer l'ecran d'accueil du reservant (Wireframe 04, Screen 1), l'ecran de resultats de recherche avec filtres (Wireframe 04, Screen 2), la bottom tab bar du reservant, et les providers necessaires pour la recherche, la geolocalisation, et l'affichage des sessions publiques.

**Etat actuel du code** :

- `BookerHomeScreen` existe comme placeholder (TODO `Text('Accueil Reservant')`) — `book_me/lib/features/booker/presentation/screens/booker_home_screen.dart`
- `SearchResultsScreen` existe comme placeholder (TODO `Text('Resultats de recherche')`) — `book_me/lib/features/booker/presentation/screens/search_results_screen.dart`
- `publicSessionsBySectorProvider` existe — stream de sessions publiques par secteur — `book_me/lib/features/booker/providers/`
- `searchProvider` existe — etat de recherche (query, sector, city) — `book_me/lib/features/booker/providers/`
- `favoritesProvider` existe — gestion des favoris
- Le modele `Session` a les champs `name`, `description`, `sector`, `visibility`, `status`, `coverImageUrl`, `uniqueUrl` — `book_me/lib/data/Datamodel/models/session.dart`
- Le modele `Service` a `durationMinutes`, `priceInFCFA`, `sectorData` (champs dynamiques par secteur) — `book_me/lib/data/Datamodel/models/service.dart`
- Le modele `CreatorProfile` a `businessName`, `sector`, `physicalAddress`, `averageRating`, `totalReviews` — `book_me/lib/data/Datamodel/models/creator_profile.dart`
- `SectorConfigRegistry` fournit les configurations specifiques par secteur (labels services, champs dynamiques, pricing mode, schedule type) — `book_me/lib/data/Datamodel/sector_config/`
- Les 9 secteurs sont definis dans l'enum `Sector` : hotellerie, restauration, medical, beaute, sport, formation, conseil, servicesDomicile, tourisme
- Les routes `/booker`, `/booker/search`, `/booker/session/:id` existent dans `app_router.dart`
- `BmBottomTabBar` existe avec support 4 tabs + FAB central — `book_me/lib/shared/widgets/layout/bm_bottom_tab_bar.dart`
- `BmSearchBar`, `BmCategoryItem`, `BmSessionItem`, `BmFilterChip`, `BmSectionHeader`, `BmBadge`, `BmCard`, `BmRoleSwitcher` existent dans `shared/widgets/`
- Le creator a sa propre logique de tab navigation dans `creator_tab_navigation.dart`
- L'enum `UserRole` supporte `creator`, `booker`, `dual` — un createur peut basculer vers l'espace reservant

**Prerequis** : L'authentification (Phase 1), la selection du role (US-030), et la creation de sessions par le createur (Phase 2) sont implementees. Au moins une session avec status `published` et visibilite `public_` existe dans Firestore.

## User Stories

### US-120 : Affichage de la page d'accueil reservant

**En tant que** reservant
**Je veux** voir une page d'accueil avec des sessions a decouvrir
**Afin de** trouver facilement un service a reserver

#### Criteres d'acceptation

- CA1 : La page d'accueil affiche une barre de recherche prominente en haut
- CA2 : Les 9 categories (secteurs d'activite) sont affichees sous forme de grille avec icones
- CA3 : Une section "A proximite" affiche les sessions proches de la localisation de l'utilisateur
- CA4 : Une section "En vedette" affiche les sessions populaires ou recentes
- CA5 : Chaque carte de session affiche : image, nom, createur, note, prix a partir de

### US-121 : Navigation par categories

**En tant que** reservant
**Je veux** cliquer sur une categorie pour voir les sessions correspondantes
**Afin de** explorer les services d'un secteur d'activite

#### Criteres d'acceptation

- CA1 : Chaque categorie est cliquable (Hotellerie, Restauration, Medical, Beaute, Sport, Formation, Conseil, Services a Domicile, Tourisme)
- CA2 : Le clic redirige vers la page de resultats filtree par la categorie selectionnee
- CA3 : Le nom de la categorie est affiche en titre de la page de resultats

### US-122 : Sessions a proximite (geolocalisation)

**En tant que** reservant
**Je veux** voir les sessions proches de ma position
**Afin de** trouver des services accessibles geographiquement

#### Criteres d'acceptation

- CA1 : L'application demande la permission de geolocalisation
- CA2 : Les sessions sont triees par distance (plus proches en premier)
- CA3 : La distance approximative est affichee sur chaque carte
- CA4 : Si la geolocalisation est refusee, la section affiche un message invitant a l'activer
- CA5 : Les sessions sans adresse physique (en ligne uniquement) ne sont pas affichees dans cette section

### US-123 : Sessions en vedette

**En tant que** reservant
**Je veux** voir les sessions populaires ou mises en avant
**Afin de** decouvrir des services de qualite

#### Criteres d'acceptation

- CA1 : Une section "En vedette" affiche les sessions les mieux notees ou les plus reservees
- CA2 : Les cartes affichent : image, nom, createur, note moyenne, nombre d'avis
- CA3 : Le clic sur une carte ouvre la page detail de la session
- CA4 : La section affiche entre 3 et 6 sessions

### US-130 : Recherche par mot-cle

**En tant que** reservant
**Je veux** rechercher des sessions par mot-cle
**Afin de** trouver rapidement un service specifique

#### Criteres d'acceptation

- CA1 : Une barre de recherche est accessible depuis l'accueil et la page de resultats
- CA2 : La recherche s'effectue sur : nom de session, nom de business, type de service, description
- CA3 : Les resultats s'affichent en temps reel pendant la saisie (debounce 300ms)
- CA4 : Si aucun resultat, un message "Aucun resultat pour [terme]" s'affiche
- CA5 : Les termes de recherche recents sont suggeres

### US-131 : Filtre par categorie

**En tant que** reservant
**Je veux** filtrer les resultats par categorie (secteur d'activite)
**Afin de** affiner ma recherche a un type de service precis

#### Criteres d'acceptation

- CA1 : Un filtre "Categorie" est disponible sur la page de resultats
- CA2 : Les 9 secteurs sont listees comme options
- CA3 : Le filtre peut etre combine avec d'autres filtres (localisation, mot-cle)
- CA4 : Les resultats se mettent a jour instantanement lors du changement de filtre
- CA5 : Le nombre de resultats par categorie est affiche

### US-132 : Filtre par localisation

**En tant que** reservant
**Je veux** filtrer les resultats par localisation
**Afin de** trouver des services proches de moi ou dans une ville specifique

#### Criteres d'acceptation

- CA1 : Un filtre "Localisation" est disponible sur la page de resultats
- CA2 : Le reservant peut filtrer par : proximite GPS (rayon en km) ou par ville
- CA3 : Un selecteur de rayon est disponible (5 km, 10 km, 25 km, 50 km)
- CA4 : Un champ de saisie de ville est disponible avec autocompletion
- CA5 : Le filtre peut etre combine avec les autres filtres

### US-133 : Affichage des resultats de recherche

**En tant que** reservant
**Je veux** voir les resultats de ma recherche sous forme de liste
**Afin de** comparer les sessions disponibles

#### Criteres d'acceptation

- CA1 : Les resultats sont affiches sous forme de cartes (image, nom, createur, note, prix a partir de)
- CA2 : Le nombre total de resultats est affiche
- CA3 : Les resultats sont triables : pertinence, note, prix croissant, prix decroissant, distance
- CA4 : Chaque carte est cliquable et ouvre la page detail de la session
- CA5 : Un bouton favori (coeur) est disponible sur chaque carte
- CA6 : Le scroll infini charge les resultats supplementaires

### US-031 : Basculement entre les espaces (createur ↔ reservant)

**En tant que** utilisateur avec un role createur
**Je veux** pouvoir acceder a l'espace reservant
**Afin de** reserver des services proposes par d'autres createurs

#### Criteres d'acceptation

- CA1 : Un mecanisme de bascule est disponible (menu ou switch dans le profil)
- CA2 : La bascule ne necessite pas de re-connexion
- CA3 : La navigation principale s'adapte au mode actif
- CA4 : Les donnees de chaque espace sont preservees lors du basculement

## Requirements

### Fonctionnels

- **Navigation booker** : Bottom tab bar avec 4 onglets (Accueil, Explorer, Reservations, Profil) + FAB central (recherche). Le FAB utilise `Icons.search` au lieu de `Icons.add` du createur
- **Accueil reservant** : Scroll vertical avec BmTopBar (greeting + badge "Reservant" + notification), BmSearchBar (read-only, tap → navigation vers recherche), grille 3x3 des categories, section "A proximite", section "En vedette"
- **Grille categories** : 9 BmCategoryItem dans un GridView, chaque tap navigue vers SearchResultsScreen avec le filtre categorie pre-selectionne
- **Sessions a proximite** : Liste verticale de BmSessionItem, triees par distance GPS, affichage de la distance approximative, message d'invitation si geolocalisation refusee
- **Sessions en vedette** : BmFeaturedSessionCard (nouveau composant) avec image, titre, prix + categorie, 3 a 6 items
- **Recherche** : BmSearchBar active (autofocus), debounce 300ms, recherche sur nom session + nom business + description + type service
- **Filtres** : Panel dans BmCard avec 4 selecteurs (categorie, fourchette de prix, note minimum, tri) + champ ville. Filtres actifs affiches comme BmFilterChip au-dessus des resultats
- **Resultats** : Liste de BmSessionItem avec badge categorie, bouton favori, scroll infini, compteur total, skeleton loader, message "Aucun resultat"
- **Rendu specifique par secteur** : Chaque carte de session utilise la configuration du secteur pour adapter l'affichage : label du prix (par nuit pour hotellerie, par seance pour medical, etc.), icone coloree specifique au secteur, sous-titre avec le type de service principal
- **Bascule createur/reservant** : BmRoleSwitcher accessible depuis le profil, mise a jour du role actif dans un provider, la bottom tab bar et la navigation s'adaptent au mode actif sans re-connexion

### Non-fonctionnels

- Seules les sessions avec `visibility == public_` et `status == published` apparaissent dans les resultats
- Debounce de 300ms sur la saisie de recherche pour limiter les appels Firestore
- Rayon de recherche par defaut : 10 km (configurable)
- Pagination Firestore pour le scroll infini (limite par batch)
- Les sessions en ligne uniquement (`reservationType == en_ligne`) sont exclues de la section "A proximite"
- Le classement "En vedette" combine note moyenne + nombre de reservations recentes

## Design

### Layout et spacing

- Home screen : BmTopBar → BmSearchBar (mb 20px) → grille categories h3 + GridView 3x3 (gap 10px, mb 20px) → "A proximite" BmSectionHeader + liste BmSessionItem (items mb 10px) → "En vedette" BmSectionHeader (mt 16px) + BmFeaturedSessionCard (mb 10px) → BmBottomTabBar
- Search screen : back icon + h2 "Resultats" (py 14px) → BmFilterChip row (flex-wrap, gap 8px, mb 16px) → BmCard filtres (5 champs, mb 16px each) → resultats h3 + compteur → liste BmSessionItem → BmBottomTabBar
- Padding horizontal 16px via BmContentConstraint(wide: true)

### Colors et typography tokens

- Badge role "Reservant" : BmBadge(variant: BmBadgeVariant.blue) dans les actions du BmTopBar
- Icone session dans BmSessionItem : fond colore semantique par secteur (amber-dim pour beaute, green-dim pour medical, red-dim pour restauration, etc.)
- Featured card subtitle : "3 000 F . Sport" en AppTextStyles.bodyXs, AppColors.of(context).textSecondary
- Labels filtres : AppTextStyles.label (12px weight 600)
- Titres sections : via BmSectionHeader (style existant)

### Composants existants a reutiliser

- `BmTopBar` — barre superieure avec greeting, avatar, actions
- `BmSearchBar` — barre de recherche (prop `readOnly` pour home vs search)
- `BmCategoryItem` — cellule de grille categorie (emoji + label, `isSelected` pour bordure bleue)
- `BmSessionItem` — carte session dans les listes (icon widget, titre, meta, prix)
- `BmSectionHeader` — titre de section avec action optionnelle "Voir tout"
- `BmFilterChip` — pillule de filtre actif
- `BmBadge` — badge de role et de categorie
- `BmCard` — conteneur carte (pour panel filtres et featured card)
- `BmBottomTabBar` — navigation bottom avec 4 tabs + FAB
- `BmRoleSwitcher` — UI de bascule createur/reservant
- `BmIconButton` — bouton retour sur l'ecran recherche
- `BmContentConstraint` — wrapper de largeur de contenu

### Nouveaux composants a creer

- **`BmFeaturedSessionCard`** (`shared/widgets/cards/`) — Carte session en vedette : BmCard avec padding zero + clipBehavior, image 100px en haut (BmCoverImage ou gradient placeholder adapte dark/light), bloc contenu en bas (titre bodySemibold, sous-titre "prix . categorie" bodyXs steel). Props : `title`, `subtitle`, `imageUrl?`, `onTap`
- **`BmSelectField`** (`shared/widgets/inputs/`) — Dropdown theme-aware style identique a BmTextField (night-light bg, glass border, radius-xs). Wraps DropdownButtonFormField<T>. Props : `label?`, `value`, `items`, `onChanged`, `hint?`. Necessaire pour les 4 selecteurs de filtres

### Dark/light mode

- Grille categories : BmCategoryItem utilise deja colors.surface / colors.glassBorder
- Featured card : gradient placeholder adapte au mode (dark : #1a2744 → #0f172a, light : #E2E8F0 → #F1F5F9) via Theme.of(context).brightness
- Panel filtres : BmCard + BmTextField/BmSelectField s'adaptent automatiquement via colors.glass / colors.surface
- Icones session : dims semantiques definis avec opacite basse, fonctionnent en dark et light

## Out of Scope

- Page detail de la session reservant (US-140 a US-143) — spec separee
- Flux de reservation (US-150 a US-173) — specs separees
- Historique de reservations (US-190 a US-193) — spec separee
- Avis et notations (US-210 a US-213) — spec separee
- Profil reservant (US-220 a US-222) — spec separee
- Favoris complet (US-200 a US-202) — seul le bouton coeur sur les cartes est couvert ici
- Autocompletion des villes via Google Places API — utiliser un champ texte simple pour V1
- Recherche full-text Algolia/ElasticSearch — utiliser les queries Firestore pour V1
- Termes de recherche recents (US-130 CA5) — differe a une iteration ulterieure

## Testing

- Verifier que l'accueil affiche la barre de recherche, la grille 9 categories, les sections "A proximite" et "En vedette"
- Verifier que le tap sur une categorie navigue vers SearchResultsScreen avec le filtre pre-selectionne
- Verifier que la recherche avec debounce retourne les resultats filtres
- Verifier que les filtres (categorie, prix, note, tri) se combinent correctement
- Verifier que le scroll infini charge les batches suivants
- Verifier que le message "Aucun resultat" s'affiche quand la liste est vide
- Verifier que le skeleton loader s'affiche pendant le chargement
- Verifier que le bouton favori fonctionne sur chaque carte
- Verifier que la bottom tab bar booker affiche les 4 onglets + FAB recherche
- Verifier que la bascule createur/reservant change la navigation sans re-connexion
- Verifier que le rendu des cartes s'adapte au secteur (label prix, icone, sous-titre)
- Verifier le comportement quand la geolocalisation est refusee (message d'invitation)
- Verifier dark mode et light mode sur les deux ecrans
