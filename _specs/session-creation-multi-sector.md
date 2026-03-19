# Session Creation Multi-Sector

## Status: Draft

## Context

Feature centrale de BookMe (Phase 2 — Fonctionnalites Createur, priorite P0). Ce spec couvre les user stories US-050 a US-055 (`userStories/05_creation_session_generale.md`) et US-060 a US-068 (`userStories/06_creation_session_par_secteur.md`).

L'objectif est d'implementer le flux complet de creation de session en 5 etapes avec adaptation dynamique selon le secteur d'activite du createur. C'est le point fort de l'application — le flow doit etre intuitif, moderne, et extensible.

**Etat actuel du code** :
- `SessionCreateScreen` existe comme placeholder (TODO) avec un `_currentStep` mais aucune UI — `book_me/lib/features/creator/presentation/screens/session_create/session_create_screen.dart`
- Les 4 ecrans d'etapes existent comme placeholders (TODO, retournent `SizedBox.shrink()`) : `step_info_screen.dart`, `step_services_screen.dart`, `step_schedule_screen.dart`, `step_config_screen.dart`. Un 5eme ecran (`step_summary_screen.dart`) sera cree pour le recapitulatif avant publication
- Le modele `Session` est complet avec tous les champs necessaires (sector, visibility, reservationType, capacityPerSlot, confirmationMode, cancellationPolicyHours, isRecurrent, recurrencePattern)
- Le modele `Service` est generique (name, description, durationMinutes, priceInFCFA, displayOrder, isActive) — la duree et le prix seront migres vers les donnees sectorielles car leur semantique varie trop entre secteurs (nuitee vs minutes, par personne vs forfait, "devis sur place" vs prix fixe)
- Les modeles `WeeklySchedule` et `TimeSlot` existent et sont fonctionnels
- Le `SessionController` gere create/update/delete mais ne gere pas les WeeklySchedule ni les donnees sectorielles
- L'enum `Sector` definit les 9 secteurs
- Le widget `BmStepIndicator` existe et correspond au wireframe (cercles 28px, lignes de connexion, vert/bleu/gris)
- La route `/creator/session/create` est definie dans `app_router.dart`
- Le widget `session_form_widgets.dart` existe dans les widgets createur

**Prerequis** : Le createur est connecte, a un profil business avec un secteur d'activite defini (`CreatorProfile.sector`). L'ecran d'accueil createur (`creator_home_screen.dart`) existe.

## User Stories

### US-050 : Acces a la creation de session

**En tant que** createur
**Je veux** acceder a la creation d'une nouvelle session depuis l'accueil
**Afin de** proposer un service a mes clients

#### Criteres d'acceptation

- CA1 : Un bouton "Creer une session" est visible sur l'accueil createur
- CA2 : Le clic ouvre un formulaire multi-etapes (5 etapes)
- CA3 : Un indicateur de progression affiche l'etape actuelle (1/5, 2/5, etc.)
- CA4 : L'utilisateur peut naviguer entre les etapes (suivant / precedent)
- CA5 : Les donnees saisies sont conservees lors de la navigation entre etapes

### US-051 : Etape 1 — Informations generales

**En tant que** createur
**Je veux** renseigner les informations generales de ma session
**Afin de** decrire mon offre aux reservants

#### Criteres d'acceptation

- CA1 : Champ "Nom de la session" (obligatoire, max 100 caracteres)
- CA2 : Champ "Description detaillee" (obligatoire, max 1000 caracteres)
- CA3 : Upload d'une image de couverture (optionnel mais recommande)
- CA4 : Selecteur de categorie / secteur d'activite (pre-rempli depuis le profil, modifiable)
- CA5 : Validation des champs obligatoires avant passage a l'etape 2

### US-052 : Etape 2 — Services proposes

**En tant que** createur
**Je veux** definir les services proposes dans ma session
**Afin que** les reservants puissent choisir ce qu'ils souhaitent reserver

#### Criteres d'acceptation

- CA1 : Un bouton "Ajouter un service" permet de creer un nouveau service
- CA2 : Pour chaque service : nom (obligatoire), description (optionnel), plus les champs specifiques au secteur (duree, tarification, capacite, etc. — definis par le `SectorConfig`)
- CA3 : Au moins un service doit etre ajoute pour valider l'etape
- CA4 : Les services peuvent etre reordonnes par glisser-deposer
- CA5 : Un service peut etre modifie ou supprime
- CA6 : Le prix peut etre defini comme "Gratuit" (0 FCFA)

### US-053 : Etape 3 — Creneaux et horaires

**En tant que** createur
**Je veux** configurer mes disponibilites
**Afin que** les reservants puissent reserver sur mes creneaux disponibles

#### Criteres d'acceptation

- CA1 : Un calendrier hebdomadaire permet de selectionner les jours ouvrables
- CA2 : Pour chaque jour actif, des horaires de debut et de fin sont configurables
- CA3 : La duree des creneaux est calculee automatiquement selon le service (ou personnalisable)
- CA4 : Les jours de repos / indisponibilites peuvent etre marques
- CA5 : Un apercu des creneaux generes est affiche
- CA6 : Les creneaux sont generes automatiquement selon l'horaire et la duree

### US-054 : Etape 4 — Configuration avancee

**En tant que** createur
**Je veux** configurer les parametres avances de ma session
**Afin de** personnaliser l'experience de reservation

#### Criteres d'acceptation

- CA1 : Champ capacite par creneau (1 = individuel, N = collectif, min 1, max 500)
- CA2 : Selecteur type de reservation : presentiel / en ligne / hybride
- CA3 : Si "en ligne" ou "hybride" : un lien visio est genere automatiquement ou saisi manuellement
- CA4 : Politique d'annulation configurable (delai : 24h, 48h, 72h, ou personnalise)
- CA5 : Mode de confirmation : instantane (auto) ou validation manuelle par le createur
- CA6 : Visibilite : publique (visible dans l'exploration) ou privee (lien direct uniquement)

### US-055 : Etape 5 — Recapitulatif et publication

**En tant que** createur
**Je veux** voir un resume complet de ma session avant de la publier
**Afin de** verifier toutes les informations et corriger si necessaire

#### Criteres d'acceptation

- CA1 : Un recapitulatif complet affiche toutes les informations des etapes 1 a 4 en mode lecture seule
- CA2 : Chaque section du recapitulatif est cliquable pour revenir a l'etape correspondante et modifier
- CA3 : Un bouton "Publier" est disponible en bas du recapitulatif
- CA2 : Un lien unique est genere automatiquement pour la session
- CA3 : La session apparait dans la liste "Mes sessions" sur l'accueil createur
- CA4 : Si visibilite publique, la session est indexee dans l'exploration
- CA5 : Un ecran de confirmation affiche le lien et les options de partage
- CA6 : La session peut etre modifiee apres publication

### US-060 a US-068 : Specificites par secteur d'activite

Chaque secteur ajoute des champs, des comportements et des regles specifiques aux etapes 2 (Services) et 3 (Creneaux). Voir `userStories/06_creation_session_par_secteur.md` pour le detail complet. Resume des adaptations cles :

| Secteur | Etape 2 — Services | Etape 3 — Creneaux | Etape 4 — Config |
|---------|-------------------|-------------------|-----------------|
| **Hotellerie** | Type chambre, capacite/chambre, tarif a la nuitee | Calendrier continu (range picker arrivee/depart), periodes d'indisponibilite | Capacite = nb chambres par type |
| **Restauration** | Nb couverts, menu associe, prix par personne ou table | Creneaux horaires classiques, evenements ponctuels | Capacite = couverts totaux, variable par salle |
| **Medical** | Type consultation (generaliste, specialiste, teleconsultation, suivi), durees variables (15/30/45/60min) | Creneaux horaires classiques | Capacite forcee a 1, lien visio auto si teleconsultation |
| **Beaute** | Services combinables (multi-selection), duree cumulee auto, prix cumule auto | Creneaux adaptatifs selon duree cumulee, pause entre RDV | Capacite generalement 1 |
| **Sport** | Types (seance individuelle, cours collectif, coaching, essai, stage), tarif unitaire | Creneaux horaires, sessions recurrentes | Capacite elevee (50+), "Complet" quand plein |
| **Formation** | Format (en ligne/presentiel/hybride), durees variables (1h-8h), supports pedagogiques | Recurrence (hebdo/mensuel), horizon configurable | Capacite variable (1 pour cours particulier, N pour atelier) |
| **Conseil** | Tarification horaire ou forfaitaire, durees (30min-2h) | Creneaux specifiques par type de consultation | Capacite forcee a 1, confidentialite renforcee |
| **Services Domicile** | Plages larges (matin/apres-midi/journee), option "Devis sur place" | Plages horaires larges (pas de creneaux fins) | Capacite 1, reservation gratuite possible |
| **Tourisme** | Capacite par groupe, tarif par personne ou groupe, nb participants | Dates specifiques (non recurrent), places restantes temps reel | Capacite par groupe/sortie |

## Requirements

### Functional

#### Architecture sectorielle evolutive

- **Pattern Strategy par secteur** : Creer une interface `SectorConfig` qui definit le contrat pour chaque secteur (champs de service specifiques, type de calendrier, contraintes de capacite, regles de tarification). Chaque secteur implemente cette interface via une classe concrete (ex: `HotellerieSectorConfig`, `MedicalSectorConfig`). Un factory/registry centralise fournit le `SectorConfig` correspondant au `Sector` enum du createur
- **Extensibilite** : L'ajout d'un nouveau secteur consiste a creer une nouvelle implementation de `SectorConfig` et l'enregistrer dans le registry — aucune modification des ecrans ou du flow commun
- **Champs sectoriels dynamiques** : L'etape 2 (Services) affiche uniquement le nom et la description comme champs generiques — tous les autres champs (duree, tarification, capacite, champs metier) sont fournis par `SectorConfig.serviceFields` et varient selon le secteur. L'etape 3 (Creneaux) utilise le type de calendrier retourne par `SectorConfig.scheduleType` (hebdomadaire, continu, plages larges, dates specifiques)
- **Donnees sectorielles** : Refactorer le modele `Service` pour ne garder que les champs universels (id, sessionId, name, description, displayOrder, isActive) et deplacer duree/prix dans un champ `Map<String, dynamic> sectorData` (ou un modele Freezed `ServiceSectorData` avec unions par secteur). Chaque secteur definit ses propres champs de tarification et de duree avec la bonne semantique (nuitee, par personne, forfait, "devis sur place", duree cumulee, etc.)

#### Etape 1 — Informations generales

- Champ `BmTextField` pour le nom (obligatoire, max 100 caracteres, compteur visible)
- Champ `BmTextField` multiline pour la description (obligatoire, max 1000 caracteres, compteur visible)
- Zone d'upload image de couverture (tap pour ouvrir le selecteur, preview de l'image selectionnee, contraintes : JPG/PNG/WEBP, max 5 Mo)
- Selecteur de categorie/secteur : pre-rempli depuis `CreatorProfile.sector`, modifiable via un dropdown ou `BmTabRow`. Le changement de secteur reinitialise les donnees des etapes 2 et 3 (avec confirmation si des donnees existent deja)
- Validation : nom et description requis avant passage a l'etape 2. Affichage inline des erreurs sous les champs invalides

#### Etape 2 — Services proposes (avec adaptation sectorielle)

- **Flow generique** : Bouton "Ajouter un service" ouvre un bottom sheet ou un formulaire inline. Seuls le **nom** et la **description** sont des champs generiques presents pour tous les secteurs. Tous les autres champs (duree, prix, capacite, champs metier) sont determines par `SectorConfig.serviceFields` et affiches dynamiquement selon le secteur actif. Liste des services ajoutees avec `BmServiceCard` (nom + badge, metadata sectorielle, boutons edit/delete). Drag-to-reorder via `ReorderableListView`. Recapitulatif en bas (nb services, resume sectoriel)
- **Labels et placeholders contextuels** : Meme les champs generiques (nom, description) ont des labels et placeholders adaptes au secteur via `SectorConfig.serviceLabels`. Le `SectorConfig` fournit pour chaque champ un `label` et un `placeholder` specifiques au metier du createur. Cela aide l'utilisateur a comprendre ce qu'on attend de lui dans son contexte. Exemples :
  - **Hotellerie** : nom → label "Nom du type de chambre", placeholder "Ex: Suite Deluxe vue mer" ; description → "Description de la chambre", "Lit king-size, balcon, minibar..."
  - **Restauration** : nom → "Nom du service", placeholder "Ex: Menu degustation 5 plats" ; description → "Description du menu", "Entree, plat, fromage, dessert, mignardises"
  - **Medical** : nom → "Nom de la consultation", placeholder "Ex: Consultation generaliste" ; description → "Details de la consultation", "Bilan de sante complet avec prise de sang"
  - **Beaute** : nom → "Nom de la prestation", placeholder "Ex: Coloration + Brushing" ; description → "Details de la prestation", "Coloration racines + brushing lisse"
  - **Sport** : nom → "Nom du cours", placeholder "Ex: Cours collectif HIIT" ; description → "Description du cours", "Seance de 45min, tous niveaux, materiel fourni"
  - **Formation** : nom → "Nom de la formation", placeholder "Ex: Masterclass UX Design" ; description → "Programme de la formation", "Module 1: Recherche utilisateur, Module 2: Prototypage..."
  - **Conseil** : nom → "Type de consultation", placeholder "Ex: Consultation en droit des affaires" ; description → "Domaine d'expertise", "Redaction de contrats, litiges commerciaux..."
  - **Services Domicile** : nom → "Nom de l'intervention", placeholder "Ex: Depannage plomberie" ; description → "Description de l'intervention", "Reparation fuite, remplacement robinet..."
  - **Tourisme** : nom → "Nom de l'activite", placeholder "Ex: Excursion en pirogue dans la mangrove" ; description → "Description de l'activite", "Depart 8h, retour 12h, guide francophone inclus"
- **Champs sectoriels par secteur** (tarification, duree, champs metier) :
  - **Hotellerie** : type de chambre, capacite/chambre, tarif a la nuitee (FCFA)
  - **Restauration** : nb couverts, menu associe, prix par personne ou par table
  - **Medical** : type de consultation, duree (15/30/45/60 min), tarif consultation
  - **Beaute** : duree en minutes, prix unitaire, flag "combinable" (multi-selection possible par le reservant)
  - **Sport** : type (seance, cours collectif, coaching, essai, stage), duree, tarif unitaire
  - **Formation** : format (en ligne/presentiel/hybride), duree (1h-8h), supports pedagogiques, tarif par session
  - **Conseil** : mode de tarification (horaire/forfaitaire), duree (30min-2h), tarif
  - **Services Domicile** : plage horaire (matin/apres-midi/journee), option "Devis sur place" ou prix fixe
  - **Tourisme** : capacite par groupe, tarif (par personne ou par groupe), conditions/recommandations, point de rendez-vous
- **Services combinables (Beaute)** : Si le secteur est Beaute, les services sont marques comme "combinables" et le reservant pourra en selectionner plusieurs. La duree et le prix cumules sont calcules automatiquement. Afficher un indicateur visuel sur chaque `BmServiceCard`
- **Validation** : Au moins un service requis pour passer a l'etape 3. Chaque service doit avoir un nom et les champs obligatoires de son secteur remplis

#### Etape 3 — Creneaux et horaires (avec adaptation sectorielle)

Le type de calendrier/planification depend du secteur via `SectorConfig.scheduleType` :

- **Hebdomadaire (defaut)** : `BmWeekDayPicker` pour selectionner les jours actifs (L M M J V S D). Pour chaque jour actif, `BmTimeRangeInput` (heure debut → heure fin). Duree de creneau calculee auto selon le service le plus long (ou personnalisable). Apercu des creneaux generes affiches via `BmSlotChip` dans un `Wrap`. Utilise pour : Restauration, Medical, Beaute, Sport, Conseil, Formation
- **Continu / Range picker (Hotellerie)** : `BmDateRangePicker` pour definir la plage de dates ou les chambres sont disponibles. Periodes d'indisponibilite marquables sur le calendrier. Pas de creneaux horaires — la reservation est par nuitee
- **Plages larges (Services a Domicile)** : Selection de plages predefinies (Matin 8h-12h, Apres-midi 13h-18h, Journee 8h-18h) via des `BmCheckboxItem` ou `BmTabRow`. Pas de creneaux fins — une plage = une intervention
- **Dates specifiques (Tourisme)** : `BmCalendar` en mode multi-selection pour choisir des dates specifiques (non recurrentes). Heure de debut/fin configurable par date

- **Recurrence (Sport, Formation)** : Option pour marquer la session comme recurrente avec un horizon configurable (4, 8, 12 semaines). Les creneaux sont generes automatiquement pour les semaines suivantes
- **Pause entre RDV (Beaute)** : Champ optionnel pour definir un temps de pause entre deux reservations
- **Apercu intelligent** : Quel que soit le mode, un apercu des creneaux/dates generes est affiche en bas de l'ecran pour validation visuelle par le createur

#### Etape 4 — Configuration avancee (avec adaptation sectorielle)

- **Capacite par creneau** : Champ numerique (min 1, max 500). Pre-rempli selon le secteur via `SectorConfig.defaultCapacity` (1 pour Medical/Beaute/Conseil/Services, variable pour les autres). Desactive si le secteur force la capacite (Medical = toujours 1)
- **Type de reservation** : `BmTabRow` avec 3 options (Presentiel / En ligne / Hybride). Si "en ligne" ou "hybride" : champ pour saisir un lien visio ou option de generation automatique
- **Politique d'annulation** : Selecteur de delai (24h, 48h, 72h, personnalise) via chips ou dropdown
- **Mode de confirmation** : Toggle entre instantane (auto-confirmation) et validation manuelle. `BmCheckboxItem` ou switch
- **Visibilite** : Toggle publique/privee avec explication de chaque option

#### Etape 5 — Recapitulatif et publication (US-055)

- **Recapitulatif complet** : Affichage de toutes les informations saisies sur les 4 etapes en mode lecture seule, organise en sections (Infos generales, Services, Creneaux, Configuration). Chaque section affiche un resume concis des donnees avec un bouton "Modifier" qui ramene a l'etape correspondante
- **Donnees sectorielles** : Le recapitulatif affiche les champs specifiques au secteur avec les bons labels (ex: "Tarif par nuitee" pour Hotellerie, "Tarif par consultation" pour Medical)
- Bouton "Publier" en bas du recapitulatif, actif uniquement si toutes les etapes sont valides
- Generation d'un lien unique au format `bookme.app/s/{session_id}`
- Ecran de confirmation avec le lien, QR code, et options de partage (copier, WhatsApp, etc.)
- La session passe en status `published` et apparait dans "Mes sessions"
- Sauvegarde en brouillon (`draft`) a chaque etape pour eviter la perte de donnees

#### Gestion d'etat (providers Riverpod)

- **Provider de brouillon de session** : Un `StateNotifier` qui maintient l'etat complet du formulaire multi-etapes (session draft + liste de services + schedules + config sectorielle). Persiste en local (SharedPreferences ou Hive) pour eviter la perte de donnees en cas de fermeture
- **Provider de configuration sectorielle** : Derive du secteur selectionne a l'etape 1, fournit le `SectorConfig` actif qui conditionne les etapes 2, 3 et 4
- **Extension du `SessionController`** : Ajouter la gestion des `WeeklySchedule`, `TimeSlot`, `UnavailabilityPeriod` et des donnees sectorielles lors de la creation/mise a jour

### Non-functional

- Utiliser le pattern Riverpod existant (providers manuels, pas de codegen)
- Toutes les animations fluides a 60fps (transitions entre etapes, drag-and-drop, expansion de formulaires)
- Tous les textes internationalises via ARB (FR + EN)
- Support dark mode et light mode
- Pas de logique metier dans les widgets — utiliser les providers
- Architecture extensible : l'ajout d'un nouveau secteur ne doit impacter que le registry des `SectorConfig` et les traductions ARB
- Max ~100 lignes par fichier — decomposer en sous-widgets et utilitaires
- Sauvegarde auto du brouillon a chaque changement d'etape

## Design Context

> Design derive du wireframe 03 (Screen 2 — Creation session) dans `wireframes/wireframe_03_corporate_v2.html` et du design system etabli.

### Layout et Spacing

- Ecran plein avec scroll vertical, padding horizontal 16px (`AppDimensions.screenPadding`)
- `BmStepIndicator` en haut avec 5 etapes (Infos / Services / Creneaux / Config / Resume) — composant existant, aucune modification requise
- Carte active avec bordure bleue gauche 3px (`BmCard` avec `borderLeft: AppColors.blue`) — pattern `card-blue` du wireframe
- Etapes precedentes : carte recap a opacity 0.7. Etapes futures : carte verrouillee a opacity 0.5
- Navigation en bas : ratio flex 1:2 — `BmGhostButton` "Retour" + `BmPrimaryButton` "Suivant" avec gap 10px
- Les formulaires de service s'ouvrent en bottom sheet avec `showModalBottomSheet` ou inline expand

### Couleurs et Typography

| Element | Token |
|---|---|
| Carte etape active bg | `colors.surface` avec `borderLeft: AppColors.blue` (3px) |
| Carte etape inactive bg | `colors.surface` a opacity 0.5-0.7 |
| Titre etape | `AppTextStyles.h3(context)` (16px, w700) |
| Labels de champ | `AppTextStyles.bodySm(context)`, `colors.textSecondary` |
| Valeurs saisies | `AppTextStyles.bodyMd(context)`, `colors.textPrimary` |
| Service card bg | `colors.nightLight` (dark) / `colors.surface` (light) + `colors.glassBorder` |
| Creneaux generes | `BmSlotChip` avec couleur `AppColors.blue` |
| Jours actifs (WeekDayPicker) | Cercle `AppColors.blue` bg + texte blanc |
| Jours inactifs | Cercle `colors.surface` + `colors.glassBorder` |
| Range selection (DateRangePicker) | Remplissage `colors.blueDim` entre dates debut et fin |
| Bouton "Ajouter un service" | `BmOutlineButton` style |
| CTA "Suivant" / "Publier" | `BmPrimaryButton` |
| CTA "Retour" | `BmGhostButton` |

### Composants Bm* existants a reutiliser

- `BmStepIndicator` — progression 5 etapes
- `BmCard` — conteneur de chaque etape (avec/sans bordure bleue)
- `BmTextField` — tous les champs de saisie (nom, description, champs sectoriels, capacite, lien visio)
- `BmTabRow` — selecteur jour de semaine, type de reservation, format
- `BmSlotChip` — affichage des creneaux generes
- `BmCheckboxItem` — toggles de configuration (visibilite, confirmation)
- `BmBadge` — statut de service (Actif/Inactif), compteur de creneaux
- `BmOutlineButton` — "Ajouter un service"
- `BmGhostButton` — navigation "Retour"
- `BmPrimaryButton` — CTA "Suivant" / "Publier"
- `BmCalendar` — mode date-range (Hotellerie) et dates specifiques (Tourisme)
- `BmSectionHeader` — titres de sections dans les etapes
- `BmSuccessCircle` — ecran de confirmation de publication
- `BmCoverImage` — preview de l'image de couverture
- `BmFilterChip` — selection de politique d'annulation, plages horaires
- `BmCategoryItem` — selection de categorie/secteur

### Nouveaux composants a creer

- **`BmServiceCard`** (`shared/widgets/cards/`) — carte compacte de service avec nom + badge, metadata row sectorielle (champs variables selon le secteur — ex: duree/prix pour Medical, nuitee/tarif pour Hotellerie, "Devis sur place" pour Services Domicile), boutons edit/delete. Background `colors.nightLight` dark / `colors.surface` light + `glassBorder`. Supporte le drag-to-reorder
- **`BmWeekDayPicker`** (`shared/widgets/selection/`) — row horizontale de 7 cercles selectionnables (L M M J V S D). Cercle 34x34px, inactif = `colors.surface` + `glassBorder`, actif = `AppColors.blue` bg. Multi-selection
- **`BmDateRangePicker`** (`shared/widgets/calendar/`) — extension du langage visuel de `BmCalendar` pour la selection de plage de dates (debut + fin). Dates entre debut et fin avec remplissage `colors.blueDim`. Pour Hotellerie et Tourisme
- **`BmTimeRangeInput`** (`shared/widgets/inputs/`) — row inline "debut → fin" avec deux zones tap ouvrant un time picker natif, connectees par une fleche. Affiche le compteur de creneaux generes via `BmBadge`

### Dark / Light Mode

- Tous les nouveaux composants utilisent exclusivement `AppColors.of(context)` — aucune couleur hardcodee
- `BmServiceCard` : drag handle en `colors.textTertiary`, fond en `colors.surface`
- `BmDateRangePicker` : remplissage range en `colors.blueDim` (dark: `rgba(59,130,246,0.15)`, light: `rgba(59,130,246,0.08)`)
- `BmWeekDayPicker` : inactif = `colors.surface` + `colors.glassBorder`, actif = `AppColors.blue` (constant) + blanc
- Etapes verrouillees : `Opacity` widget autour de `BmCard`, pas d'override de couleur

## Scope

### In scope

- Implementation complete du flux de creation de session en 5 etapes (remplacement des placeholders actuels)
- Architecture sectorielle evolutive (pattern Strategy avec `SectorConfig` interface + implementations pour les 9 secteurs)
- Refactoring du modele `Service` : champs generiques (nom, description, ordre, actif) + donnees sectorielles (duree, tarification, champs metier) via `sectorData`
- Etape 1 : formulaire d'informations generales avec upload d'image
- Etape 2 : gestion des services avec formulaire entierement sectoriel (seuls nom + description sont generiques), drag-to-reorder
- Etape 3 : configuration des creneaux/horaires avec 4 modes de calendrier (hebdomadaire, continu, plages larges, dates specifiques)
- Etape 4 : configuration avancee avec contraintes sectorielles
- Etape 5 : recapitulatif complet en lecture seule avec possibilite de modifier chaque section + publication
- Publication de la session avec generation de lien unique
- Ecran de confirmation post-publication avec partage
- Provider Riverpod pour le brouillon de session (draft state across steps)
- Extension du `SessionController` pour les WeeklySchedule et donnees sectorielles
- Sauvegarde locale du brouillon entre etapes
- Creation des 4 nouveaux composants partages (`BmServiceCard`, `BmWeekDayPicker`, `BmDateRangePicker`, `BmTimeRangeInput`)
- Internationalisation de tous les textes (FR + EN)
- Support dark mode et light mode

### Out of scope

- Page de detail de session cote reservant (sera dans le feature booker)
- Flux de reservation (selection de service, creneau, paiement)
- Modification d'une session publiee (sera une feature separee US-055 CA6)
- Gestion des packs/credits (Sport — simplifie en tarif unitaire pour V1)
- Integration Google Maps pour le point de rendez-vous (Tourisme, Services Domicile)
- Generation de QR code (placeholder dans l'ecran de confirmation)
- Chiffrement des notes medicales en base (architecture Firebase, hors scope UI)
- Tests unitaires et d'integration
- Configuration Firebase (suppose actif)

## Success Metrics

- Le bouton "Creer une session" sur l'accueil createur ouvre le flux multi-etapes avec le `BmStepIndicator` affichant 5 etapes
- L'etape 1 permet de saisir nom, description, image de couverture et secteur — la validation empeche de passer a l'etape 2 sans les champs obligatoires
- L'etape 2 affiche uniquement nom + description en generique, et tous les autres champs (duree, tarification, champs metier) sont determines par le secteur selectionne (ex: "Type de chambre + tarif nuitee" pour Hotellerie, "Nb couverts + menu" pour Restauration, "Type consultation + duree" pour Medical)
- L'etape 3 affiche le bon type de calendrier selon le secteur (hebdomadaire pour Medical, range picker pour Hotellerie, plages larges pour Services Domicile, dates specifiques pour Tourisme)
- L'apercu des creneaux generes est affiche correctement
- L'etape 4 respecte les contraintes de capacite du secteur (forcee a 1 pour Medical/Conseil, variable pour Sport)
- L'etape 5 affiche un recapitulatif complet des 4 etapes precedentes en lecture seule, avec bouton "Modifier" par section
- La publication cree la session en Firestore avec le status `published`, genere un lien unique, et affiche l'ecran de confirmation
- La navigation entre etapes conserve les donnees saisies
- Le flow fonctionne correctement en dark mode et light mode
- Tous les textes sont internationalises (FR + EN)
- L'ajout d'un hypothetique 10eme secteur ne necessite que la creation d'une nouvelle classe `SectorConfig` et l'ajout de traductions ARB
