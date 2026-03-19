# Implementation Plan — Session Creation Multi-Sector

**Spec source:** `_specs/session-creation-multi-sector.md`
**User stories:** US-050 to US-055 (`userStories/05_creation_session_generale.md`) + US-060 to US-068 (`userStories/06_creation_session_par_secteur.md`)
**Branch:** `claude/feature/session-creation-multi-sector`

---

## Context

Feature centrale de BookMe (Phase 2 — Fonctionnalites Createur, priorite P0). L'objectif est d'implementer le flux complet de creation de session en 5 etapes avec adaptation dynamique selon le secteur d'activite du createur. C'est le coeur de l'application — le flow doit etre intuitif, extensible, et supporter les 9 secteurs metier.

---

## Current code state

| Element | Status | File |
|---|---|---|
| `SessionCreateScreen` | Placeholder (TODO, `_currentStep` mais aucune UI) | `features/creator/presentation/screens/session_create/session_create_screen.dart` |
| `StepInfoScreen` | Placeholder (`SizedBox.shrink()`) | `features/creator/presentation/screens/session_create/step_info_screen.dart` |
| `StepServicesScreen` | Placeholder (`SizedBox.shrink()`) | `features/creator/presentation/screens/session_create/step_services_screen.dart` |
| `StepScheduleScreen` | Placeholder (`SizedBox.shrink()`) | `features/creator/presentation/screens/session_create/step_schedule_screen.dart` |
| `StepConfigScreen` | Placeholder (`SizedBox.shrink()`) | `features/creator/presentation/screens/session_create/step_config_screen.dart` |
| `StepSummaryScreen` | **A creer** | `features/creator/presentation/screens/session_create/step_summary_screen.dart` |
| Session model | OK (complet avec tous les champs) | `data/Datamodel/models/session.dart` |
| Service model | OK mais **a refactorer** (deplacer duration/price vers sectorData) | `data/Datamodel/models/service.dart` |
| WeeklySchedule model | OK | `data/Datamodel/models/weekly_schedule.dart` |
| TimeSlot model | OK | `data/Datamodel/models/time_slot.dart` |
| Sector enum | OK (9 secteurs) | `data/Datamodel/enums/sector.dart` |
| CreatorProfile.sector | OK | `data/Datamodel/models/creator_profile.dart` |
| SessionController | OK mais incomplet (pas de WeeklySchedule, pas de sectorData) | `features/creator/providers/creator_sessions_provider.dart` |
| Route `/creator/session/create` | OK | `config/routes/app_router.dart` |
| `session_form_widgets.dart` | Stub vide (library declaration seulement) | `features/creator/presentation/widgets/session_form_widgets.dart` |
| SectorConfig pattern | **A creer** | N/A |
| Draft state provider | **A creer** | N/A |
| `BmStepIndicator` | OK | `shared/widgets/layout/bm_step_indicator.dart` |
| `BmCard` | OK | `shared/widgets/cards/bm_card.dart` |
| `BmTextField` | OK | `shared/widgets/inputs/bm_text_field.dart` |
| `BmTabRow` | OK | `shared/widgets/layout/bm_tab_row.dart` |
| `BmSlotChip` | OK | `shared/widgets/selection/bm_slot_chip.dart` |
| `BmCheckboxItem` | OK | `shared/widgets/cards/bm_checkbox_item.dart` |
| `BmBadge` | OK | `shared/widgets/feedback/bm_badge.dart` |
| `BmOutlineButton` | OK | `shared/widgets/buttons/bm_outline_button.dart` |
| `BmGhostButton` | OK | `shared/widgets/buttons/bm_ghost_button.dart` |
| `BmPrimaryButton` | OK | `shared/widgets/buttons/bm_primary_button.dart` |
| `BmCalendar` | OK | `shared/widgets/calendar/bm_calendar.dart` |
| `BmSectionHeader` | OK | `shared/widgets/layout/bm_section_header.dart` |
| `BmSuccessCircle` | OK | `shared/widgets/feedback/bm_success_circle.dart` |
| `BmCoverImage` | OK | `shared/widgets/media/bm_cover_image.dart` |
| `BmFilterChip` | OK | `shared/widgets/selection/bm_filter_chip.dart` |
| `BmCategoryItem` | OK | `shared/widgets/selection/bm_category_item.dart` |
| `BmServiceCard` | **A creer** | `shared/widgets/cards/bm_service_card.dart` |
| `BmWeekDayPicker` | **A creer** | `shared/widgets/selection/bm_week_day_picker.dart` |
| `BmDateRangePicker` | **A creer** | `shared/widgets/calendar/bm_date_range_picker.dart` |
| `BmTimeRangeInput` | **A creer** | `shared/widgets/inputs/bm_time_range_input.dart` |
| AppConstants | OK (maxSessionNameLength, maxSessionDescriptionLength, maxCapacityPerSlot, maxImageSizeMB, deepLinkBaseUrl) | `config/constants/app_constants.dart` |
| FirestorePaths | OK (sessions, services, weeklySchedules, timeSlots, unavailabilities) | `config/constants/firestore_paths.dart` |
| i18n (177 keys) | OK mais **~200+ nouvelles cles a ajouter** pour les secteurs | `l10n/app_fr.arb` + `l10n/app_en.arb` |

---

## Implementation steps

### Step 1 — Architecture sectorielle : SectorConfig pattern

- [ ] Creer l'interface `SectorConfig` dans `data/Datamodel/sector_config/`
  - Proprietes : `serviceFields`, `serviceLabels`, `scheduleType`, `defaultCapacity`, `isCapacityForced`, `forcedCapacity`, `pricingMode`, `specificFields`
  - Enum `ScheduleType` : `weekly`, `continuous`, `largePlages`, `specificDates`
  - Classe `ServiceFieldConfig` : `key`, `label`, `placeholder`, `type` (text, number, duration, select, toggle), `isRequired`, `options`
  - Classe `ServiceLabels` : `nameLabel`, `namePlaceholder`, `descriptionLabel`, `descriptionPlaceholder`
- [ ] Creer les 9 implementations concretes :
  - `hotellerie_sector_config.dart`
  - `restauration_sector_config.dart`
  - `medical_sector_config.dart`
  - `beaute_sector_config.dart`
  - `sport_sector_config.dart`
  - `formation_sector_config.dart`
  - `conseil_sector_config.dart`
  - `services_domicile_sector_config.dart`
  - `tourisme_sector_config.dart`
- [ ] Creer le factory/registry `SectorConfigRegistry` qui mappe `Sector` enum → `SectorConfig`
- **Note** : Chaque fichier config ~60-80 lignes. Les champs sectoriels de chaque secteur sont detailles dans le spec (section "Champs sectoriels par secteur")

### Step 2 — Refactoring du modele Service

- [ ] Modifier `Service` model pour ajouter `Map<String, dynamic>? sectorData`
- [ ] Garder `durationMinutes` et `priceInFCFA` comme champs optionnels (nullable) pour backward compatibility durant la migration
- [ ] Regenerer les fichiers Freezed : `dart run build_runner build --delete-conflicting-outputs`
- [ ] Adapter le `SessionController.createSession()` pour persister `sectorData`
- [ ] Adapter `SessionService` si necessaire pour serialiser/deserialiser `sectorData` en Firestore

### Step 3 — Provider de brouillon de session (draft state)

- [ ] Creer `SessionDraftState` model (non-Freezed, classe mutable) dans `features/creator/providers/`
  - Champs : `sessionName`, `sessionDescription`, `coverImagePath`, `sector`, `services` (List), `weeklySchedules` (List), `configData` (Map), `currentStep`, `sectorData` par service
- [ ] Creer `SessionDraftController` (StateNotifier) dans `features/creator/providers/session_draft_provider.dart`
  - Methodes : `updateStep1()`, `addService()`, `removeService()`, `reorderServices()`, `updateSchedule()`, `updateConfig()`, `reset()`, `saveDraft()`, `loadDraft()`
  - Persistence locale via `SharedPreferences` (JSON serialise)
- [ ] Creer le provider `sectorConfigProvider` qui derive du secteur selectionne dans le draft
- [ ] Creer `sessionDraftProvider` comme `StateNotifierProvider`

### Step 4 — Extension du SessionController

- [ ] Ajouter methode `createSessionComplete()` qui :
  - Cree la `Session` dans Firestore
  - Cree les `Service` dans la sous-collection `services`
  - Cree les `WeeklySchedule` dans la sous-collection `weeklySchedules`
  - Genere et cree les `TimeSlot` dans la sous-collection `timeSlots`
  - Genere le lien unique (`deepLinkBaseUrl + sessionId`)
  - Met a jour le status a `published`
- [ ] Ajouter methode `saveDraftToFirestore()` pour sauvegarder en status `draft`

### Step 5 — i18n : Ajout des cles de traduction

- [ ] Ajouter les cles pour les 5 etapes du flow (titres, labels, boutons, messages d'erreur)
- [ ] Ajouter les cles sectorielles (labels, placeholders pour les 9 secteurs × ~8-12 champs chacun)
- [ ] Ajouter les cles pour les messages de validation, confirmation, publication
- [ ] Ajouter les cles pour les enums affichables (ScheduleType, ReservationType, ConfirmationMode, etc.)
- [ ] Executer `flutter gen-l10n`
- **Estimation** : ~200+ nouvelles cles par fichier ARB

### Step 6 — Nouveaux composants Bm* partages

- [ ] **`BmServiceCard`** — `shared/widgets/cards/bm_service_card.dart`
  - Props : `name`, `description`, `badgeText`, `metadataWidgets` (List<Widget> pour champs sectoriels), `onEdit`, `onDelete`, `isDraggable`
  - Style : `colors.nightLight` dark / `colors.surface` light + `glassBorder`, drag handle en `colors.textTertiary`
  - **Agent : design-ui**

- [ ] **`BmWeekDayPicker`** — `shared/widgets/selection/bm_week_day_picker.dart`
  - Props : `selectedDays` (Set<DayOfWeek>), `onChanged`
  - Style : Row de 7 cercles 34×34px, inactif = `colors.surface` + `glassBorder`, actif = `AppColors.blue` bg + texte blanc
  - **Agent : design-ui**

- [ ] **`BmDateRangePicker`** — `shared/widgets/calendar/bm_date_range_picker.dart`
  - Props : `startDate`, `endDate`, `unavailableDates`, `onRangeChanged`
  - Style : Extension du langage visuel de `BmCalendar`, remplissage `colors.blueDim` entre dates
  - **Agent : design-ui**

- [ ] **`BmTimeRangeInput`** — `shared/widgets/inputs/bm_time_range_input.dart`
  - Props : `startTime`, `endTime`, `onStartChanged`, `onEndChanged`, `slotCount`
  - Style : Row inline "debut → fin" avec fleche, `BmBadge` pour le compteur de creneaux
  - **Agent : design-ui**

### Step 7 — SessionCreateScreen (parent multi-etapes)

- [ ] Implementer `SessionCreateScreen` avec :
  - `BmTopBar` avec titre "Creer une session" et bouton retour
  - `BmStepIndicator` avec 5 etapes (labels : Infos / Services / Creneaux / Config / Resume)
  - `PageView` ou `IndexedStack` pour les 5 etapes
  - Navigation bas : `BmGhostButton` "Retour" (flex 1) + `BmPrimaryButton` "Suivant" (flex 2) avec gap 10px
  - Validation avant passage a l'etape suivante
  - Consommation du `sessionDraftProvider`
- **Agent : design-ui**

### Step 8 — Etape 1 : StepInfoScreen

- [ ] Implementer `StepInfoScreen` avec :
  - `BmTextField` pour le nom (max 100 chars, compteur visible, obligatoire)
  - `BmTextField` multiline pour la description (max 1000 chars, compteur visible, obligatoire)
  - Zone d'upload image via `BmCoverImage` + `image_picker` (tap pour ouvrir, preview, contraintes JPG/PNG/WEBP max 5 Mo)
  - Selecteur de secteur pre-rempli depuis `CreatorProfile.sector`, modifiable via `BmCategoryItem` ou dropdown
  - Changement de secteur → confirmation dialog si donnees existent aux etapes 2/3, puis reinitialisation
  - Validation inline des champs obligatoires
- [ ] Decomposer en sous-widgets si > 100 lignes :
  - `step_info_form.dart` — le formulaire principal
  - `sector_selector.dart` — le selecteur de secteur
  - `cover_image_picker.dart` — la zone d'upload
- **Agent : design-ui**

### Step 9 — Etape 2 : StepServicesScreen

- [ ] Implementer `StepServicesScreen` avec :
  - `BmOutlineButton` "Ajouter un service" → ouvre un bottom sheet avec formulaire
  - Formulaire de service :
    - Champs generiques : nom + description (labels/placeholders via `SectorConfig.serviceLabels`)
    - Champs sectoriels dynamiques via `SectorConfig.serviceFields` → generer les widgets correspondants
  - Liste des services avec `BmServiceCard` (nom, badge, metadata sectorielle, edit/delete)
  - `ReorderableListView` pour le drag-to-reorder (Flutter built-in)
  - Recapitulatif en bas (nb services, resume sectoriel)
  - Validation : au moins 1 service requis
- [ ] Decomposer en sous-widgets :
  - `service_list.dart` — la liste reorderable
  - `service_form_bottom_sheet.dart` — le bottom sheet de creation/edition
  - `sector_fields_builder.dart` — constructeur dynamique de champs sectoriels
- [ ] Logique specifique Beaute : flag "combinable", calcul duree/prix cumules
- **Agent : design-ui** pour les widgets, **flutter-expert** pour la logique sectorielle

### Step 10 — Etape 3 : StepScheduleScreen

- [ ] Implementer `StepScheduleScreen` avec adaptation selon `SectorConfig.scheduleType` :
  - **`weekly`** (defaut — Restauration, Medical, Beaute, Sport, Conseil, Formation) :
    - `BmWeekDayPicker` pour selectionner les jours actifs
    - `BmTimeRangeInput` par jour actif (heure debut → fin)
    - Duree de creneau auto selon service le plus long (ou personnalisable)
    - Apercu des creneaux generes avec `BmSlotChip` dans un `Wrap`
  - **`continuous`** (Hotellerie) :
    - `BmDateRangePicker` pour la plage de disponibilite
    - Marquage de periodes d'indisponibilite
    - Pas de creneaux horaires
  - **`largePlages`** (Services Domicile) :
    - `BmCheckboxItem` ou `BmTabRow` pour plages predefinies (Matin 8h-12h, Apres-midi 13h-18h, Journee 8h-18h)
    - Pas de creneaux fins
  - **`specificDates`** (Tourisme) :
    - `BmCalendar` en mode multi-selection pour choisir des dates specifiques
    - Heure debut/fin configurable par date
- [ ] Options transversales :
  - Recurrence (Sport, Formation) : toggle + horizon (4/8/12 semaines)
  - Pause entre RDV (Beaute) : champ optionnel en minutes
- [ ] Apercu intelligent en bas de l'ecran
- [ ] Decomposer en sous-widgets :
  - `weekly_schedule_form.dart`
  - `continuous_schedule_form.dart`
  - `large_plages_form.dart`
  - `specific_dates_form.dart`
  - `schedule_preview.dart`
- **Agent : design-ui** pour les widgets, **flutter-expert** pour la generation des creneaux

### Step 11 — Etape 4 : StepConfigScreen

- [ ] Implementer `StepConfigScreen` avec :
  - Capacite par creneau : `BmTextField` numerique (min 1, max 500), pre-rempli via `SectorConfig.defaultCapacity`, desactive si `isCapacityForced`
  - Type de reservation : `BmTabRow` (Presentiel / En ligne / Hybride)
  - Si en ligne/hybride : champ lien visio (`BmTextField`) + option generation auto
  - Politique d'annulation : `BmFilterChip` pour 24h/48h/72h/personnalise
  - Mode de confirmation : `BmCheckboxItem` toggle (instantane / validation manuelle)
  - Visibilite : `BmCheckboxItem` toggle (publique / privee) avec explication
- [ ] Decomposer si necessaire :
  - `capacity_section.dart`
  - `reservation_type_section.dart`
  - `cancellation_policy_section.dart`
  - `visibility_section.dart`
- **Agent : design-ui**

### Step 12 — Etape 5 : StepSummaryScreen (nouveau fichier)

- [ ] Creer `step_summary_screen.dart`
- [ ] Implementer le recapitulatif complet en lecture seule :
  - Section "Informations generales" : nom, description, image, secteur → bouton "Modifier" → etape 1
  - Section "Services" : liste des services avec metadata sectorielle → bouton "Modifier" → etape 2
  - Section "Creneaux" : resume des disponibilites → bouton "Modifier" → etape 3
  - Section "Configuration" : capacite, type, annulation, confirmation, visibilite → bouton "Modifier" → etape 4
- [ ] Labels sectoriels dans le recapitulatif (ex: "Tarif par nuitee" pour Hotellerie)
- [ ] Bouton "Publier" en bas, actif uniquement si toutes les etapes sont valides
- [ ] Decomposer en sous-widgets :
  - `summary_info_section.dart`
  - `summary_services_section.dart`
  - `summary_schedule_section.dart`
  - `summary_config_section.dart`
- **Agent : design-ui**

### Step 13 — Publication et ecran de confirmation

- [ ] Logique de publication dans `SessionDraftController` :
  - Appel `SessionController.createSessionComplete()`
  - Generation du lien unique `bookme.app/s/{session_id}`
  - Transition vers l'ecran de confirmation
- [ ] Creer `session_published_screen.dart` (ou bottom sheet de confirmation) :
  - `BmSuccessCircle` avec animation
  - Affichage du lien unique
  - QR code placeholder (via `qr_flutter`)
  - Boutons de partage : copier le lien, WhatsApp (`share_plus`), SMS
  - Bouton "Voir mes sessions" → retour accueil createur
- [ ] Ajouter la route dans `app_router.dart` si ecran separe
- **Agent : design-ui**

### Step 14 — Bouton "Creer une session" sur l'accueil createur

- [ ] Verifier et completer le bouton "Creer une session" dans `creator_home_screen.dart`
- [ ] S'assurer que le clic navigue vers `/creator/session/create`
- **Agent : design-ui**

### Step 15 — Validation finale et polish

- [ ] `flutter analyze` — zero erreurs
- [ ] `flutter gen-l10n` — regeneration des traductions
- [ ] `dart run build_runner build --delete-conflicting-outputs` — regeneration Freezed
- [ ] Verifier dark mode / light mode sur tous les ecrans
- [ ] Verifier la navigation complete (etapes 1→2→3→4→5→publication→confirmation)
- [ ] Verifier la conservation des donnees entre etapes (retour/suivant)
- [ ] Verifier le changement de secteur (reinitialisation etapes 2/3 avec confirmation)

---

## Files to create / modify

### New files

| File | Description |
|---|---|
| `data/Datamodel/sector_config/sector_config.dart` | Interface SectorConfig + enums (ScheduleType) + classes (ServiceFieldConfig, ServiceLabels) |
| `data/Datamodel/sector_config/sector_config_registry.dart` | Factory/registry Sector → SectorConfig |
| `data/Datamodel/sector_config/configs/hotellerie_sector_config.dart` | Config Hotellerie |
| `data/Datamodel/sector_config/configs/restauration_sector_config.dart` | Config Restauration |
| `data/Datamodel/sector_config/configs/medical_sector_config.dart` | Config Medical |
| `data/Datamodel/sector_config/configs/beaute_sector_config.dart` | Config Beaute |
| `data/Datamodel/sector_config/configs/sport_sector_config.dart` | Config Sport |
| `data/Datamodel/sector_config/configs/formation_sector_config.dart` | Config Formation |
| `data/Datamodel/sector_config/configs/conseil_sector_config.dart` | Config Conseil |
| `data/Datamodel/sector_config/configs/services_domicile_sector_config.dart` | Config Services Domicile |
| `data/Datamodel/sector_config/configs/tourisme_sector_config.dart` | Config Tourisme |
| `features/creator/providers/session_draft_provider.dart` | SessionDraftState + SessionDraftController (StateNotifier) |
| `features/creator/presentation/screens/session_create/step_summary_screen.dart` | Etape 5 — Recapitulatif |
| `features/creator/presentation/screens/session_create/widgets/step_info_form.dart` | Sous-widget etape 1 |
| `features/creator/presentation/screens/session_create/widgets/sector_selector.dart` | Selecteur de secteur |
| `features/creator/presentation/screens/session_create/widgets/cover_image_picker.dart` | Zone d'upload image |
| `features/creator/presentation/screens/session_create/widgets/service_list.dart` | Liste reorderable des services |
| `features/creator/presentation/screens/session_create/widgets/service_form_bottom_sheet.dart` | Bottom sheet creation/edition service |
| `features/creator/presentation/screens/session_create/widgets/sector_fields_builder.dart` | Constructeur dynamique de champs sectoriels |
| `features/creator/presentation/screens/session_create/widgets/weekly_schedule_form.dart` | Formulaire planning hebdomadaire |
| `features/creator/presentation/screens/session_create/widgets/continuous_schedule_form.dart` | Formulaire planning continu (Hotellerie) |
| `features/creator/presentation/screens/session_create/widgets/large_plages_form.dart` | Formulaire plages larges (Services Domicile) |
| `features/creator/presentation/screens/session_create/widgets/specific_dates_form.dart` | Formulaire dates specifiques (Tourisme) |
| `features/creator/presentation/screens/session_create/widgets/schedule_preview.dart` | Apercu des creneaux generes |
| `features/creator/presentation/screens/session_create/widgets/capacity_section.dart` | Section capacite (etape 4) |
| `features/creator/presentation/screens/session_create/widgets/reservation_type_section.dart` | Section type reservation (etape 4) |
| `features/creator/presentation/screens/session_create/widgets/cancellation_policy_section.dart` | Section politique annulation (etape 4) |
| `features/creator/presentation/screens/session_create/widgets/visibility_section.dart` | Section visibilite (etape 4) |
| `features/creator/presentation/screens/session_create/widgets/summary_info_section.dart` | Section recap infos generales |
| `features/creator/presentation/screens/session_create/widgets/summary_services_section.dart` | Section recap services |
| `features/creator/presentation/screens/session_create/widgets/summary_schedule_section.dart` | Section recap creneaux |
| `features/creator/presentation/screens/session_create/widgets/summary_config_section.dart` | Section recap configuration |
| `features/creator/presentation/screens/session_published_screen.dart` | Ecran confirmation publication |
| `shared/widgets/cards/bm_service_card.dart` | Carte de service avec metadata sectorielle |
| `shared/widgets/selection/bm_week_day_picker.dart` | Selecteur jours de semaine |
| `shared/widgets/calendar/bm_date_range_picker.dart` | Selecteur plage de dates |
| `shared/widgets/inputs/bm_time_range_input.dart` | Input plage horaire avec compteur creneaux |

### Files to modify

| File | Modification |
|---|---|
| `data/Datamodel/models/service.dart` | Ajouter `Map<String, dynamic>? sectorData`, rendre `durationMinutes` et `priceInFCFA` optionnels |
| `features/creator/providers/creator_sessions_provider.dart` | Ajouter `createSessionComplete()`, `saveDraftToFirestore()`, gestion WeeklySchedule/TimeSlot |
| `features/creator/presentation/screens/session_create/session_create_screen.dart` | Remplacer le placeholder par le flow multi-etapes complet |
| `features/creator/presentation/screens/session_create/step_info_screen.dart` | Remplacer `SizedBox.shrink()` par le formulaire etape 1 |
| `features/creator/presentation/screens/session_create/step_services_screen.dart` | Remplacer `SizedBox.shrink()` par le formulaire etape 2 |
| `features/creator/presentation/screens/session_create/step_schedule_screen.dart` | Remplacer `SizedBox.shrink()` par le formulaire etape 3 |
| `features/creator/presentation/screens/session_create/step_config_screen.dart` | Remplacer `SizedBox.shrink()` par le formulaire etape 4 |
| `features/creator/presentation/screens/creator_home_screen.dart` | Verifier/completer bouton "Creer une session" |
| `config/routes/app_router.dart` | Ajouter route pour `SessionPublishedScreen` si necessaire |
| `l10n/app_fr.arb` | Ajouter ~200+ cles de traduction (secteurs, etapes, labels, validation, confirmation) |
| `l10n/app_en.arb` | Ajouter les memes ~200+ cles en anglais |

### Read-only files (reference)

- `config/theme/app_colors.dart` — Tokens couleurs
- `config/theme/app_text_styles.dart` — Tokens typographie
- `config/theme/app_dimensions.dart` — Tokens dimensions/spacing
- `config/constants/app_constants.dart` — Limites metier (maxSessionNameLength, etc.)
- `config/constants/firestore_paths.dart` — Chemins Firestore
- `config/routes/route_names.dart` — Noms de routes
- `data/Datamodel/models/session.dart` — Structure Session
- `data/Datamodel/models/weekly_schedule.dart` — Structure WeeklySchedule
- `data/Datamodel/models/time_slot.dart` — Structure TimeSlot
- `data/Datamodel/models/creator_profile.dart` — CreatorProfile.sector
- `data/Datamodel/enums/sector.dart` — Enum des 9 secteurs
- `data/Datamodel/enums/day_of_week.dart` — Enum jours
- `data/Datamodel/enums/session_status.dart` — Enum statuts session
- `shared/widgets/layout/bm_step_indicator.dart` — Composant existant
- `shared/widgets/cards/bm_card.dart` — Composant existant
- `shared/widgets/inputs/bm_text_field.dart` — Composant existant
- `shared/widgets/layout/bm_tab_row.dart` — Composant existant
- `shared/widgets/selection/bm_slot_chip.dart` — Composant existant
- `shared/widgets/calendar/bm_calendar.dart` — Composant existant
- `shared/widgets/feedback/bm_success_circle.dart` — Composant existant
- `shared/widgets/media/bm_cover_image.dart` — Composant existant
- `userStories/05_creation_session_generale.md` — US generales
- `userStories/06_creation_session_par_secteur.md` — US sectorielles
- `wireframes/wireframe_03_corporate_v2.html` — Wireframe creation session

---

## Agent delegation

| Agent | Tasks |
|---|---|
| **flutter-expert** | Step 1 (SectorConfig pattern + registry), Step 2 (refactoring Service model + build_runner), Step 3 (SessionDraftController + providers), Step 4 (extension SessionController), Step 5 (i18n — cles ARB) |
| **design-ui** | Step 6 (4 nouveaux composants Bm*), Step 7 (SessionCreateScreen parent), Step 8 (StepInfoScreen), Step 9 (StepServicesScreen — widgets), Step 10 (StepScheduleScreen — widgets), Step 11 (StepConfigScreen), Step 12 (StepSummaryScreen), Step 13 (ecran confirmation publication), Step 14 (bouton accueil) |

---

## Verification

1. `flutter analyze` — zero erreurs
2. `dart run build_runner build --delete-conflicting-outputs` — regeneration Freezed sans erreur
3. `flutter gen-l10n` — regeneration i18n sans erreur
4. Navigation complete : accueil → creation → etapes 1→2→3→4→5 → publication → confirmation → retour accueil
5. Navigation retour : chaque etape conserve les donnees saisies
6. Changement de secteur a l'etape 1 : reinitialise les etapes 2/3 avec confirmation
7. Etape 2 : champs sectoriels varient selon le secteur (tester au moins 3 secteurs : Medical, Hotellerie, Beaute)
8. Etape 3 : calendrier varie selon le secteur (hebdomadaire, continu, plages larges, dates specifiques)
9. Etape 4 : capacite forcee a 1 pour Medical/Conseil
10. Etape 5 : recapitulatif complet avec boutons "Modifier" fonctionnels
11. Publication : session creee en Firestore avec status `published`, lien unique genere
12. Dark mode / Light mode : tous les ecrans et composants
13. i18n : basculer en anglais, verifier que tous les textes sont traduits

---

## Recommended execution order

```
Step 1 (SectorConfig pattern)
    ↓
Step 2 (Refactoring Service model) ──→ build_runner
    ↓
Step 3 (Draft state provider) ←── depend de Step 1 pour sectorConfigProvider
    ↓
Step 4 (Extension SessionController) ←── depend de Step 2
    ↓
Step 5 (i18n) ←── peut etre fait en parallele avec Step 6
    ↓                                      ↓
Step 6 (4 composants Bm*)  ←── independant, peut etre fait en parallele avec Step 5
    ↓
Step 7 (SessionCreateScreen parent) ←── depend de Step 3 + Step 6
    ↓
Step 8 (Etape 1) ←── depend de Step 7
    ↓
Step 9 (Etape 2) ←── depend de Step 1 (SectorConfig) + Step 6 (BmServiceCard) + Step 8
    ↓
Step 10 (Etape 3) ←── depend de Step 6 (BmWeekDayPicker, BmDateRangePicker, BmTimeRangeInput) + Step 9
    ↓
Step 11 (Etape 4) ←── depend de Step 10
    ↓
Step 12 (Etape 5 — Recapitulatif) ←── depend de Steps 8-11
    ↓
Step 13 (Publication + Confirmation) ←── depend de Step 4 + Step 12
    ↓
Step 14 (Bouton accueil) ←── independant, peut etre fait tot
    ↓
Step 15 (Validation finale)
```

**Parallelisation possible :**
- Steps 5 + 6 en parallele
- Step 14 peut etre fait a tout moment
- Steps 1 + 5 peuvent demarrer en parallele (i18n ne depend pas de SectorConfig)
