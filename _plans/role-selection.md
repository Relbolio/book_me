# Implementation Plan — Role Selection

**Spec source:** `_specs/role-selection.md`
**User stories:** US-030 + US-031
**Branch:** `claude/feature/role-selection`

---

## Context

Troisieme feature P0 de la Phase 1 — Fondations. L'objectif est de permettre aux nouveaux utilisateurs de choisir leur role (createur ou reservant) apres inscription, de rediriger conditionnellement les utilisateurs existants selon leur role a la connexion, et de fournir un mecanisme de bascule entre espaces pour les createurs.

---

## Current code state

| Element | Status | File |
|---|---|---|
| `RoleSelectionScreen` | Placeholder (TODO) | `features/auth/presentation/screens/role_selection_screen.dart` |
| `UserRole` enum | OK (creator, booker, dual) | `data/Datamodel/enums/user_role.dart` |
| `User` model | OK mais manque `roleSelected` | `data/Datamodel/models/user.dart` |
| `updateRole()` | OK mais jamais appele | `features/auth/providers/auth_controller.dart` |
| Route `/auth/role-selection` | OK, definie | `config/routes/app_router.dart` |
| Redirect post-login | Hardcode vers `creatorHome` | `config/routes/app_router.dart` |
| Email verification → role selection | OK, cable | `features/auth/presentation/screens/email_verification_screen.dart` |
| Google Sign-In → role selection | Missing, va direct au home | `features/auth/providers/auth_controller.dart` |
| i18n keys `iAmCreator`, `iLookForService`, `roleSelection` | OK | `l10n/app_fr.arb`, `l10n/app_en.arb` |
| `BmRoleCard` | To create | — |
| `BmRoleSwitcher` | To create | — |
| Active mode provider | To create | — |
| `BmPayOption` (pattern reference) | OK | `shared/widgets/cards/bm_pay_option.dart` |
| `AuthBackgroundLayout` | OK | `features/auth/presentation/widgets/auth_background_layout.dart` |
| `BmScreenLabel` | OK | `shared/widgets/layout/bm_screen_label.dart` |
| `BmPrimaryButton` | OK | `shared/widgets/buttons/bm_primary_button.dart` |
| `BmBadge` | OK | `shared/widgets/feedback/bm_badge.dart` |

---

## Implementation steps

### Step 1 — Ajouter le champ `roleSelected` au modele User

- [ ] Ajouter `@Default(false) bool roleSelected` au modele `User` dans `data/Datamodel/models/user.dart`
- [ ] Executer `dart run build_runner build --delete-conflicting-outputs` pour regenerer les fichiers Freezed
- Le champ `roleSelected` distingue un booker par defaut (jamais passe par l'ecran de selection) d'un utilisateur qui a fait un choix explicite
- Default `false` pour retrocompatibilite avec les utilisateurs existants

### Step 2 — Mettre a jour la creation de compte (email + Google)

- [ ] Dans `auth_controller.dart` methode `signUpWithEmail()` : ajouter `roleSelected: false` a la creation du User (deja false par defaut, mais explicite pour clarte)
- [ ] Dans `auth_controller.dart` methode `signInWithGoogle()` : meme chose pour les nouveaux comptes Google
- [ ] Mettre a jour `updateRole()` pour egalement setter `roleSelected: true` lors de l'update :
  ```
  'role': role.name,
  'roleSelected': true,
  'updatedAt': DateTime.now().toIso8601String(),
  ```

### Step 3 — Ajouter les cles i18n manquantes

- [ ] Ajouter dans `app_fr.arb` les cles manquantes :
  - `roleSelectionTitle` → "Bienvenue !"
  - `roleSelectionSubtitle` → "Comment souhaitez-vous utiliser BookMe ?"
  - `roleCreatorDescription` → "Proposez vos services et gerez vos reservations"
  - `roleBookerDescription` → "Decouvrez et reservez des services pres de vous"
  - `roleContinue` → "Continuer"
  - `roleSwitcherCurrentMode` → "Mode actuel"
  - `roleSwitcherSwitch` → "Changer d'espace"
  - `roleCreator` → "Createur"
  - `roleBooker` → "Reservant"
- [ ] Ajouter les equivalents dans `app_en.arb`
- [ ] Executer `flutter gen-l10n`
- Note : les cles `iAmCreator`, `iLookForService`, `roleSelection` existent deja

### Step 4 — Creer le composant `BmRoleCard`

- [ ] Deleguer au **design-ui** agent
- Creer `shared/widgets/cards/bm_role_card.dart`
- Pattern analogue a `BmPayOption` : `AnimatedContainer` 200ms, `isSelected` bool, radio dot, `GestureDetector`
- Layout vertical : conteneur icone 64x64 (`colors.nightLighter`/`colors.surfaceElevated`) + titre `AppTextStyles.h3` + description `AppTextStyles.bodyXs`
- Selection : bordure 1→2 avec `AppColors.blue`, bg `colors.blueDim`, radio dot top-right
- Non-selectionne : `colors.glass` (dark) / `colors.surface` (light), bordure `colors.glassBorder`
- Padding : `AppDimensions.cardPadding` (18px), radius : `AppDimensions.radius` (14px)
- Props : `icon` (Widget), `title` (String), `subtitle` (String), `isSelected` (bool), `onTap` (VoidCallback)
- [ ] Exporter dans `shared/widgets/cards/cards.dart` (barrel file)

### Step 5 — Creer le composant `BmRoleSwitcher`

- [ ] Deleguer au **design-ui** agent
- Creer `shared/widgets/cards/bm_role_switcher.dart`
- Row layout : `BmBadge` (variant blue, label du mode actuel) + texte "Mode actuel" + bouton switch a droite
- Conteneur : padding 18px, radius 14px, gradient `colors.blueDim` → indigo-dim, bordure `AppColors.blue`
- Bouton switch : radius 8px, `colors.surface` bg, bordure `colors.glassBorder`, icone arrows + label
- Props : `currentMode` (String), `onSwitch` (VoidCallback)
- [ ] Exporter dans `shared/widgets/cards/cards.dart`

### Step 6 — Creer le provider de mode actif

- [ ] Creer `features/auth/providers/active_mode_provider.dart`
- Provider Riverpod manuel (`Notifier`) qui gere le mode actif (createur ou reservant)
- Initialise a partir du role de l'utilisateur courant (`currentUserProfileProvider`)
- Methode `switchMode()` qui bascule entre les deux modes sans modifier le role en base
- Utilisera un enum simple : `ActiveMode { creator, booker }`
- Ce provider sera consomme par la navigation principale pour adapter les tabs

### Step 7 — Implementer l'ecran `RoleSelectionScreen`

- [ ] Deleguer au **design-ui** agent
- Remplacer le placeholder dans `features/auth/presentation/screens/role_selection_screen.dart`
- Utiliser `AuthBackgroundLayout` avec `sheetHeightFactor: 0.65`
- Contenu du sheet :
  1. `BmScreenLabel` — "Etape 4 / 4"
  2. Titre `AppTextStyles.h2` — `context.l10n.roleSelectionTitle`
  3. Sous-titre `AppTextStyles.bodySm` — `context.l10n.roleSelectionSubtitle`
  4. Deux `BmRoleCard` empilees avec `AppDimensions.cardGap` (14px) entre elles
  5. `BmPrimaryButton` — `context.l10n.roleContinue`, disabled tant qu'aucune carte selectionnee
- State local : `selectedRole` (nullable `UserRole`)
- On tap "Continuer" :
  1. Appeler `ref.read(authControllerProvider.notifier).updateRole(userId, selectedRole)`
  2. Rediriger vers `creatorHome` ou `bookerHome` selon le role choisi
- Consommer `currentUserProfileProvider` pour obtenir le userId
- Gerer l'etat `isLoading` du bouton pendant l'appel async

### Step 8 — Mettre a jour la logique de redirection du router

- [ ] Modifier `app_router.dart` — logique de redirect
- **Splash screen destination** (actuellement hardcode `creatorHome`) :
  - Si `user.roleSelected == false` → `roleSelection`
  - Si `user.role == UserRole.creator || user.role == UserRole.dual` → `creatorHome`
  - Si `user.role == UserRole.booker` → `bookerHome`
- **Auth routes redirect** (actuellement hardcode `creatorHome` pour les logged-in) :
  - Meme logique role-based que ci-dessus
- **Post-signup routes** : garder email verification et role selection accessibles aux utilisateurs connectes (deja le cas)
- Le router doit observer `currentUserProfileProvider` pour acceder au profil utilisateur (role + roleSelected)
- Attention : le profil peut etre `null` si pas encore charge → ne pas rediriger avant le chargement

### Step 9 — Adapter le flux Google Sign-In

- [ ] Dans `auth_controller.dart` methode `signInWithGoogle()` :
  - Si c'est un **nouveau** compte (creation) : le flag `roleSelected` est deja `false` → le router redirigera vers role selection
  - Si c'est un compte **existant** : le router lira `roleSelected` et `role` pour rediriger correctement
- [ ] Dans le login screen (`login_screen.dart`) : verifier que le redirect apres Google Sign-In passe par le router (pas de `context.go()` hardcode vers un ecran specifique)
- La logique de redirect du router (Step 8) gere les deux cas automatiquement, donc le login screen n'a besoin que de declencher l'auth et laisser le router faire le reste

### Step 10 — Verification et integration

- [ ] `flutter analyze` — zero erreurs
- [ ] `flutter test` — tous les tests passent
- [ ] Verifier manuellement :
  - Inscription email → verification → selection de role → espace correct
  - Google Sign-In (nouveau) → selection de role → espace correct
  - Google Sign-In (existant, role selectionne) → espace correct directement
  - Connexion email (existant, role selectionne) → espace correct
  - Connexion (existant, role NON selectionne) → ecran de selection
  - Selection "createur" → espace createur
  - Selection "reservant" → espace reservant
  - `BmRoleSwitcher` bascule le mode actif sans rechargement
- [ ] Verifier dark mode + light mode
- [ ] Verifier i18n FR + EN

---

## Files to create / modify

### New files

| File | Description |
|---|---|
| `lib/shared/widgets/cards/bm_role_card.dart` | Carte selectionnable pour le choix de role |
| `lib/shared/widgets/cards/bm_role_switcher.dart` | Bandeau de bascule d'espace dans le profil |
| `lib/features/auth/providers/active_mode_provider.dart` | Provider du mode actif (createur/reservant) |

### Files to modify

| File | Modification |
|---|---|
| `lib/data/Datamodel/models/user.dart` | Ajouter champ `roleSelected` (bool, default false) |
| `lib/data/Datamodel/models/user.freezed.dart` | Regenere automatiquement par build_runner |
| `lib/data/Datamodel/models/user.g.dart` | Regenere automatiquement par build_runner |
| `lib/features/auth/providers/auth_controller.dart` | Mettre a jour `updateRole()` pour setter `roleSelected: true` |
| `lib/features/auth/presentation/screens/role_selection_screen.dart` | Remplacer le placeholder par l'ecran complet |
| `lib/config/routes/app_router.dart` | Logique de redirect basee sur role + roleSelected |
| `lib/shared/widgets/cards/cards.dart` | Exporter `BmRoleCard` et `BmRoleSwitcher` |
| `lib/l10n/app_fr.arb` | Ajouter cles i18n manquantes |
| `lib/l10n/app_en.arb` | Ajouter cles i18n manquantes |

### Read-only files (reference)

- `lib/shared/widgets/cards/bm_pay_option.dart` — pattern de selection a reproduire
- `lib/features/auth/presentation/widgets/auth_background_layout.dart` — shell layout a reutiliser
- `lib/features/auth/presentation/screens/email_verification_screen.dart` — pattern d'ecran auth de reference
- `lib/features/auth/presentation/screens/register_screen.dart` — pattern d'ecran auth de reference
- `lib/shared/widgets/layout/bm_screen_label.dart` — composant a reutiliser
- `lib/shared/widgets/buttons/bm_primary_button.dart` — composant a reutiliser
- `lib/shared/widgets/feedback/bm_badge.dart` — composant a reutiliser dans BmRoleSwitcher
- `lib/config/theme/app_colors.dart` — tokens de couleur
- `lib/config/theme/app_text_styles.dart` — tokens typographiques
- `lib/config/theme/app_dimensions.dart` — tokens de dimensions
- `lib/features/auth/providers/auth_provider.dart` — providers auth existants
- `lib/config/routes/route_names.dart` — constantes de routes

---

## Agent delegation

| Agent | Tasks |
|---|---|
| **design-ui** | Creer `BmRoleCard`, creer `BmRoleSwitcher`, implementer l'UI de `RoleSelectionScreen` |
| **flutter-expert** | Modifier le modele User + build_runner, mettre a jour `auth_controller.dart`, creer `active_mode_provider.dart`, modifier la logique de redirect dans `app_router.dart`, ajouter les cles i18n |

---

## Verification

1. `flutter analyze` — zero erreurs
2. `flutter test` — tous les tests passent
3. Flux inscription email : register → email verification → role selection → espace correspondant
4. Flux Google Sign-In nouveau : sign in → role selection → espace correspondant
5. Flux connexion existant avec role : login → espace correspondant (sans passer par role selection)
6. Flux connexion existant sans role : login → role selection → espace correspondant
7. Selection createur → redirect vers espace createur
8. Selection reservant → redirect vers espace reservant
9. BmRoleSwitcher bascule entre modes sans rechargement
10. Dark mode + light mode — rendu correct
11. i18n FR + EN — tous les textes traduits

---

## Recommended execution order

1. **Step 1** — Modele User (`roleSelected`) + build_runner — prerequis pour tout le reste
2. **Step 3** — Cles i18n + `flutter gen-l10n` — prerequis pour les ecrans
3. **Step 2** — Mise a jour auth_controller (creation compte + updateRole) — depend de Step 1
4. **Step 4** — `BmRoleCard` (design-ui) — independant, peut etre en parallele avec Step 5
5. **Step 5** — `BmRoleSwitcher` (design-ui) — independant, peut etre en parallele avec Step 4
6. **Step 6** — Provider active mode — depend de Step 1
7. **Step 7** — `RoleSelectionScreen` (design-ui) — depend de Steps 2, 3, 4, 6
8. **Step 8** — Logique de redirect du router — depend de Steps 1, 6
9. **Step 9** — Adaptation flux Google Sign-In — depend de Steps 2, 8
10. **Step 10** — Verification globale — depend de tout

**Parallelisation possible :**
- Steps 4 + 5 en parallele (composants UI independants)
- Steps 2 + 3 en parallele (auth controller + i18n)
- Step 6 en parallele avec Steps 4 + 5
