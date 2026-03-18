# Creator Business Profile

## Status: Draft

## Context

Quatrieme feature a implementer dans BookMe (Phase 2 — Createur Core, priorite P0). Ce spec couvre les user stories US-040 et US-041 telles que definies dans `userStories/04_profil_createur.md` (ref: `userStories/00_INDEX.md`).

L'objectif est d'implementer le formulaire de creation de profil business pour les createurs, l'upload optionnel du logo, l'ecran d'accueil createur, et la logique de redirection conditionnelle basee sur la completion du profil.

**Etat actuel du code** :
- Le `CreatorProfile` model Freezed existe dans `data/Datamodel/models/creator_profile.dart` avec les champs : `id`, `userId`, `businessName`, `businessDescription`, `businessLogoUrl`, `sector`, `physicalAddress`, `defaultVisioLink`, `averageRating`, `totalReviews`, `createdAt`, `updatedAt`
- L'enum `Sector` existe dans `data/Datamodel/enums/sector.dart` avec les 9 secteurs
- Le `CreatorProfileService` existe avec les methodes `getCreatorProfile`, `watchCreatorProfile`, `createCreatorProfile`, `updateCreatorProfile`
- Les providers `creatorProfileProvider` (StreamProvider) et `creatorProfileControllerProvider` (AsyncNotifier avec `createProfile` et `updateProfile`) existent
- L'ecran `CreatorProfileScreen` existe en tant que placeholder (TODO) dans `features/creator/presentation/screens/creator_profile_screen.dart`
- L'ecran `CreatorHomeScreen` existe en tant que placeholder (TODO) dans `features/creator/presentation/screens/creator_home_screen.dart`
- Le User model possede un champ `onboardingCompleted` (default false) mais il n'est pas encore utilise dans la logique de routage
- La redirection post-role-selection pour le role `creator` pointe vers `creatorHome` — il faut intercaler la completion du profil
- Le routeur (`app_router.dart`) utilise `_profileBasedTarget()` qui verifie : emailVerified → roleSelected → role-based home
- Firebase Storage n'est pas encore configure pour l'upload d'images

**Prerequis** : L'ecran de selection de role est implemente. Quand un utilisateur choisit le role "createur", il est actuellement redirige vers `creatorHome`. Les providers et services Firestore pour CreatorProfile sont en place.

## User Stories

### US-040 : Saisie des informations du profil business

**En tant que** createur
**Je veux** renseigner les informations de mon business
**Afin de** presenter mon activite aux reservants

#### Criteres d'acceptation

- CA1 : Un formulaire permet de saisir le nom du business (obligatoire)
- CA2 : Un champ permet d'ajouter une description courte de l'activite (obligatoire, max 300 caracteres)
- CA3 : Un selecteur permet de choisir le secteur d'activite parmi les 9 secteurs disponibles
- CA4 : Un champ adresse physique est disponible (optionnel)
- CA5 : Un champ lien de visioconference par defaut est disponible (optionnel)
- CA6 : Au moins l'adresse OU le lien visio doit etre renseigne
- CA7 : Le profil est valide et enregistre apres soumission

### US-041 : Upload du logo / photo de profil

**En tant que** createur
**Je veux** ajouter un logo ou une photo de profil a mon business
**Afin de** rendre mon profil visuel et professionnel

#### Criteres d'acceptation

- CA1 : Un bouton permet de choisir une image depuis la galerie ou de prendre une photo
- CA2 : L'image est redimensionnee automatiquement (taille max : 2 Mo)
- CA3 : Un apercu de l'image est affiche avant validation
- CA4 : Les formats acceptes sont JPG, PNG et WEBP
- CA5 : L'image est uploadee sur le serveur et associee au profil

## Requirements

### Functional

- **Formulaire de profil business (US-040)** : Ecran scrollable avec les champs suivants dans l'ordre : logo upload (optionnel), nom du business (obligatoire), description courte (obligatoire, max 300 caracteres avec compteur), selecteur de secteur d'activite (grille de 9 secteurs), adresse physique (optionnel), lien visioconference (optionnel). Validation : au moins l'adresse OU le lien visio doit etre renseigne (CA6). Bouton "Creer mon profil" en bas, sticky
- **Upload du logo (US-041)** : Zone d'upload centree en haut du formulaire. Affiche une image par defaut (icone business generique) si aucun logo n'est uploade. Tap ouvre un choix galerie/camera. L'image selectionnee est affichee en apercu. Un bouton de suppression permet de retirer l'image avant soumission. L'upload est optionnel — le profil peut etre cree sans logo. L'upload vers Firebase Storage se fait au moment de la soumission du formulaire. Formats acceptes : JPG, PNG, WEBP. Taille max : 2 Mo
- **Selecteur de secteur d'activite** : Grille 3 colonnes affichant les 9 secteurs avec icone et label. Selection unique. Les 9 secteurs : Hotellerie, Restauration, Medical/Sante, Beaute & Bien-etre, Sport & Fitness, Formation, Conseil & Juridique, Services a Domicile, Tourisme & Loisirs
- **Redirection conditionnelle post-role-selection** : Quand un utilisateur choisit le role "createur", verifier s'il a deja un CreatorProfile. Si non, rediriger vers le formulaire de creation de profil. Si oui, rediriger vers l'ecran d'accueil createur
- **Redirection conditionnelle a la connexion** : Quand un utilisateur existant avec role `creator` ou `dual` se connecte, verifier s'il a un CreatorProfile. Si non (profil inacheve), rediriger vers le formulaire de creation de profil. Si oui, rediriger vers l'ecran d'accueil createur. Utiliser le champ `onboardingCompleted` du User model pour tracker la completion du profil
- **Soumission du profil** : A la soumission, valider les champs, uploader le logo si present vers Firebase Storage, creer le CreatorProfile dans Firestore via `creatorProfileControllerProvider.createProfile()`, mettre a jour `onboardingCompleted` a `true` sur le User model, puis rediriger vers l'ecran d'accueil createur
- **Ecran d'accueil createur (Screen 1 Wireframe 03)** : Affiche le `BmTopBar` avec salutation personnalisee et nom du business. Carte de statistiques rapides (3 colonnes : sessions, taux remplissage, revenus). Bouton CTA "Creer une session". Section "Reservations du jour" avec liste de reservations. Section "Mes sessions" avec liste de sessions. `BmBottomTabBar` en bas (4 onglets + FAB central). Cet ecran affiche des donnees vides/placeholder pour un nouveau createur (zero sessions, zero reservations)

### Non-functional

- Utiliser le pattern Riverpod existant (providers manuels, pas de codegen)
- Toutes les animations fluides a 60fps
- Tous les textes internationalises via ARB (FR + EN)
- Support dark mode et light mode
- Pas de logique metier dans les widgets — utiliser les providers
- Upload d'image via Firebase Storage avec gestion d'erreur (taille, format)
- Validation en temps reel du formulaire (compteur de caracteres, indicateur de champs requis)

## Design Context

> Design derive du Wireframe 03 — Screen 1 (Accueil createur) et des patterns CSS du wireframe pour les formulaires. L'ecran #15 (Profil Createur) n'a pas de wireframe dedie ; le design est derive des patterns formulaire existants dans le wireframe (creation session etape 1).

### Layout et Spacing

- **Formulaire profil** : Scrollable single-column, `screenPadding` (16px) horizontal. `BmScreenLabel` en haut ("PROFIL BUSINESS"). Logo upload zone centree (96px circle). Champs empiles verticalement avec `gap16` (16px) entre chaque. Selecteur secteur en grille 3 colonnes via `BmCategoryItem`. Separation visuelle (`BmDivider`) entre champs obligatoires et optionnels. `BmStickyCta` en bas avec `BmPrimaryButton`
- **Accueil createur** : `BmTopBar` avec salutation + icones notifications/parametres. Carte stats (3 colonnes dans `BmCard`). `BmPrimaryButton` pleine largeur "Creer une session". Sections "Reservations du jour" et "Mes sessions" avec `BmSectionHeader`. `BmBottomTabBar` 4 onglets + FAB

### Couleurs et Typography

| Element | Token |
|---|---|
| Fond ecran | `colors.background` |
| Fond champ formulaire | `colors.surface` |
| Bordure champ defaut | `colors.glassBorder` |
| Bordure champ focus | `AppColors.blue` + `colors.blueDim` glow |
| Label champ | `AppTextStyles.label(context)` — 12px, w600, `colors.textSecondary` |
| Texte input | `AppTextStyles.body(context)` — 14px |
| Placeholder | `colors.textTertiary` |
| Erreur validation | `AppColors.red`, `AppTextStyles.bodyXs(context)` |
| Titre page | `AppTextStyles.h2(context)` — 20px, w700 |
| Logo upload cercle | Gradient `AppColors.blue → AppColors.indigo`, 96px |
| Camera overlay | `AppColors.blue` bg, icone blanche, cercle 28px |
| Stat value sessions | `AppColors.blue`, 22px w700 |
| Stat value taux | `AppColors.green`, 22px w700 |
| Stat value revenus | `colors.textPrimary`, 22px w700 |
| Badge session active | `BmBadge(variant: green)` |
| Badge session brouillon | `BmBadge(variant: amber)` |

### Composants Bm* existants a reutiliser

- `BmScreenLabel` — pill "PROFIL BUSINESS" en haut du formulaire
- `BmTextField` — tous les champs texte (nom, description avec maxLines:4, adresse, lien visio)
- `BmCategoryItem` — grille 3 colonnes pour les 9 secteurs (supporte `isSelected`)
- `BmCard` — conteneur pour la grille secteurs et la carte stats
- `BmDivider` — separation champs obligatoires/optionnels
- `BmBadge` — badge "Optionnel" (variant blue) et badges sessions
- `BmStickyCta` — barre CTA fixe en bas du formulaire
- `BmPrimaryButton` — "Creer mon profil" et "Creer une session"
- `BmAvatar` — base visuelle pour l'upload zone (reutilise a 96px)
- `BmTopBar` — header accueil createur
- `BmIconButton` — icones notifications/parametres
- `BmSectionHeader` — titres sections sur l'accueil
- `BmSessionItem` — items sessions dans la liste
- `BmBottomTabBar` — navigation principale createur

### Nouveaux composants a creer

- `BmLogoUploadPicker` (`shared/widgets/media/`) — Zone d'upload circulaire (96px) avec icone camera overlay. Affiche image par defaut ou preview de l'image selectionnee. Bouton de suppression visible quand une image est selectionnee. Props : `imageFile`, `imageUrl`, `onTap`, `onRemove`, `size`
- `BmReservationItem` (`shared/widgets/cards/`) — Item compact pour "Reservations du jour" : cercle initiales (34px) + nom + info session + chip horaire a droite. Props : `initials`, `name`, `sessionInfo`, `time`

### Dark / Light Mode

- `BmTextField` resout correctement `colors.surface` et `colors.glassBorder` par mode
- `BmCategoryItem` gere `isSelected` via `colors.blueDim` — adapte automatiquement
- Logo upload : gradient fixe `AppColors.blue → AppColors.indigo` — mode-agnostique
- Camera overlay : `AppColors.blue` bg — mode-agnostique
- Carte stats : couleurs semantiques (`AppColors.blue`, `AppColors.green`, `colors.textPrimary`) s'adaptent
- `BmReservationItem` : cercle initiales via `colors.surfaceElevated` — pas de valeur hardcodee

## Scope

### In scope

- Implementation complete du formulaire de creation de profil business (US-040)
- Upload optionnel du logo avec preview et suppression avant soumission (US-041)
- Configuration Firebase Storage pour l'upload d'images
- Modification de la logique de routage pour verifier la completion du profil createur
- Utilisation du champ `onboardingCompleted` pour tracker la completion du profil
- Implementation de l'ecran d'accueil createur (Screen 1 Wireframe 03) avec donnees vides/placeholder
- Creation de `BmLogoUploadPicker` (composant partage)
- Creation de `BmReservationItem` (composant partage)
- Internationalisation de tous les textes (FR + EN)
- Gestion de l'image par defaut quand aucun logo n'est uploade

### Out of scope

- Edition du profil business apres creation (US-110, Phase 4)
- Creation de sessions (US-050 a US-069)
- Statistiques et dashboard fonctionnels (donnees reelles)
- Systeme de notifications (icone placeholder sur l'accueil)
- Bottom tab bar navigation entre les onglets (sera complete dans les features suivantes)
- Generation de thumbnail pour les listes (optimisation future)
- Tests unitaires et d'integration

## Success Metrics

- Le formulaire de profil business s'affiche apres la selection du role "createur"
- Les champs obligatoires (nom, description, secteur) sont valides avant soumission
- La validation CA6 (adresse OU lien visio requis) fonctionne correctement
- Le selecteur de secteur affiche les 9 secteurs en grille 3 colonnes avec selection unique
- Le compteur de caracteres (300 max) fonctionne sur le champ description
- L'upload de logo est optionnel — le profil peut etre cree sans logo
- L'image uploadee est previewee et peut etre retiree avant soumission
- Le logo est uploade vers Firebase Storage lors de la soumission
- Le CreatorProfile est cree dans Firestore avec toutes les donnees du formulaire
- `onboardingCompleted` passe a `true` apres creation du profil
- L'utilisateur est redirige vers l'ecran d'accueil createur apres soumission
- Un utilisateur existant (role creator) sans profil complete est redirige vers le formulaire a la connexion
- Un utilisateur existant (role creator) avec profil complete est redirige vers l'accueil createur a la connexion
- L'ecran d'accueil createur affiche le topbar, les stats (vides), le CTA, les sections (vides) et le bottom tab bar
- Tous les textes sont internationalises (FR + EN)
- Le rendu est correct en dark et light mode
