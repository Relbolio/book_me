# Implementation Plan — Authentication Screens

**Spec source:** `_specs/auth-screens.md`
**User stories:** US-020, US-022, US-023, US-024, US-025
**Branch:** `claude/feature/auth-screens`

---

## Context

Deuxieme feature P0 du projet BookMe (Phase 1 — Fondations). L'objectif est d'implementer les ecrans d'authentification complets : inscription (email/password + Google Sign-In), connexion, recuperation de mot de passe, verification email, et deconnexion. Les ecrans splash/onboarding sont deja implementes et redirigent vers `/auth/login` et `/auth/register` via les boutons "Passer" et "Commencer".

---

## Current code state

| Element | Status | File |
|---|---|---|
| SplashScreen | OK | `features/auth/presentation/screens/splash_screen.dart` |
| OnboardingScreen | OK | `features/auth/presentation/screens/onboarding_screen.dart` |
| LoginScreen | Placeholder (20 lignes, TODO) | `features/auth/presentation/screens/login_screen.dart` |
| RegisterScreen | Placeholder (20 lignes, TODO) | `features/auth/presentation/screens/register_screen.dart` |
| ForgotPasswordScreen | Placeholder (18 lignes, TODO) | `features/auth/presentation/screens/forgot_password_screen.dart` |
| RoleSelectionScreen | Placeholder (18 lignes, TODO) | `features/auth/presentation/screens/role_selection_screen.dart` |
| AuthForm widget | Placeholder (13 lignes, TODO) | `features/auth/presentation/widgets/auth_form.dart` |
| OtpInput widget | Placeholder (19 lignes, TODO) | `features/auth/presentation/widgets/otp_input.dart` |
| AuthService | OK (Google Sign-In = TODO stub) | `services/auth/auth_service.dart` |
| AuthController | OK (5 methodes implementees) | `features/auth/providers/auth_controller.dart` |
| AuthProvider | OK | `features/auth/providers/auth_provider.dart` |
| OnboardingProvider | OK | `features/auth/providers/onboarding_provider.dart` |
| AppRouter | OK (routes definies, redirect logic) | `config/routes/app_router.dart` |
| RouteNames | OK (tous les chemins) | `config/routes/route_names.dart` |
| User model (Freezed) | OK | `data/Datamodel/models/user.dart` |
| Validators | OK (email, password, phone) | `core/validators.dart` |
| AppException (AuthException) | OK | `core/app_exception.dart` |
| ARB keys | Partiellement OK (login, register, email, password existent) | `l10n/app_fr.arb`, `l10n/app_en.arb` |
| BmTextField | OK | `shared/widgets/inputs/bm_text_field.dart` |
| BmPrimaryButton | OK | `shared/widgets/buttons/bm_primary_button.dart` |
| BmGhostButton | OK | `shared/widgets/buttons/bm_ghost_button.dart` |
| BmOutlineButton | OK | `shared/widgets/buttons/bm_outline_button.dart` |
| BmTabRow | OK | `shared/widgets/layout/bm_tab_row.dart` |
| BmSuccessCircle | OK | `shared/widgets/feedback/bm_success_circle.dart` |
| BmDivider | OK | `shared/widgets/layout/bm_divider.dart` |
| BmConfirmDialog | Missing | A creer |
| BmOtpInput | Missing (stub dans features/) | A creer dans `shared/widgets/inputs/` |
| BmSocialAuthButton | Missing | A creer |
| BmPasswordStrengthBar | Missing | A creer |
| google_sign_in package | Missing dans pubspec.yaml | A ajouter |

---

## Implementation steps

### Step 1 — Ajouter les dependances manquantes

- [ ] Ajouter `google_sign_in` dans `pubspec.yaml`
- [ ] Executer `flutter pub get`

### Step 2 — Ajouter les cles de traduction ARB (FR + EN)

- [ ] Ajouter dans `app_fr.arb` et `app_en.arb` les cles manquantes pour l'authentification :
  - Ecran inscription : `registerTitle`, `registerSubtitle`, `firstName`, `lastName`, `confirmPassword`, `createAccount`, `alreadyHaveAccount`, `signInLink`, `continueWithGoogle`, `orSeparator`, `passwordHint` (criteres), `emailAlreadyUsed`, `registrationSuccess`
  - Ecran connexion : `loginTitle`, `loginSubtitle`, `signIn`, `noAccount`, `signUpLink`, `forgotPasswordLink`, `invalidCredentials`, `loginSuccess`
  - Ecran mot de passe oublie : `forgotPasswordTitle`, `forgotPasswordSubtitle`, `sendResetLink`, `resetLinkSent`, `resetLinkSentDesc`, `backToLogin`
  - Ecran verification email : `emailVerificationTitle`, `emailVerificationDesc`, `resendEmail`, `emailVerified`
  - Force mot de passe : `passwordWeak`, `passwordMedium`, `passwordStrong`
  - Deconnexion : `signOut`, `signOutConfirmTitle`, `signOutConfirmDesc`, `signOutConfirmYes`, `signOutConfirmNo`
  - Erreurs : `emailRequired`, `passwordRequired`, `firstNameRequired`, `lastNameRequired`, `passwordTooShort`, `passwordNoUppercase`, `passwordNoDigit`, `passwordMismatch`
- [ ] Executer `flutter gen-l10n`

### Step 3 — Creer les nouveaux composants partages (delegation design-ui)

#### Step 3a — BmPasswordStrengthBar

- [ ] Creer `shared/widgets/feedback/bm_password_strength_bar.dart`
- Props : `String password` (evalue la force en temps reel)
- 3 segments colores : `AppColors.red` → `AppColors.amber` → `AppColors.green`
- Label textuel : "Faible" / "Moyen" / "Fort" (via `context.l10n`)
- Utiliser `Validators.password()` pour la logique de validation

#### Step 3b — BmSocialAuthButton

- [ ] Creer `shared/widgets/buttons/bm_social_auth_button.dart`
- Props : `String label`, `Widget icon`, `VoidCallback onPressed`, `bool isLoading`
- Bouton outlined pleine largeur, bordure `colors.glassBorder`, icone a gauche (20px), label centre
- Support dark/light mode via tokens du design system

#### Step 3c — BmOtpInput

- [ ] Remplacer le stub `features/auth/presentation/widgets/otp_input.dart` par une implementation dans `shared/widgets/inputs/bm_otp_input.dart`
- Props : `int length` (default 6), `ValueChanged<String> onCompleted`
- Rangee de cases individuelles : 46x52px, `radiusXs`, `colors.surface` bg, `colors.glassBorder` bordure
- Case active : `AppColors.blue` bordure + `colors.blueDim` fill
- Auto-focus sur la case suivante apres saisie

#### Step 3d — BmConfirmDialog

- [ ] Creer `shared/widgets/dialogs/bm_confirm_dialog.dart`
- Props : `String title`, `String description`, `String confirmLabel`, `String cancelLabel`, `VoidCallback onConfirm`
- Utiliser `showDialog` + `AlertDialog` avec style du design system
- Fonction helper `showBmConfirmDialog(context, ...)` pour usage simplifie

### Step 4 — Completer le service Google Sign-In

- [ ] Implementer `signInWithGoogle()` dans `services/auth/auth_service.dart`
- Remplacer le TODO stub par l'integration du SDK `google_sign_in`
- Obtenir les credentials Google et les passer a `FirebaseAuth.signInWithCredential()`
- Wrap les erreurs dans `AuthException`

### Step 5 — Mettre a jour le AuthController

- [ ] Ajouter methode `signInWithGoogle()` dans `features/auth/providers/auth_controller.dart`
- Appeler `authService.signInWithGoogle()`
- Verifier si l'utilisateur existe deja dans Firestore (via `UserFirestoreService`)
- Si nouvel utilisateur → creer le document User avec `authProvider: google`, pre-remplir nom/email depuis le profil Google
- Si utilisateur existant → connexion directe

- [ ] Ajouter methode `sendEmailVerification()` dans le controller
- Appeler `FirebaseAuth.instance.currentUser?.sendEmailVerification()`

- [ ] Ajouter methode `checkEmailVerified()` dans le controller
- Recharger l'utilisateur Firebase (`currentUser.reload()`) et verifier `emailVerified`

### Step 6 — Implementer l'ecran d'inscription (delegation design-ui)

- [ ] Implementer `features/auth/presentation/screens/register_screen.dart`
- Layout single-column scrollable avec `screenPadding`
- Header : illustration/logo + titre `context.l10n.registerTitle` (h2) + sous-titre (bodySm)
- Champs : `BmTextField` pour prenom, nom, email, mot de passe (avec `obscureText` + toggle visibilite)
- `BmPasswordStrengthBar` sous le champ mot de passe
- `BmPrimaryButton` "Creer un compte" avec `isLoading`
- `BmDivider` avec texte "ou"
- `BmSocialAuthButton` "Continuer avec Google"
- Lien footer : "Deja un compte ? Se connecter" → navigation vers `/auth/login`
- Validation via `Validators` (email, password, required)
- Appel `authControllerProvider.signUpWithEmail()` au submit
- Gestion erreurs (email deja utilise, etc.) avec snackbar

### Step 7 — Implementer l'ecran de connexion (delegation design-ui)

- [ ] Implementer `features/auth/presentation/screens/login_screen.dart`
- Layout single-column scrollable avec `screenPadding`
- Header : illustration/logo + titre `context.l10n.loginTitle` (h2) + sous-titre (bodySm)
- Champs : `BmTextField` pour email + mot de passe (avec toggle visibilite)
- Lien "Mot de passe oublie ?" sous le champ mot de passe → navigation vers `/auth/forgot-password`
- `BmPrimaryButton` "Se connecter" avec `isLoading`
- `BmDivider` avec texte "ou"
- `BmSocialAuthButton` "Continuer avec Google"
- Lien footer : "Pas de compte ? S'inscrire" → navigation vers `/auth/register`
- Validation via `Validators` (email, password)
- Appel `authControllerProvider.signInWithEmail()` au submit
- Gestion erreurs (identifiants incorrects) avec snackbar

### Step 8 — Implementer l'ecran de verification email (delegation design-ui)

- [ ] Creer `features/auth/presentation/screens/email_verification_screen.dart`
- Affiche un message indiquant qu'un email de verification a ete envoye
- `BmSuccessCircle` avec icone email
- Texte explicatif (bodySm, textSecondary)
- `BmPrimaryButton` "Verifier" — appelle `checkEmailVerified()`, si verifie → naviguer vers role selection
- `BmGhostButton` "Renvoyer l'email" — appelle `sendEmailVerification()`
- Poll periodique optionnel ou verification manuelle au clic

- [ ] Ajouter la route dans `app_router.dart` : `/auth/email-verification`
- [ ] Ajouter le nom de route dans `route_names.dart` : `emailVerification`

### Step 9 — Implementer l'ecran de recuperation de mot de passe (delegation design-ui)

- [ ] Implementer `features/auth/presentation/screens/forgot_password_screen.dart`
- Layout single-column avec `screenPadding`
- Header : titre `context.l10n.forgotPasswordTitle` (h2) + sous-titre explicatif (bodySm)
- Champ email : `BmTextField` avec validation `Validators.email()`
- `BmPrimaryButton` "Envoyer le lien" avec `isLoading`
- Apres envoi reussi : afficher etat succes avec `BmSuccessCircle` + message de confirmation
- Lien "Retour a la connexion" → navigation vers `/auth/login`
- Appel `authControllerProvider.resetPassword()` au submit

### Step 10 — Mettre a jour la logique de redirection du router

- [ ] Modifier `config/routes/app_router.dart` pour gerer le flux post-inscription :
  - Apres inscription email → rediriger vers `/auth/email-verification`
  - Apres verification email → rediriger vers `/auth/role-selection`
  - Apres Google Sign-In (nouvel utilisateur) → rediriger vers `/auth/role-selection`
  - Apres Google Sign-In (utilisateur existant) → rediriger vers espace selon role
- [ ] Ajouter la route GoRoute pour `/auth/email-verification`
- [ ] Verifier que la redirection post-splash fonctionne : utilisateur avec email non verifie → ecran de verification

### Step 11 — Creer un provider pour le formulaire d'inscription

- [ ] Creer `features/auth/providers/register_form_provider.dart`
- StateNotifier ou simple state pour gerer : champs du formulaire, validation, etat de soumission
- Exposer les erreurs de validation par champ
- Gerer le toggle visibilite mot de passe

### Step 12 — Creer un provider pour le formulaire de connexion

- [ ] Creer `features/auth/providers/login_form_provider.dart`
- Gerer : champs email/mot de passe, validation, etat de soumission
- Exposer les erreurs de validation par champ

### Step 13 — Implementer la logique de deconnexion

- [ ] Utiliser le `BmConfirmDialog` cree au Step 3d
- Appeler `authControllerProvider.signOut()` apres confirmation
- La suppression du token et la redirection vers `/auth/login` sont geres par le router (le changement d'auth state declenche la redirection)
- Cette fonctionnalite sera integree dans les ecrans profil (createur/reservant) quand ils seront implementes — pour l'instant, preparer seulement la logique et le dialog

### Step 14 — Supprimer le stub auth_form.dart et otp_input.dart local

- [ ] Supprimer `features/auth/presentation/widgets/auth_form.dart` (stub inutile, les formulaires sont dans les screens)
- [ ] Supprimer `features/auth/presentation/widgets/otp_input.dart` (remplace par `BmOtpInput` dans shared/)
- Note : `BmOtpInput` est cree au Step 3c mais ne sera utilise dans un ecran que lors de l'implementation future de US-021 (inscription telephone)

### Step 15 — Verification et tests

- [ ] `flutter analyze` — zero erreurs
- [ ] `flutter gen-l10n` — regenerer les traductions
- [ ] Verifier manuellement :
  - Bouton "Commencer" (onboarding) → ecran inscription
  - Bouton "Passer" (onboarding) → ecran connexion
  - Inscription email → email verification → role selection
  - Connexion email → redirection selon role
  - Google Sign-In → redirection (nouveau ou existant)
  - Mot de passe oublie → envoi email → retour connexion
  - Validation mot de passe (force bar + rejet si non conforme)
  - Dark mode et light mode sur tous les ecrans
  - Textes FR et EN

---

## Files to create / modify

### New files

| File | Description |
|---|---|
| `shared/widgets/feedback/bm_password_strength_bar.dart` | Indicateur visuel de force du mot de passe (3 segments colores + label) |
| `shared/widgets/buttons/bm_social_auth_button.dart` | Bouton d'authentification sociale (Google) avec icone + label |
| `shared/widgets/inputs/bm_otp_input.dart` | Saisie OTP multi-cases (4-6 chiffres) |
| `shared/widgets/dialogs/bm_confirm_dialog.dart` | Dialog de confirmation generique avec titre, description, boutons |
| `features/auth/presentation/screens/email_verification_screen.dart` | Ecran d'attente de verification email |
| `features/auth/providers/register_form_provider.dart` | Provider pour l'etat du formulaire d'inscription |
| `features/auth/providers/login_form_provider.dart` | Provider pour l'etat du formulaire de connexion |

### Files to modify

| File | Modification |
|---|---|
| `pubspec.yaml` | Ajouter `google_sign_in` |
| `l10n/app_fr.arb` | Ajouter ~30 cles de traduction auth |
| `l10n/app_en.arb` | Ajouter ~30 cles de traduction auth (EN) |
| `features/auth/presentation/screens/login_screen.dart` | Remplacer placeholder par implementation complete |
| `features/auth/presentation/screens/register_screen.dart` | Remplacer placeholder par implementation complete |
| `features/auth/presentation/screens/forgot_password_screen.dart` | Remplacer placeholder par implementation complete |
| `services/auth/auth_service.dart` | Implementer `signInWithGoogle()` |
| `features/auth/providers/auth_controller.dart` | Ajouter `signInWithGoogle()`, `sendEmailVerification()`, `checkEmailVerified()` |
| `config/routes/app_router.dart` | Ajouter route email-verification, ajuster redirect logic |
| `config/routes/route_names.dart` | Ajouter `emailVerification` |

### Files to delete

| File | Raison |
|---|---|
| `features/auth/presentation/widgets/auth_form.dart` | Stub inutile |
| `features/auth/presentation/widgets/otp_input.dart` | Remplace par `BmOtpInput` dans shared/ |

### Read-only files (reference)

- `features/auth/presentation/screens/onboarding_screen.dart` — verifier que les boutons naviguent correctement
- `features/auth/providers/auth_provider.dart` — providers d'etat auth existants
- `features/auth/providers/onboarding_provider.dart` — logique onboarding completed
- `core/validators.dart` — validateurs email, password, phone existants
- `core/app_exception.dart` — AuthException pour la gestion d'erreurs
- `core/extensions/context_ext.dart` — `context.l10n`, `showSnackBar()`
- `data/Datamodel/models/user.dart` — modele User Freezed
- `data/Datamodel/enums/auth_provider.dart` — enum AuthProvider
- `data/Datamodel/enums/user_role.dart` — enum UserRole
- `config/theme/app_colors.dart` — palette de couleurs
- `config/theme/app_text_styles.dart` — styles typographiques
- `config/theme/app_dimensions.dart` — dimensions et espacements

---

## Agent delegation

| Agent | Tasks |
|---|---|
| **design-ui** | Step 3a (BmPasswordStrengthBar), Step 3b (BmSocialAuthButton), Step 3c (BmOtpInput), Step 3d (BmConfirmDialog), Step 6 (RegisterScreen UI), Step 7 (LoginScreen UI), Step 8 (EmailVerificationScreen UI), Step 9 (ForgotPasswordScreen UI) |
| **flutter-expert** | Step 1 (dependances), Step 4 (Google Sign-In service), Step 5 (AuthController methodes), Step 10 (router redirect), Step 11 (register form provider), Step 12 (login form provider), Step 13 (logique deconnexion), Step 14 (cleanup stubs) |

---

## Verification

1. `flutter analyze` — zero erreurs
2. `flutter gen-l10n` — generation reussie sans warnings
3. Navigation onboarding → auth : bouton "Commencer" ouvre inscription, bouton "Passer" ouvre connexion
4. Inscription email : formulaire valide, compte cree, email de verification envoye
5. Connexion email : formulaire valide, redirection selon role
6. Google Sign-In : flux OAuth complet, creation ou connexion automatique
7. Mot de passe oublie : email de reinitialisation envoye, message de confirmation
8. Validation mot de passe : barre de force reactive, rejet des mots de passe faibles
9. Dark mode / Light mode : rendu correct sur tous les ecrans
10. i18n : textes FR et EN affiches correctement

---

## Recommended execution order

```
Step 1  (dependances)           — prerequis pour tout le reste
Step 2  (ARB keys)              — prerequis pour tous les ecrans
    |
    v
Step 3a-3d (composants shared) — en PARALLELE (4 agents design-ui)
    |
    v
Step 4  (Google Sign-In service) \
Step 5  (AuthController)          |— en PARALLELE
Step 11 (register form provider)  |
Step 12 (login form provider)    /
    |
    v
Step 6  (RegisterScreen)  \
Step 7  (LoginScreen)       |— en PARALLELE (design-ui)
Step 8  (EmailVerification) |
Step 9  (ForgotPassword)   /
    |
    v
Step 10 (router redirect)  — depend des ecrans crees
Step 13 (logique deconnexion)
Step 14 (cleanup stubs)
    |
    v
Step 15 (verification)     — final
```

Dependances critiques :
- Steps 3a-3d doivent etre termines AVANT Steps 6-9 (les ecrans utilisent les composants)
- Steps 4-5 doivent etre termines AVANT Steps 6-7 (les ecrans appellent les providers)
- Step 10 depend de Step 8 (nouvelle route email-verification)
