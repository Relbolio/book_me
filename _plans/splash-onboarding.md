# Plan d'implementation — Splash Screen & Onboarding

**Spec source:** `_specs/splash-onboarding.md`
**User stories:** US-010 (Splash) + US-011 (Onboarding)
**Branche:** `claude/feature/splash-onboarding`

---

## Contexte

Premiere feature a implementer (Phase 1 — Fondations). L'objectif est de fournir une experience de premier lancement fluide : splash screen de chargement (2-3s), puis redirection vers onboarding (premier lancement) ou accueil (utilisateur connecte).

Les deux ecrans stubs existent deja dans `features/auth/presentation/screens/`. Les routes GoRouter sont configurees. Les cles i18n sont presentes dans les ARB. Il reste a implementer le contenu reel.

---

## Etat actuel du code

| Element                  | Statut      | Fichier                                                     |
| ------------------------ | ----------- | ----------------------------------------------------------- |
| Route `/auth/splash`     | OK          | `config/routes/app_router.dart`                             |
| Route `/auth/onboarding` | OK          | `config/routes/app_router.dart`                             |
| `SplashScreen` stub      | Placeholder | `features/auth/presentation/screens/splash_screen.dart`     |
| `OnboardingScreen` stub  | Placeholder | `features/auth/presentation/screens/onboarding_screen.dart` |
| Cles i18n onboarding     | OK          | `l10n/app_fr.arb` + `app_en.arb`                            |
| `BmPrimaryButton`        | OK          | `shared/widgets/buttons/bm_primary_button.dart`             |
| `BmGhostButton`          | OK          | `shared/widgets/buttons/bm_ghost_button.dart`               |
| `BmPageDots`             | A creer     | `shared/widgets/layout/bm_page_dots.dart`                   |
| `shared_preferences` dep | Manquante   | `pubspec.yaml`                                              |
| Illustrations onboarding | A generer   | via `nanobana-expert` agent                                 |

---

## Etapes d'implementation

### Etape 0 — Dependance shared_preferences

- [ ] Ajouter `shared_preferences` dans `pubspec.yaml`
- [ ] `flutter pub get`

### Etape 1 — Provider onboarding_completed

- [ ] Creer `features/auth/providers/onboarding_provider.dart`
  - `onboardingCompletedProvider`: `FutureProvider<bool>` qui lit le flag `onboarding_completed` depuis SharedPreferences
  - `markOnboardingCompletedProvider`: fonction/provider pour ecrire le flag
- Ce provider sera utilise par le splash screen pour la logique de redirection

### Etape 2 — Splash Screen (US-010)

- [ ] Reimplementer `splash_screen.dart` — **deleguer au `design-ui` agent**
- Layout :
  - Plein ecran, fond `AppColors.of(context).background`
  - Logo BookMe centre (texte stylise ou icone, gradient blue→indigo)
  - `CircularProgressIndicator` 24px sous le logo, couleur `AppColors.blue`, strokeWidth 2.5
  - Padding horizontal `AppDimensions.screenPadding`
- Logique (dans un `ConsumerStatefulWidget` avec `initState`) :
  - Timer de 2.5 secondes
  - A expiration : verifier auth state + onboarding flag
    - JWT valide → `RouteNames.creatorHome` (ou bookerHome selon role)
    - `onboarding_completed == true` → `RouteNames.login`
    - Sinon → `RouteNames.onboarding`
  - Utiliser `context.go()` pour la navigation (replace, pas push)
- Dark/Light mode : le fond s'adapte automatiquement via `AppColors.of(context).background`

### Etape 3 — Composant BmPageDots

- [ ] Creer `shared/widgets/layout/bm_page_dots.dart` — **deleguer au `design-ui` agent**
- Props : `total` (int), `current` (int)
- Dot actif : `AppColors.blue`, pill 20x8px, border-radius full
- Dot inactif : `AppColors.of(context).surfaceElevated`, cercle 8x8px
- Animation : `AnimatedContainer` 200ms ease
- Exporter dans `shared/widgets/layout/layout.dart` (barrel file)

### Etape 4 — Onboarding Screen (US-011)

- [ ] Reimplementer `onboarding_screen.dart` — **deleguer au `design-ui` agent**
- `ConsumerStatefulWidget` avec `PageController`
- Structure :
  - `PageView` horizontal avec 4 pages
  - Chaque page = `_OnboardingSlide` widget extrait (ou inline si < 100 lignes)
- Chaque slide :
  - Conteneur illustration : cercle `AppColors.of(context).blueDim`, ~200x200px, icone 96px `AppColors.blue`
    - Page 1 : `Icons.calendar_month` (Creez vos sessions)
    - Page 2 : `Icons.share` (Partagez en un clic)
    - Page 3 : `Icons.bookmark_added` (Recevez des reservations)
    - Page 4 : `Icons.payments` (Soyez paye facilement)
  - Titre : `AppTextStyles.h2(context)`, centre — via `context.l10n.onboardingCreateSessions` etc.
  - Description : `AppTextStyles.bodySm(context)`, centre, couleur `textSecondary`
    - Cles descriptions a ajouter dans ARB si absentes
- Navigation :
  - Bouton "Passer" (`BmGhostButton`) en haut a droite, 16px du bord — sur toutes les pages
  - `BmPageDots` centres sous le contenu
  - Pages 1-3 : pas de bouton CTA (navigation par swipe uniquement, ou bouton "Suivant" optionnel)
  - Page 4 : `BmPrimaryButton` "Commencer" (`context.l10n.start`)
- Actions :
  - "Passer" → `markOnboardingCompleted()` puis `context.go(RouteNames.login)`
  - "Commencer" → `markOnboardingCompleted()` puis `context.go(RouteNames.register)`
- L'onboarding ne doit s'afficher qu'a la premiere ouverture (flag `onboarding_completed`)

### Etape 5 — Cles i18n manquantes

- [ ] Verifier si des descriptions de slides sont necessaires (la spec mentionne "titre + description")
- [ ] Ajouter les cles de description dans `app_fr.arb` et `app_en.arb` si absentes :
  - `onboardingCreateSessionsDesc`
  - `onboardingShareOneClickDesc`
  - `onboardingReceiveBookingsDesc`
  - `onboardingGetPaidDesc`
- [ ] `flutter gen-l10n`

### Etape 6 — Mise a jour du routing (redirection splash)

- [ ] Adapter la logique de redirect dans `app_router.dart` pour integrer le flag onboarding
- La logique actuelle redirige uniquement selon l'auth. Il faut ajouter :
  - Si non connecte ET premier lancement → onboarding
  - Si non connecte ET onboarding fait → login
  - Si connecte → home (selon role)
- **Note :** La redirection actuelle dans `redirect:` du GoRouter gere uniquement `isLoggedIn`. La logique splash interne (timer + check) est suffisante pour la V1 — pas besoin de modifier le redirect global pour l'instant.

### Etape 7 — Illustrations

- [ ] Generer les 4 illustrations via `nanobana-expert` agent
- Pour la V1, les icones Material suffisent comme placeholders visuels

### Etape 8 — Tests

- [ ] Test unitaire du provider `onboardingCompletedProvider` (mock SharedPreferences)
- [ ] Test widget `BmPageDots` (affichage correct, dot actif)
- [ ] Test widget `SplashScreen` (affichage logo + spinner)
- [ ] Test widget `OnboardingScreen` (4 pages, navigation, skip, commencer)

---

## Fichiers a creer / modifier

### Nouveaux fichiers

| Fichier                                                | Description                             |
| ------------------------------------------------------ | --------------------------------------- |
| `lib/features/auth/providers/onboarding_provider.dart` | Provider pour flag onboarding_completed |
| `lib/shared/widgets/layout/bm_page_dots.dart`          | Composant dots de progression           |

### Fichiers a modifier

| Fichier                                                         | Modification                              |
| --------------------------------------------------------------- | ----------------------------------------- |
| `pubspec.yaml`                                                  | Ajouter `shared_preferences`              |
| `lib/features/auth/presentation/screens/splash_screen.dart`     | Implementation complete                   |
| `lib/features/auth/presentation/screens/onboarding_screen.dart` | Implementation complete                   |
| `lib/shared/widgets/layout/layout.dart`                         | Exporter `BmPageDots`                     |
| `lib/l10n/app_fr.arb`                                           | Ajouter descriptions slides (si absentes) |
| `lib/l10n/app_en.arb`                                           | Ajouter descriptions slides (si absentes) |

### Fichiers en lecture seule (reference)

- `lib/config/routes/app_router.dart` — Routing existant (pas de modif necessaire)
- `lib/config/routes/route_names.dart` — Noms de routes
- `lib/config/theme/app_colors.dart` — Couleurs
- `lib/config/theme/app_text_styles.dart` — Typographie
- `lib/config/theme/app_dimensions.dart` — Dimensions
- `lib/shared/widgets/buttons/bm_primary_button.dart` — Bouton primaire
- `lib/shared/widgets/buttons/bm_ghost_button.dart` — Bouton ghost

---

## Delegation aux agents

| Agent               | Taches                                                         |
| ------------------- | -------------------------------------------------------------- |
| **design-ui**       | Implementation UI splash_screen, onboarding_screen, BmPageDots |
| **nanobana-expert** | Generation illustrations onboarding (etape 7, optionnel)       |
| **flutter-expert**  | Provider onboarding, logique redirection, tests                |

---

## Verification

1. `flutter analyze` — zero erreur
2. `flutter test` — tous les tests passent
3. Lancement app (`flutter run`) :
   - Premier lancement : splash (2-3s) → onboarding (4 slides) → swipe fonctionne → "Passer" redirige vers login → relancer → splash → login (onboarding ne reapparait pas)
   - Reset SharedPreferences → onboarding reapparait
4. Verifier dark mode et light mode
5. Verifier FR et EN (changer locale)

---

## Ordre d'execution recommande

```
Etape 0 (dep) → Etape 1 (provider) → Etape 5 (i18n) → Etape 3 (BmPageDots)
→ Etape 2 (splash) → Etape 4 (onboarding) → Etape 8 (tests)
```

L'etape 7 (illustrations) peut etre faite en parallele a tout moment.
