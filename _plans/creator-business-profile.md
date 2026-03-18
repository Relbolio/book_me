# Implementation Plan — Creator Business Profile

**Spec source:** `_specs/creator-business-profile.md`
**User stories:** US-040 (Saisie profil business) + US-041 (Upload logo)
**Branch:** `claude/feature/creator-business-profile`

---

## Context

Quatrième feature de BookMe (Phase 2 — Créateur Core, P0). L'objectif est d'implémenter le formulaire de création de profil business pour les créateurs (nom, description, secteur, adresse/visio, logo optionnel), la logique de redirection conditionnelle basée sur la complétion du profil, et l'écran d'accueil créateur avec données placeholder.

---

## Current code state

| Element | Status | File |
|---|---|---|
| CreatorProfile model (Freezed) | OK | `data/Datamodel/models/creator_profile.dart` |
| Sector enum (9 secteurs) | OK | `data/Datamodel/enums/sector.dart` |
| User model (onboardingCompleted) | OK | `data/Datamodel/models/user.dart` |
| CreatorProfileService (Firestore CRUD) | OK | `services/firestore/user_firestore_service.dart` |
| StorageService (uploadBusinessLogo) | OK | `services/storage/storage_service.dart` |
| creatorProfileProvider (Stream) | OK | `features/creator/providers/creator_profile_provider.dart` |
| creatorProfileControllerProvider (AsyncNotifier) | OK | `features/creator/providers/creator_profile_provider.dart` |
| CreatorProfileScreen | Placeholder (TODO) | `features/creator/presentation/screens/creator_profile_screen.dart` |
| CreatorHomeScreen | Placeholder (TODO) | `features/creator/presentation/screens/creator_home_screen.dart` |
| AppRouter (_profileBasedTarget) | OK — needs modification | `config/routes/app_router.dart` |
| RouteNames | OK — may need new route | `config/routes/route_names.dart` |
| image_picker dependency | OK | `pubspec.yaml` |
| firebase_storage dependency | OK | `pubspec.yaml` |
| BmLogoUploadPicker | To create | `shared/widgets/media/` |
| BmReservationItem | To create | `shared/widgets/cards/` |
| ARB translations (creator profile keys) | Missing ~25 keys | `l10n/app_fr.arb` + `app_en.arb` |

---

## Implementation steps

### Step 1 — Add i18n keys (ARB files)

- [ ] Add all new translation keys to `app_fr.arb` and `app_en.arb`
- Keys needed (approx. 25):
  - Formulaire: `businessProfileTitle`, `businessName`, `businessNameHint`, `businessDescription`, `businessDescriptionHint`, `sectorSelection`, `physicalAddress`, `physicalAddressHint`, `visioLink`, `visioLinkHint`, `createMyProfile`, `optionalLabel`, `requiredFields`, `addressOrVisioRequired`
  - Secteurs: `sectorHotellerie`, `sectorRestauration`, `sectorMedical`, `sectorBeaute`, `sectorSport`, `sectorFormation`, `sectorConseil`, `sectorServicesDomicile`, `sectorTourisme`
  - Upload: `uploadLogo`, `chooseFromGallery`, `takePhoto`, `removeImage`, `imageTooLarge`, `invalidImageFormat`
  - Validation: `fieldRequired`, `descriptionTooLong`, `characterCount`
  - Accueil: `greetingCreator`, `totalSessions`, `fillRate`, `revenue`, `createASession`, `todayReservations`, `mySessions`, `noSessionsYet`, `noReservationsToday`
- [ ] Run `flutter gen-l10n` after adding keys

### Step 2 — Create BmLogoUploadPicker widget

- [ ] Create `shared/widgets/media/bm_logo_upload_picker.dart`
- **Agent delegation: design-ui**
- Props: `imageFile` (File?), `imageUrl` (String?), `onTap` (VoidCallback), `onRemove` (VoidCallback?), `size` (double, default 96)
- Design: Circular 96px zone with gradient `AppColors.blue → AppColors.indigo`
- Default state: generic business icon centered
- With image: preview in circle with ClipOval
- Camera overlay: 28px circle at bottom-right, `AppColors.blue` bg, white camera icon
- Remove button: visible when image selected (small X icon at top-right)
- Mode-agnostic (gradient is fixed colors)

### Step 3 — Create BmReservationItem widget

- [ ] Create `shared/widgets/cards/bm_reservation_item.dart`
- **Agent delegation: design-ui**
- Props: `initials` (String), `name` (String), `sessionInfo` (String), `time` (String)
- Design: Row layout — circle initiales (34px, `colors.surfaceElevated`) + Column(name, sessionInfo) + time chip right-aligned
- Export from `cards.dart` barrel

### Step 4 — Update barrel exports

- [ ] Add BmLogoUploadPicker export to `shared/widgets/media/` (no barrel exists — add to `shared_widgets.dart`)
- [ ] Add BmReservationItem export to `shared/widgets/cards/cards.dart`
- [ ] Add both to main `shared_widgets.dart` barrel

### Step 5 — Create image picker helper provider

- [ ] Create `features/creator/providers/image_picker_provider.dart`
- Provider wrapping `ImagePicker` for testability
- Method: `pickImage(source)` → returns `File?`
- Validate format (JPG, PNG, WEBP) and size (max 2 Mo)
- Return null if invalid with error info

### Step 6 — Update CreatorProfileController for logo upload

- [ ] Modify `features/creator/providers/creator_profile_provider.dart`
- Add `createProfileWithLogo(CreatorProfile profile, File? logoFile)` method:
  1. If logoFile != null → call `storageService.uploadBusinessLogo(userId, logoFile)` → get URL
  2. Create profile with `businessLogoUrl` set to URL (or null)
  3. Call `creatorProfileControllerProvider.createProfile(profile)`
  4. Update User `onboardingCompleted: true` via `userFirestoreService.updateUser()`
- Depends on: `storageServiceProvider`, `userFirestoreServiceProvider`

### Step 7 — Implement CreatorProfileScreen (form)

- [ ] Replace placeholder in `features/creator/presentation/screens/creator_profile_screen.dart`
- **Agent delegation: design-ui** for the UI, logic stays in provider
- Screen structure (scrollable, single column):
  1. `BmScreenLabel` — "PROFIL BUSINESS"
  2. `BmLogoUploadPicker` — centered, tap opens gallery/camera choice
  3. `BmTextField` — businessName (required, validator)
  4. `BmTextField` — businessDescription (required, maxLines: 4, maxLength: 300, counter)
  5. `BmCard` containing `BmCategoryItem` grid (3 columns, 9 sectors) — single selection
  6. `BmDivider` — separation obligatoire/optionnel
  7. `BmBadge(variant: blue)` — "Optionnel" label
  8. `BmTextField` — physicalAddress (optional)
  9. `BmTextField` — defaultVisioLink (optional)
  10. `BmStickyCta` with `BmPrimaryButton` — "Créer mon profil"
- Validation:
  - businessName non vide
  - businessDescription non vide, ≤ 300 chars
  - sector sélectionné
  - Au moins adresse OU lien visio rempli (CA6)
- On submit: call controller `createProfileWithLogo()`
- Show loading state on button during submission
- Show error via `context.showBmSnackBar()` on failure
- Navigate to `creatorHome` on success
- File may need splitting if > 100 lines → extract form body into separate widget file

### Step 8 — Create profile form state provider

- [ ] Create `features/creator/providers/profile_form_provider.dart`
- StateNotifier or simple StateProvider for form state:
  - `selectedSector` (Sector?)
  - `selectedImage` (File?)
  - `isSubmitting` (bool)
- Methods: `setSector()`, `setImage()`, `removeImage()`, `submit()`
- Validation logic in provider (no business logic in widgets)

### Step 9 — Implement CreatorHomeScreen

- [ ] Replace placeholder in `features/creator/presentation/screens/creator_home_screen.dart`
- **Agent delegation: design-ui**
- Screen structure:
  1. `BmTopBar` — salutation personnalisée ("Bonjour, {businessName}") + notification/settings icons
  2. Stats card (`BmCard`, 3 columns): sessions (blue, 0), taux remplissage (green, 0%), revenus (textPrimary, 0 FCFA)
  3. `BmPrimaryButton` full width — "Créer une session"
  4. `BmSectionHeader` — "Réservations du jour"
  5. Empty state placeholder (no reservations)
  6. `BmSectionHeader` — "Mes sessions"
  7. Empty state placeholder (no sessions)
  8. `BmBottomTabBar` — 4 onglets + FAB central
- All data shows zeros/empty for new creator
- File may need splitting → extract stats card and sections into separate widget files

### Step 10 — Modify routing logic

- [ ] Modify `config/routes/app_router.dart`
- Update `_profileBasedTarget()` to check `onboardingCompleted`:
  ```
  if (!emailVerified) return RouteNames.emailVerification;
  if (!roleSelected) return RouteNames.roleSelection;
  return switch (role) {
    UserRole.creator || UserRole.dual => onboardingCompleted
        ? RouteNames.creatorHome
        : RouteNames.creatorProfile,
    UserRole.booker => RouteNames.bookerHome,
  };
  ```
- Pass `onboardingCompleted` from User model to `_profileBasedTarget()`
- Ensure `creatorProfile` route exists in route definitions (may need to add if not present)
- [ ] Add route name `creatorProfile` to `route_names.dart` if missing

### Step 11 — Add creatorProfile route definition

- [ ] Add GoRoute for `/creator/profile` in `app_router.dart` if not already present
- Should point to `CreatorProfileScreen`
- Should be a protected route (requires auth)

### Step 12 — Wire up onboardingCompleted update

- [ ] Ensure `UserFirestoreService` has `updateUser(userId, Map<String, dynamic> data)` method
- [ ] After successful profile creation, update user doc with `onboardingCompleted: true`
- [ ] This ensures the routing logic redirects to home on next login

---

## Files to create / modify

### New files
| File | Description |
|---|---|
| `shared/widgets/media/bm_logo_upload_picker.dart` | Circular logo upload zone with camera overlay |
| `shared/widgets/cards/bm_reservation_item.dart` | Compact reservation item for "today's reservations" |
| `features/creator/providers/image_picker_provider.dart` | Image picker wrapper with validation |
| `features/creator/providers/profile_form_provider.dart` | Form state management (sector, image, submission) |
| `features/creator/presentation/widgets/creator_profile_form_body.dart` | Extracted form body (if screen > 100 lines) |
| `features/creator/presentation/widgets/creator_stats_card.dart` | Stats card widget for home screen (if needed for splitting) |
| `features/creator/presentation/widgets/creator_home_sections.dart` | Reservation/session sections (if needed for splitting) |

### Files to modify
| File | Modification |
|---|---|
| `features/creator/presentation/screens/creator_profile_screen.dart` | Replace TODO placeholder with full form implementation |
| `features/creator/presentation/screens/creator_home_screen.dart` | Replace TODO placeholder with home screen implementation |
| `features/creator/providers/creator_profile_provider.dart` | Add `createProfileWithLogo()` method with upload + onboarding update |
| `config/routes/app_router.dart` | Update `_profileBasedTarget()` to check onboardingCompleted + add creatorProfile route |
| `config/routes/route_names.dart` | Add `creatorProfile` route name (if missing) |
| `shared/widgets/cards/cards.dart` | Add BmReservationItem export |
| `shared/shared_widgets.dart` | Add new widget exports |
| `l10n/app_fr.arb` | Add ~25 new translation keys (French) |
| `l10n/app_en.arb` | Add ~25 new translation keys (English) |

### Read-only files (reference)
- `data/Datamodel/models/creator_profile.dart` — CreatorProfile fields
- `data/Datamodel/models/user.dart` — User model with onboardingCompleted
- `data/Datamodel/enums/sector.dart` — 9 sector enum values
- `services/storage/storage_service.dart` — uploadBusinessLogo() API
- `services/firestore/user_firestore_service.dart` — Firestore CRUD for profiles
- `config/theme/app_colors.dart` — Color tokens
- `config/theme/app_text_styles.dart` — Typography tokens
- `config/theme/app_dimensions.dart` — Spacing/sizing tokens
- `features/auth/providers/auth_controller.dart` — Auth flow reference
- `features/auth/providers/onboarding_provider.dart` — SharedPreferences onboarding flag
- `core/extensions/context_ext.dart` — context.l10n, showBmSnackBar

---

## Agent delegation

| Agent | Tasks |
|---|---|
| **design-ui** | Create `BmLogoUploadPicker` (Step 2), Create `BmReservationItem` (Step 3), Implement `CreatorProfileScreen` UI (Step 7), Implement `CreatorHomeScreen` UI (Step 9) |
| **flutter-expert** | Image picker provider (Step 5), Profile form provider (Step 8), Update CreatorProfileController (Step 6), Routing logic (Steps 10-11), Onboarding wiring (Step 12) |

---

## Verification

1. `flutter analyze` — zero errors
2. `flutter gen-l10n` — generates without errors
3. **Profile form** — displays all fields correctly, validation works (required fields, CA6 address/visio, 300 char limit)
4. **Sector selector** — 9 sectors in 3-column grid, single selection, visual feedback
5. **Logo upload** — gallery/camera choice, preview, remove, optional (profile creates without logo)
6. **Form submission** — creates CreatorProfile in Firestore, uploads logo to Storage if present, sets onboardingCompleted = true
7. **Routing** — new creator redirected to profile form, existing creator with profile to home, existing creator without profile to form
8. **Creator home** — displays TopBar with business name, stats (zeros), CTA, empty sections, BottomTabBar
9. **Dark/light mode** — both themes render correctly on all screens
10. **i18n** — all strings from ARB, FR + EN working

---

## Recommended execution order

```
Step 1  — i18n keys (no dependencies, unblocks all UI steps)
    ↓
Step 2  — BmLogoUploadPicker (design-ui, parallel with Step 3)
Step 3  — BmReservationItem (design-ui, parallel with Step 2)
Step 4  — Barrel exports (after Steps 2-3)
    ↓
Step 5  — Image picker provider (parallel with Step 6)
Step 6  — Update CreatorProfileController (parallel with Step 5)
Step 8  — Profile form state provider (after Step 5)
    ↓
Step 7  — CreatorProfileScreen (after Steps 1, 2, 4, 6, 8)
Step 9  — CreatorHomeScreen (after Steps 1, 3, 4)
    ↓
Step 10 — Routing logic update (after Steps 7, 9)
Step 11 — Route definition (with Step 10)
Step 12 — Onboarding wiring (with Step 6)
```

**Parallel tracks:**
- Track A (design-ui): Steps 2 → 3 → 4 → 7 → 9
- Track B (flutter-expert): Steps 5 → 6 → 8 → 10 → 11 → 12
- Track C (i18n): Step 1 (first, unblocks both tracks)
