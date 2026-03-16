# Role Selection

## Status: Draft

## Context

Troisieme feature a implementer dans BookMe (Phase 1 — Fondations, priorite P0). Ce spec couvre les user stories US-030 et US-031 telles que definies dans `userStories/03_selection_role.md` (ref: `userStories/00_INDEX.md`).

L'objectif est d'implementer l'ecran de selection de role apres inscription, le mecanisme de bascule entre espaces, et la logique de redirection conditionnelle post-connexion basee sur le role de l'utilisateur.

**Etat actuel du code** :
- Le role par defaut est `UserRole.booker` lors de la creation de compte (email et Google Sign-In) dans `auth_controller.dart`
- L'ecran `RoleSelectionScreen` existe en tant que placeholder (TODO) dans `features/auth/presentation/screens/role_selection_screen.dart`
- La methode `updateRole()` existe dans `auth_controller.dart` mais n'est jamais appelee
- La redirection post-connexion est hardcodee vers `creatorHome` dans `app_router.dart` — aucune logique de routage basee sur le role
- La route `/auth/role-selection` est definie dans le router et accessible post-signup (email verification redirige vers role selection)
- Le `UserRole` enum supporte trois valeurs : `creator`, `booker`, `dual`

**Prerequis** : L'ecran de verification email redirige deja vers `RouteNames.roleSelection` apres verification reussie. Les ecrans d'authentification (inscription, connexion, Google Sign-In) sont implementes.

## User Stories

### US-030 : Choix du role apres inscription

**En tant que** nouvel utilisateur inscrit
**Je veux** choisir mon role (Createur ou Reservant)
**Afin de** acceder a l'espace adapte a mon besoin

#### Criteres d'acceptation

- CA1 : Apres l'inscription, un ecran propose deux options : "Je suis un createur" et "Je cherche un service"
- CA2 : Chaque option est presentee avec une icone et une description courte
- CA3 : L'utilisateur peut selectionner une seule option
- CA4 : Apres selection, l'utilisateur est redirige vers l'espace correspondant (createur → profil business, reservant → accueil)
- CA5 : Le role est enregistre dans le profil utilisateur

### US-031 : Basculement entre les espaces

**En tant que** utilisateur avec un role createur
**Je veux** pouvoir acceder a l'espace reservant
**Afin de** reserver des services proposes par d'autres createurs

#### Criteres d'acceptation

- CA1 : Un mecanisme de bascule est disponible (menu ou switch dans le profil)
- CA2 : La bascule ne necessite pas de re-connexion
- CA3 : La navigation principale s'adapte au mode actif
- CA4 : Les donnees de chaque espace sont preservees lors du basculement

## Requirements

### Functional

- **Ecran de selection de role (US-030)** : Affiche deux cartes selectionnables — "Je suis un createur" (icone briefcase/palette) et "Je cherche un service" (icone search/calendar). Chaque carte a un titre et une description courte. Selection unique avec indicateur visuel (radio). Bouton "Continuer" valide le choix et redirige vers l'espace correspondant
- **Persistance du role** : Appeler `updateRole()` existant pour enregistrer le role choisi dans Firestore. Si l'utilisateur choisit "createur", le role passe a `UserRole.creator`. Si "reservant", le role reste `UserRole.booker` (valeur par defaut a la creation)
- **Redirection post-connexion (utilisateurs existants)** : A chaque connexion (email ou Google Sign-In), verifier si l'utilisateur a deja un role explicitement choisi. Si le role n'a jamais ete explicitement choisi (l'utilisateur a encore le role par defaut `booker` sans avoir passe par l'ecran de selection), rediriger vers l'ecran de selection de role. Si le role est deja defini, rediriger vers l'espace correspondant : `creator` ou `dual` → espace createur, `booker` → espace reservant
- **Tracking du choix de role** : Ajouter un champ `roleSelected` (booleen, defaut `false`) au modele User pour distinguer un utilisateur qui a explicitement choisi "booker" via l'ecran de selection d'un utilisateur qui a le role par defaut sans jamais avoir fait le choix. Ce champ passe a `true` quand l'utilisateur valide son choix sur l'ecran de selection
- **Google Sign-In — premier login** : Apres creation de compte via Google (premiere connexion), rediriger vers l'ecran de selection de role (meme flux que l'inscription email, mais sans passer par la verification email puisque Google garantit l'email verifie)
- **Google Sign-In — login existant** : Si le compte existe deja et que `roleSelected` est `true`, rediriger directement vers l'espace correspondant au role. Si `roleSelected` est `false`, rediriger vers l'ecran de selection
- **Bascule d'espace (US-031)** : Un composant `BmRoleSwitcher` est affiche en haut de l'ecran profil pour les utilisateurs avec role `creator` ou `dual`. Il indique le mode actuel et permet de basculer vers l'autre espace. La bascule met a jour l'etat local (provider) sans modifier le role en base — c'est un switch de vue, pas un changement de role permanent. Le role `dual` est attribue automatiquement quand un reservant complete son profil business (US-040, hors scope)
- **Navigation conditionnelle** : Le bottom tab bar et les routes principales s'adaptent au mode actif (createur ou reservant). La bascule via `BmRoleSwitcher` change le mode actif sans navigation — les tabs se mettent a jour en place

### Non-functional

- Utiliser le pattern Riverpod existant (providers manuels, pas de codegen)
- Toutes les animations fluides a 60fps (transitions de selection de carte)
- Tous les textes internationalises via ARB (FR + EN)
- Support dark mode et light mode
- Pas de logique metier dans les widgets — utiliser les providers

## Design Context

> Aucun ecran de selection de role n'existe dans les wireframes HTML. Le design est derive du flux d'authentification existant (pattern AuthBackgroundLayout + bottom sheet) et du design system etabli.

### Layout et Spacing

- Reutiliser `AuthBackgroundLayout` avec `sheetHeightFactor: 0.65` comme shell visuel (meme pattern que les ecrans d'inscription/connexion)
- `BmScreenLabel` ("Etape 4 / 4") en haut du sheet pour indiquer la progression dans le flux d'inscription
- Heading + subtitle centres, puis deux `BmRoleCard` empilees avec `cardGap` (14px) entre elles
- `BmPrimaryButton` "Continuer" ancre en bas du sheet

### Couleurs et Typography

| Element | Token |
|---|---|
| Carte selectionnee bg | `colors.blueDim` |
| Carte selectionnee bordure | `AppColors.blue`, width 2 |
| Carte non-selectionnee bg | `colors.glass` |
| Carte non-selectionnee bordure | `colors.glassBorder`, width 1 |
| Conteneur icone bg | `colors.nightLighter` (dark) / `colors.surfaceElevated` (light) |
| Couleur icone | `AppColors.blue` |
| Titre carte | `AppTextStyles.h3(context)` (16px, w700) |
| Sous-titre carte | `AppTextStyles.bodyXs(context)` (11.5px), `colors.textSecondary` |
| Heading ecran | `AppTextStyles.h2(context)` (20px, w700) |
| Sous-titre ecran | `AppTextStyles.bodySm(context)`, `colors.textSecondary` |

### Composants Bm* existants a reutiliser

- `AuthBackgroundLayout` — shell visuel de l'ecran (background image + bottom sheet)
- `BmScreenLabel` — label d'etape en haut du sheet
- `BmPrimaryButton` — CTA "Continuer" en bas
- `BmBadge` (variant blue) — indicateur de mode actuel dans le switcher

### Nouveaux composants a creer

- `BmRoleCard` (`shared/widgets/cards/`) — carte selectionnable verticale avec icone 64x64, titre, description, radio dot. Pattern de selection analogue a `BmPayOption` (bordure 1→2, AnimatedContainer 200ms, `AppColors.blue` quand selectionnee)
- `BmRoleSwitcher` (`shared/widgets/cards/`) — bandeau de bascule d'espace pour l'ecran profil. Row layout : badge mode actuel + bouton switch. Gradient `colors.blueDim` → indigo-dim, bordure `AppColors.blue`

### Dark / Light Mode

- `BmRoleCard` non-selectionnee : dark utilise `colors.glass` (glassmorphism + BackdropFilter), light utilise `colors.surface` avec `cardShadow`
- Etat selectionne identique dans les deux modes : `colors.blueDim` fill + `AppColors.blue` border
- `BmRoleSwitcher` gradient via `colors.blueDim` qui s'adapte automatiquement (0.15 dark / 0.08 light)
- Tous les textes via `AppTextStyles.*` — aucun `Colors.white` ou `Colors.black` hardcode

## Scope

### In scope

- Implementation complete de l'ecran de selection de role (US-030) en remplacement du placeholder actuel
- Logique de persistance du role via `updateRole()` existant + ajout du champ `roleSelected` au modele User
- Modification de la logique de redirection dans `app_router.dart` pour router selon le role et le statut `roleSelected`
- Gestion du flux Google Sign-In (premiere connexion → role selection, connexion existante → espace selon role)
- Creation de `BmRoleCard` (composant partage)
- Creation de `BmRoleSwitcher` (composant partage)
- Provider Riverpod pour le mode actif (createur/reservant) utilise par la bascule d'espace
- Internationalisation de tous les textes (FR + EN)

### Out of scope

- Implementation des ecrans d'accueil createur et reservant (cibles de la redirection)
- Bottom tab bar createur / reservant (sera adapte dans les features respectives)
- Profil business createur (US-040) — le passage de booker a dual se fait dans cette feature
- Configuration Firebase (suppose actif)
- Tests unitaires et d'integration

## Success Metrics

- L'ecran de selection de role s'affiche apres inscription email (post-verification) avec deux cartes selectionnables
- L'ecran de selection de role s'affiche apres premiere connexion Google Sign-In
- Le choix du role est persiste dans Firestore via `updateRole()` et le champ `roleSelected` passe a `true`
- Un utilisateur existant avec `roleSelected: true` et role `creator` est redirige vers l'espace createur a la connexion
- Un utilisateur existant avec `roleSelected: true` et role `booker` est redirige vers l'espace reservant a la connexion
- Un utilisateur existant avec `roleSelected: false` (jamais passe par l'ecran de selection) est redirige vers l'ecran de selection
- Le composant `BmRoleSwitcher` affiche le mode actuel et permet la bascule sans rechargement
- Tous les textes sont internationalises (FR + EN)
- Le rendu est correct en dark et light mode
