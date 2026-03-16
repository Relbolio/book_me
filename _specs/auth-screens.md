# Authentication Screens

## Status: Draft

## Context

Deuxieme feature a implementer dans BookMe (Phase 1 — Fondations, priorite P0). Ce spec couvre les user stories US-020 a US-025 telles que definies dans `userStories/02_authentification.md` (ref: `userStories/00_INDEX.md`).

L'objectif est d'implementer le flux complet d'authentification : inscription (email, Google), connexion, recuperation de mot de passe, et deconnexion. Les ecrans d'onboarding existants (splash + onboarding) redirigent deja vers `/auth/login` et `/auth/register` via les boutons "Passer" et "Commencer" — ces ecrans cibles sont actuellement des placeholders a remplacer.

**Prerequis** : Les boutons "Commencer" et "Passer" de l'onboarding sont deja cables (navigation vers `/auth/register` et `/auth/login` respectivement). Verifier que ces actions fonctionnent correctement apres implementation des vrais ecrans.

## User Stories

### US-020 : Inscription par email et mot de passe

**En tant que** nouvel utilisateur
**Je veux** m'inscrire avec mon adresse email et un mot de passe
**Afin de** creer un compte BookMe

#### Criteres d'acceptation

- CA1 : Un formulaire affiche les champs email et mot de passe
- CA2 : Le mot de passe doit respecter les criteres de securite (8 caracteres minimum, 1 majuscule, 1 chiffre)
- CA3 : Un email de confirmation est envoye avec un lien de validation
- CA4 : L'utilisateur ne peut pas acceder a l'application tant que l'email n'est pas verifie
- CA5 : Un message d'erreur s'affiche si l'email est deja utilise
- CA6 : Un token JWT est genere a la connexion reussie

### US-022 : Inscription / Connexion via Google Sign-In

**En tant que** nouvel utilisateur
**Je veux** m'inscrire ou me connecter avec mon compte Google
**Afin de** gagner du temps en evitant de remplir un formulaire

#### Criteres d'acceptation

- CA1 : Un bouton "Continuer avec Google" est affiche sur l'ecran de connexion
- CA2 : Le flux OAuth 2.0 Google est declenche au clic
- CA3 : Si c'est une premiere connexion, un compte est cree automatiquement
- CA4 : Si le compte existe deja, l'utilisateur est connecte directement
- CA5 : Le nom et l'email Google sont recuperes pour pre-remplir le profil

### US-023 : Connexion utilisateur existant

**En tant que** utilisateur existant
**Je veux** me connecter a mon compte
**Afin de** acceder a mon espace (createur ou reservant)

#### Criteres d'acceptation

- CA1 : Un formulaire de connexion permet la saisie email + mot de passe
- CA3 : Un message d'erreur clair s'affiche si les identifiants sont incorrects
- CA4 : Apres connexion reussie, l'utilisateur est redirige vers son espace selon son role
- CA5 : Le token JWT est genere et stocke pour les sessions suivantes

### US-024 : Recuperation de mot de passe

**En tant que** utilisateur
**Je veux** reinitialiser mon mot de passe si je l'ai oublie
**Afin de** retrouver l'acces a mon compte

#### Criteres d'acceptation

- CA1 : Un lien "Mot de passe oublie ?" est visible sur l'ecran de connexion
- CA2 : L'utilisateur peut saisir son email
- CA3 : Si email : un lien de reinitialisation est envoye par email
- CA5 : L'utilisateur peut definir un nouveau mot de passe
- CA6 : Le nouveau mot de passe respecte les memes criteres de securite que l'inscription
- CA7 : Un message de confirmation s'affiche apres reinitialisation reussie

### US-025 : Deconnexion

**En tant que** utilisateur connecte
**Je veux** me deconnecter de l'application
**Afin de** securiser mon compte

#### Criteres d'acceptation

- CA1 : Un bouton "Se deconnecter" est accessible depuis le profil
- CA2 : Le token JWT est invalide cote serveur
- CA3 : Les donnees locales sensibles sont supprimees
- CA4 : L'utilisateur est redirige vers l'ecran de connexion
- CA5 : Une confirmation est demandee avant la deconnexion

## Requirements

### Functional

- **Ecran d'inscription** : formulaire avec champs nom, prenom, email, mot de passe. Bouton "Continuer avec Google". Lien vers connexion
- **Validation mot de passe** : 8 caracteres minimum, au moins 1 majuscule, au moins 1 chiffre. Indicateur visuel de force en temps reel
- **Google Sign-In** : SDK natif iOS + Android. Creation automatique de compte si premiere connexion. Pre-remplissage du profil avec nom et email Google
- **Ecran de connexion** : email. Champs identifiant + mot de passe. Lien "Mot de passe oublie ?". Bouton Google Sign-In. Lien vers inscription
- **Recuperation mot de passe** : saisie email . Email → lien de reinitialisation (expire 1h). Formulaire nouveau mot de passe avec memes criteres de securite
- **Deconnexion** : dialog de confirmation. Suppression token local. Redirection vers ecran de connexion
- **Post-connexion** : redirection vers l'espace correspondant au role de l'utilisateur (createur ou reservant)
- **Verification email** : blocage de l'acces tant que l'email n'est pas verifie (ecran d'attente avec option de renvoi)

### Non-functional

- Utiliser Firebase Auth pour la gestion des comptes (email/password, Google)
- Le token JWT doit etre stocke de maniere securisee (flutter_secure_storage)
- Implementer un mecanisme de refresh token pour eviter les deconnexions frequentes
- Le lien de reinitialisation par email expire apres 1 heure
- Toutes les animations fluides a 60fps
- Tous les textes internationalises via ARB (FR + EN)
- Support dark mode et light mode

## Design Context

> Ecran #3 (Inscription/Connexion) et Ecran #4 (Mot de passe oublie) ne sont pas presents dans les wireframes HTML existants. Le design est derive du design system etabli.

### Layout et Spacing

- Toutes les pages auth suivent un layout single-column scrollable : `screenPadding = 16px` horizontal
- Header brande en haut : logo/illustration + titre `AppTextStyles.h2` + sous-titre `AppTextStyles.bodySm` en `colors.textSecondary`
- Champs de formulaire empiles avec `itemGap = 10px` entre eux
- CTA principal en bas : `BmPrimaryButton` pleine largeur (48px hauteur)
- Footer avec lien texte : `AppTextStyles.bodySm` + span inline `AppColors.blue`
- Ecran OTP : bloc digit-entry centre, `sectionMarginTop = 24px` entre groupes logiques

### Couleurs et Typography

- Background : `colors.background` (dark `#0F172A` / light `#F8FAFC`)
- Surface formulaire : `colors.surface` (dark `#1E293B` / light `#FFFFFF`)
- Focus ring input : `AppColors.blue` width 1.5 + `colors.blueGlow` outer glow
- Erreur : `AppColors.red` bordure + `colors.redDim` background tint
- Succes (email envoye, OTP verifie) : `AppColors.green` + `colors.greenDim`
- Titres : `AppTextStyles.h2(context)` (20px w700)
- Sous-titres : `AppTextStyles.bodySm(context)` (13px, `textSecondary`)
- Liens : `AppTextStyles.body(context).copyWith(color: AppColors.blue)`
- Toggle label (Email) : `AppTextStyles.label(context)` dans `BmTabRow`

### Composants Bm\* existants a reutiliser

- `BmTextField` — email, mot de passe (avec `obscureText`), nouveau mot de passe. Le slot `suffixIcon` gere l'icone visibilite
- `BmPrimaryButton` — CTA principal sur chaque ecran. `isLoading = true` pour l'etat de soumission async
- `BmGhostButton` — actions secondaires (Retour, Annuler)
- `BmTabRow` — Email sur les ecrans connexion et mot de passe oublie
- `BmSuccessCircle` — confirmation apres envoi email reset ou verification OTP reussie
- `BmDivider` — separateur "ou" entre formulaire et bouton Google Sign-In
- `BmConfirmDialog` (via `showBmConfirmDialog`) — confirmation de deconnexion (US-025)

### Nouveaux composants a creer

- `BmOtpInput` (`shared/widgets/inputs/`) — rangee de 4-6 cases individuelles pour saisie de chiffres (46x52px, `radiusXs`, `colors.surface` bg, `colors.glassBorder` bordure → `AppColors.blue` bordure + `colors.blueDim` fill quand actif/rempli)
- `BmSocialAuthButton` (`shared/widgets/buttons/`) — bouton outlined pleine largeur avec logo SVG (Google) + label. Similaire a `BmGhostButton` avec slot icone gauche 20px et label centre
- `BmPasswordStrengthBar` (`shared/widgets/feedback/`) — barre horizontale 3-4 segments colores (red → amber → green) se mettant a jour en temps reel + label ("Faible / Moyen / Fort")

### Dark / Light Mode

- Les zones formulaire (`colors.surface`) s'inversent correctement : dark `#1E293B` vs light `#FFFFFF`
- `BmSocialAuthButton` doit utiliser `colors.glassBorder` pour sa bordure (pas de gris hardcode)
- `BmOtpInput` : fill actif via `colors.blueDim` (alpha 0.08 light / 0.15 dark)
- Segments force mot de passe : `AppColors.red`, `AppColors.amber`, `AppColors.green` — constantes statiques identiques dans les deux modes
- Les ecrans auth sont hors du shell de navigation (pas de `BmBottomTabBar`, pas de `BmTopBar`) — `backgroundColor: colors.background` explicite sur le `Scaffold`

## Scope

### In scope

- Implementation complete de l'ecran d'inscription (email/password, Google)
- Implementation complete de l'ecran de connexion (email, Google)
- Ecran de recuperation de mot de passe (email )
- Ecran de verification email (attente de validation)
- Logique de deconnexion avec dialog de confirmation
- 4 nouveaux composants partages : `BmOtpInput`, `BmSocialAuthButton`, `BmPasswordStrengthBar`
- Services Firebase Auth (email/password, Google Sign-In)
- Providers Riverpod pour l'etat d'authentification
- Validation des formulaires (email, mot de passe)
- Internationalisation de tous les textes (FR + EN)
- Verification que les boutons "Commencer" et "Passer" de l'onboarding naviguent correctement vers les nouveaux ecrans

### Out of scope

- Selection du role (US-030, traitee dans `03_selection_role.md`)
- Profil utilisateur (creation/edition)
- Configuration Firebase (FlutterFire CLI setup — prerequis suppose actif)
- Configuration native Google Sign-In (SHA-1, OAuth client IDs)
- Ecrans d'accueil createur/reservant (cibles de la redirection post-connexion)

## Success Metrics

- L'inscription par email cree un compte Firebase et envoie un email de verification
- Google Sign-In cree ou connecte un compte existant
- La connexion fonctionne avec email
- La recuperation de mot de passe envoie un email ou un OTP selon le mode choisi
- La deconnexion supprime le token local et redirige vers la connexion
- La validation de mot de passe rejette les mots de passe non conformes avec feedback visuel
- Les boutons "Commencer" (onboarding) et "Passer" naviguent correctement vers les ecrans d'inscription et de connexion
- Tous les textes sont internationalises (FR + EN)
- Le rendu est correct en dark et light mode
