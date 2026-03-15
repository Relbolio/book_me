# Splash Screen and Onboarding

## Status: Draft

## Context

Premiere feature a implementer dans BookMe (Phase 1 — Fondations). Ce spec couvre les user stories US-010 (Splash Screen) et US-011 (Onboarding) telles que definies dans `userStories/01_splash_onboarding.md` (ref: `userStories/00_INDEX.md`, priorite P0).

L'objectif est de fournir une experience de premier lancement fluide : un splash screen de chargement suivi d'un parcours onboarding pour les nouveaux utilisateurs, ou une redirection directe vers l'accueil pour les utilisateurs deja connectes.

## User Stories

### US-010 : Affichage du Splash Screen

**En tant que** utilisateur
**Je veux** voir le logo BookMe au lancement de l'application
**Afin de** savoir que l'application est en cours de chargement

#### Criteres d'acceptation

- CA1 : Le logo BookMe s'affiche au centre de l'ecran
- CA2 : Le splash screen dure entre 2 et 3 secondes
- CA3 : Une animation de chargement est visible (spinner ou barre de progression)
- CA4 : Apres le splash, l'utilisateur est redirige vers l'onboarding (premiere ouverture) ou la page d'accueil (si deja connecte)

### US-011 : Parcours Onboarding (premiere ouverture)

**En tant que** nouvel utilisateur
**Je veux** decouvrir les fonctionnalites cles de BookMe via des ecrans de presentation
**Afin de** comprendre la valeur de l'application avant de m'inscrire

#### Criteres d'acceptation

- CA1 : 3 a 4 ecrans d'onboarding sont affiches sequentiellement
- CA2 : Chaque ecran presente un benefice cle (creation de sessions, partage, reservation, paiement)
- CA3 : Navigation par swipe ou boutons suivant/precedent
- CA4 : Indicateur de progression (dots) montrant la position actuelle
- CA5 : Bouton "Passer" pour sauter l'onboarding a tout moment
- CA6 : Dernier ecran avec bouton "Commencer" redirigeant vers l'inscription
- CA7 : L'onboarding ne s'affiche qu'a la premiere ouverture

## Requirements

### Functional

- Le splash screen affiche le logo BookMe centre avec un spinner de chargement en dessous
- La duree du splash est de 2-3 secondes, pendant lesquelles les donnees essentielles sont prechargees
- La redirection post-splash verifie : (1) token JWT valide → accueil, (2) flag `onboarding_completed` → inscription, (3) sinon → onboarding
- L'onboarding comporte 4 pages horizontales swipables :
  1. "Creez vos sessions"
  2. "Partagez en un clic"
  3. "Recevez des reservations"
  4. "Soyez paye facilement"
- Chaque page affiche une illustration, un titre et une description
- Un bouton "Passer" (ghost) est visible en haut a droite sur toutes les pages
- Des dots de progression animes indiquent la page courante
- Le bouton "Commencer" (primary) apparait sur la derniere page
- Le flag `onboarding_completed` est stocke en local storage (SharedPreferences)

### Non-functional

- Les animations doivent etre fluides (60fps) sur les appareils cibles
- Le splash screen doit fonctionner correctement en dark mode et light mode
- Les textes utilisateur sont internationalises via ARB (cles deja presentes : `onboardingCreateSessions`, `onboardingShareOneClick`, `onboardingReceiveBookings`, `onboardingGetPaid`, `start`, `skip`, `loading`)

## Design Context

> Aucun wireframe specifique n'existe pour ces ecrans. Le design est derive du design system etabli.

### Layout et Spacing

- **Splash** : Plein ecran, logo centre verticalement (`MainAxisAlignment.center`), spinner 48px sous le logo, padding horizontal `AppDimensions.screenPadding` (16px)
- **Onboarding** : `PageView` horizontal, chaque page en `Column` plein ecran. Illustration ~45% haut, texte ~30% milieu, zone CTA ~25% bas. Dots centres, bouton(s) en dessous avec padding `screenPadding` et marge basse 24px. Bouton "Passer" en haut a droite, 16px du bord

### Couleurs et Typography

- Splash background : `AppColors.of(context).background` (dark `#0F172A` / light `#F8FAFC`)
- Logo accent : gradient `AppColors.blue` → `AppColors.indigo`
- Spinner : `AppColors.blue`, strokeWidth 2.5, 24px
- Titre onboarding : `AppTextStyles.h2(context)` — 20px, bold, `textPrimary`, centre
- Description : `AppTextStyles.bodySm(context)` — 13px, `textSecondary`, centre
- Skip : `AppTextStyles.bodySemibold(context)`, couleur `textTertiary`
- Dots actif : `AppColors.blue` pill 20px ; inactif : `colors.surfaceElevated` cercle 8px
- Conteneur illustration : cercle/arrondi `colors.blueDim`, ~200x200px, icone 96px en `AppColors.blue`

### Composants Bm* existants a reutiliser

- `BmPrimaryButton` — bouton "Commencer" sur la derniere page
- `BmGhostButton` — bouton "Passer" (skip)

### Nouveaux composants a creer

- `BmPageDots` dans `shared/widgets/layout/` — indicateur de progression pour `PageView` (props: `total`, `current`, animation 200ms)

### Dark/Light Mode

- Splash dark : fond `#0F172A` dramatique ; light : `#F8FAFC` avec potentiel gradient subtil
- Illustration conteneur : `colors.blueDim` s'adapte automatiquement (alpha 0.15 dark / 0.08 light)
- Dots inactifs : `colors.surfaceElevated` (dark `#273548` / light `#F1F5F9`)
- `BmPrimaryButton` et `BmGhostButton` sont deja theme-aware

## Scope

### In scope

- Ecran splash screen avec logo et spinner
- Logique de redirection post-splash (onboarding / accueil / inscription)
- 4 ecrans d'onboarding avec navigation horizontale
- Composant `BmPageDots`
- Persistance du flag `onboarding_completed` via SharedPreferences
- Integration avec le systeme de routing (GoRouter)

### Out of scope

- Generation des illustrations pour les slides (sera deleguee a `nanobana-expert`)
- Configuration native du splash screen (launch screen iOS / splash XML Android)
- Authentification (traitee dans US-020+)
- Ecran d'accueil cible de la redirection

## Success Metrics

- Le splash s'affiche correctement au lancement et dure 2-3 secondes
- L'onboarding ne s'affiche qu'a la premiere ouverture
- La navigation (swipe, boutons, skip) fonctionne sans accroc
- Le rendu est correct en dark et light mode
- Tous les textes sont internationalises (FR + EN)
