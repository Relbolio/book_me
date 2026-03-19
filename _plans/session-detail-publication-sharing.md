# Implementation Plan — Session Detail, Publication & Sharing (v2 — Sector-Aware)

**Spec source:** `_specs/session-detail-publication-sharing.md`
**User stories:** US-070, US-071, US-072, US-073, US-074, US-075
**Branch:** `claude/feature/session-detail-publication-sharing`

---

## Context

Cette feature implémente l'écran de détail d'une session publiée (Screen 3 — Wireframe 03) et complète les fonctionnalités de partage. **Évolution v2** : l'écran doit tenir compte de la spécificité des 9 secteurs d'activité (Hôtellerie, Restauration, Médical, Beauté, Sport, Formation, Conseil, Services Domicile, Tourisme) pour un meilleur rendu et une meilleure évolutivité. Chaque secteur a son propre `SectorConfig` (type de planning, mode de tarification, champs dynamiques, capacité, labels) qui doit influencer l'affichage du détail session.

---

## Analyse du modèle — Spécificités sectorielles

Le système `SectorConfig` expose des différences majeures entre secteurs qui impactent le rendu du détail session :

| Secteur | ScheduleType | PricingMode | Capacité | Champs spécifiques |
|---|---|---|---|---|
| Hôtellerie | `continuous` (nuitées) | `perNight` | Libre (default 1) | roomType, capacityPerRoom, pricePerNight |
| Restauration | `weekly` | `perPerson` | Libre (default 20) | covers, menuDescription, pricePerPerson |
| Médical | `weekly` | `fixed` | Forcée à 1 | consultationType, durationMinutes, consultationPrice |
| Beauté | `weekly` | `fixed` | Forcée à 1 | prestationType, durationMinutes, price |
| Sport | `weekly` | `fixed` | Libre (default 10) | activityLevel, durationMinutes, price |
| Formation | `weekly` | `fixed` | Libre (default 15) | sessionType, durationMinutes, price |
| Conseil | `weekly` | `hourly` | Forcée à 1 | consultationType, durationMinutes, hourlyRate |
| Services Domicile | `largePlages` (matin/PM/jour) | `quote` | Libre (default 1) | serviceType, interventionZone, estimatedDuration |
| Tourisme | `specificDates` | `perGroup` | Libre (default 15) | groupCapacity, pricePerPerson, conditions, meetingPoint |

### Impact sur l'écran de détail

1. **Section En-tête — Grille metadata 3 colonnes** :
   - Colonne "Date" : varie selon `scheduleType` (plage continue vs jours récurrents vs dates spécifiques)
   - Colonne "Horaires" : varie (créneaux fixes vs nuitées vs plages larges)
   - Colonne "Lieu" : varie (`reservationType` — présentiel/en ligne/hybride ; Tourisme a un `meetingPoint`)

2. **Section Services — Metadata sectorielle** :
   - Le `BmSessionItem` doit afficher les `sectorData` dynamiquement
   - Le prix s'affiche différemment selon `PricingMode` : "X FCFA/nuit" vs "X FCFA/pers" vs "X FCFA" vs "Sur devis"
   - Les champs spécifiques (type de chambre, type de consultation, zone d'intervention) sont dans `service.sectorData`

3. **Section Taux de remplissage** :
   - La signification de la capacité diffère : chambres vs couverts vs places vs patients
   - Le label doit s'adapter (ex: "Chambres réservées" vs "Places réservées" vs "Couverts réservés")

4. **Message de partage** :
   - Le message WhatsApp/SMS peut être enrichi avec le contexte sectoriel

---

## Current code state

| Element | Status | File |
|---|---|---|
| SessionDetailScreen | Placeholder (TODO) | `features/creator/presentation/screens/session_detail_screen.dart` |
| SessionPublishedScreen | Partiel (QR placeholder, WhatsApp/SMS TODO) | `features/creator/presentation/screens/session_published_screen.dart` |
| SharingService | Partiel (WhatsApp/SMS TODO) | `services/sharing/sharing_service.dart` |
| sessionDetailProvider | OK (StreamProvider.family) | `features/creator/providers/creator_sessions_provider.dart` |
| sessionServicesProvider | OK (StreamProvider.family) | `features/creator/providers/creator_sessions_provider.dart` |
| Session model (uniqueUrl, qrCodeUrl) | OK | `data/Datamodel/models/session.dart` |
| Service model (sectorData) | OK | `data/Datamodel/models/service.dart` |
| SectorConfig system (9 configs) | OK | `data/Datamodel/sector_config/` |
| SectorConfigRegistry | OK | `data/Datamodel/sector_config/sector_config_registry.dart` |
| Route `/creator/session/:id` | OK | `config/routes/app_router.dart` |
| RouteNames.sessionDetail | OK | `config/routes/route_names.dart` |
| AppConstants.deepLinkBaseUrl | OK | `config/constants/app_constants.dart` |
| ShareOptionsWidget | Stub vide | `features/creator/presentation/widgets/share_options_widget.dart` |
| BmCard, BmBadge, BmSectionHeader, etc. | OK | `shared/widgets/` |
| BmFillRateBar | À créer | `shared/widgets/feedback/bm_fill_rate_bar.dart` |
| BmShareActionButton | À créer | `shared/widgets/buttons/bm_share_action_button.dart` |
| BmQrCodeCard | À créer | `shared/widgets/media/bm_qr_code_card.dart` |
| qr_flutter, url_launcher, share_plus | OK | `pubspec.yaml` |
| gal (QR download) | Manquant | `pubspec.yaml` |
| i18n keys | Partiellement OK | `l10n/app_fr.arb`, `l10n/app_en.arb` |

---

## Implementation steps

### Step 1 — Ajouter la dépendance `gal` + permissions

- [ ] Ajouter `gal` dans `pubspec.yaml` pour sauvegarder le QR en PNG dans la galerie
- [ ] Configurer les permissions dans `AndroidManifest.xml` (WRITE_EXTERNAL_STORAGE si nécessaire)
- [ ] Configurer les permissions dans `Info.plist` (NSPhotoLibraryAddUsageDescription)
- [ ] Exécuter `flutter pub get`

---

### Step 2 — Ajouter les clés i18n manquantes (incluant sectorielles)

- [ ] Ajouter dans `app_fr.arb` et `app_en.arb` les clés génériques :
  - `sessionDetailTitle` : "Détail de la session" / "Session detail"
  - `servicesSection` : "Services" / "Services"
  - `shareSessionSection` : "Partager la session" / "Share session"
  - `lastReservationsSection` : "Dernières réservations" / "Last reservations"
  - `linkCopied` : "Lien copié !" / "Link copied!"
  - `qrCodeLabel` : "Code QR" / "QR Code"
  - `downloadQr` : "Télécharger" / "Download"
  - `qrSaved` : "QR code sauvegardé !" / "QR code saved!"
  - `sessionActive` : "Active" / "Active"
  - `sessionDraft` : "Brouillon" / "Draft"
  - `dateLabel` : "Date" / "Date"
  - `scheduleLabel` : "Horaires" / "Schedule"
  - `locationLabel` : "Lieu" / "Location"
  - `onlineLabel` : "En ligne" / "Online"
  - `hybridLabel` : "Hybride" / "Hybrid"
  - `noReservationsYet` : "Aucune réservation pour le moment" / "No reservations yet"
- [ ] Ajouter les clés pour le taux de remplissage sectoriel :
  - `fillRate` : "Taux de remplissage" / "Fill rate" (label générique)
  - `fillRateRooms` : "Chambres réservées" / "Rooms booked" (hôtellerie)
  - `fillRateCovers` : "Couverts réservés" / "Covers booked" (restauration)
  - `fillRatePlaces` : "Places réservées" / "Places booked" (sport, formation, tourisme)
  - `fillRateSlots` : "Créneaux réservés" / "Slots booked" (médical, beauté, conseil)
  - `fillRateInterventions` : "Interventions réservées" / "Interventions booked" (services domicile)
- [ ] Ajouter les clés pour le pricing sectoriel :
  - `pricePerNight` : "{price} FCFA/nuit" / "{price} FCFA/night"
  - `pricePerPerson` : "{price} FCFA/pers" / "{price} FCFA/person"
  - `pricePerGroup` : "{price} FCFA/groupe" / "{price} FCFA/group"
  - `pricePerHour` : "{price} FCFA/h" / "{price} FCFA/hr"
  - `priceFixed` : "{price} FCFA" / "{price} FCFA"
  - `priceOnQuote` : "Sur devis" / "On quote"
- [ ] Ajouter les clés pour les messages de partage :
  - `whatsappShareMessage` : "Réservez \"{name}\" sur BookMe : {url}" / "Book \"{name}\" on BookMe: {url}"
  - `smsShareMessage` : "Réservez \"{name}\" sur BookMe : {url}" / "Book \"{name}\" on BookMe: {url}"
- [ ] Ajouter les clés pour l'affichage du schedule par type :
  - `scheduleContinuous` : "Du {start} au {end}" / "From {start} to {end}"
  - `scheduleWeekly` : "Chaque semaine" / "Every week"
  - `scheduleLargePlages` : "Plages horaires" / "Time slots"
  - `scheduleSpecificDates` : "Dates spécifiques" / "Specific dates"
- [ ] Exécuter `flutter gen-l10n`

---

### Step 3 — Compléter SharingService (WhatsApp + SMS + QR download)

- [ ] Implémenter `shareViaWhatsApp()` dans `sharing_service.dart`
  - Construire le message : nom session + description courte + lien
  - Encoder le message avec `Uri.encodeComponent()`
  - Ouvrir `https://wa.me/?text=$encodedMessage` via `launchUrl()`
  - Gérer le fallback si WhatsApp n'est pas installé (`canLaunchUrl()`)
- [ ] Implémenter `shareViaSMS()` dans `sharing_service.dart`
  - Construire le corps du SMS avec le lien
  - Ouvrir `sms:?body=$encodedMessage` via `launchUrl()`
  - Supprimer le paramètre `phoneNumber` (le user choisit le destinataire)
- [ ] Ajouter une méthode `downloadQrCode()` pour sauvegarder le QR en PNG via `gal`

---

### Step 4 — Créer un helper de rendu sectoriel

- [ ] Créer `features/creator/presentation/helpers/sector_display_helper.dart` (~80 lignes)
  - Classe utilitaire `SectorDisplayHelper` avec méthodes statiques :
    - `getFillRateLabel(Sector sector, AppLocalizations l10n) → String` : retourne le label adapté (chambres/couverts/places/créneaux/interventions)
    - `formatServicePrice(Service service, SectorConfig config, AppLocalizations l10n) → String` : formate le prix selon `PricingMode` (X FCFA/nuit, X FCFA/pers, Sur devis, etc.)
    - `getScheduleDescription(Session session, SectorConfig config, AppLocalizations l10n) → String` : décrit le planning selon `ScheduleType`
    - `getServiceMetadata(Service service, SectorConfig config) → String` : extrait le résumé des `sectorData` (ex: "Chambre double • 2 pers" ou "Consultation générale • 30 min")
    - `getSectorIcon(Sector sector) → IconData` : retourne l'icône adaptée au secteur
  - Ce helper centralise toute la logique d'affichage sectoriel, évitant de la mettre dans les widgets

---

### Step 5 — Créer les 3 nouveaux composants Bm* (design-ui)

- [ ] **BmFillRateBar** (`shared/widgets/feedback/bm_fill_rate_bar.dart`)
  - Row : label (`AppTextStyles.bodySm + w600`) + compteur bleu (`AppColors.blue + w700`) + barre 6px
  - Barre : `ClipRRect(radiusFull)`, piste `colors.surfaceElevated`, remplissage `LinearGradient(blue → indigo)`
  - Props : `label`, `current`, `total`
  - Const constructor

- [ ] **BmShareActionButton** (`shared/widgets/buttons/bm_share_action_button.dart`)
  - Layout colonne : icône 22px + label 11px
  - Padding 16px vertical / 8px horizontal, `radiusSm` coins
  - Idle : bg `colors.surface`, border `colors.glassBorder`, label/icon `colors.textTertiary`
  - Pressed : border `AppColors.blue`, label `colors.textPrimary`
  - Props : `icon`, `label`, `onPressed`, `iconColor?`
  - Const constructor

- [ ] **BmQrCodeCard** (`shared/widgets/media/bm_qr_code_card.dart`)
  - Conteneur blanc 140x140, `Color(0xFFFFFFFF)` forcé, `radiusXs`
  - QR via `qr_flutter` (QrImageView), logo BookMe superposé au centre
  - Label "Code QR" au-dessus
  - Props : `url`, `showDownloadButton`
  - Const constructor

- [ ] Exporter les 3 composants dans `shared/widgets/shared_widgets.dart`

---

### Step 6 — Créer le provider pour les réservations récentes

- [ ] Ajouter un provider `sessionReservationsProvider` (fichier dédié ou dans `creator_sessions_provider.dart`)
  - `StreamProvider.family<List<Reservation>, String>` par sessionId
  - Requête Firestore : collection `reservations` filtrée par sessionId, triée par date desc, limitée à 5
  - Gestion loading/error

---

### Step 7 — Implémenter SessionDetailScreen (design-ui + providers) — SECTOR-AWARE

L'écran sera décomposé en sous-widgets (~100 lignes max par fichier). **Chaque section utilise `SectorDisplayHelper` et `SectorConfig` pour adapter son rendu au secteur de la session.**

- [ ] **SessionDetailScreen** (`features/creator/presentation/screens/session_detail_screen.dart`)
  - Scaffold + CustomScrollView + BmTopBar
  - Consomme `sessionDetailProvider(sessionId)`, `sessionServicesProvider(sessionId)`
  - Récupère le `SectorConfig` via `SectorConfigRegistry.getConfig(session.sector)`
  - Passe le `SectorConfig` à chaque sous-widget
  - Gestion loading/error/data via `AsyncValue.when()`
  - Compose les 4 sections

- [ ] **SessionHeaderCard** (`features/creator/presentation/widgets/session_detail/session_header_card.dart`)
  - `BmCard(borderLeft: AppColors.blue)`
  - Badge statut (`BmBadge green` pour Active, `BmBadge amber` pour Draft)
  - Date de création (`bodyXs`, `textSecondary`)
  - Nom session (`h2 fontSize:18`)
  - Grille 3 colonnes **sector-aware** :
    - Date : utilise `SectorDisplayHelper.getScheduleDescription()` selon `ScheduleType`
    - Horaires : adapté au type de planning (créneaux, nuitées, plages)
    - Lieu : affiche `reservationType` (présentiel/en ligne/hybride) ; Tourisme affiche le `meetingPoint` depuis `sectorData`
  - `BmFillRateBar` avec label sectoriel via `SectorDisplayHelper.getFillRateLabel()`

- [ ] **SessionServicesSection** (`features/creator/presentation/widgets/session_detail/session_services_section.dart`)
  - `BmSectionHeader("Services")`
  - ListView des services via `BmSessionItem`
  - **Sector-aware** : le metadata et le prix de chaque service sont formatés via `SectorDisplayHelper.getServiceMetadata()` et `SectorDisplayHelper.formatServicePrice()`
  - L'icône de chaque service utilise `SectorDisplayHelper.getSectorIcon()`

- [ ] **SessionShareSection** (`features/creator/presentation/widgets/session_detail/session_share_section.dart`)
  - `BmSectionHeader("Partager la session")`
  - `BmCard` sans bordure colorée
  - Row : champ URL read-only + `BmOutlineButton(isSmall: true)` "Copier"
  - `BmQrCodeCard(url: session.uniqueUrl)`
  - Grille 3 colonnes de `BmShareActionButton` : Copier le lien, WhatsApp, SMS
  - Connexion aux méthodes `SharingService`

- [ ] **SessionReservationsSection** (`features/creator/presentation/widgets/session_detail/session_reservations_section.dart`)
  - `BmSectionHeader("Dernières réservations")`
  - ListView des réservations via `BmReservationItem`
  - État vide si aucune réservation (`noReservationsYet`)

---

### Step 8 — Mettre à jour SessionPublishedScreen

- [ ] Remplacer `_QrPlaceholder` par `BmQrCodeCard(url: sessionUrl)`
- [ ] Connecter le bouton WhatsApp à `SharingService.shareViaWhatsApp()`
- [ ] Connecter le bouton SMS à `SharingService.shareViaSMS()`
- [ ] Ajouter un bouton "Voir la session" navigant vers `SessionDetailScreen`
- [ ] Supprimer tous les TODO restants

---

### Step 9 — Configuration Deep Linking (iOS + Android)

- [ ] Créer `apple-app-site-association` pour iOS Universal Links (pattern `bookme.app/s/*`)
- [ ] Créer `assetlinks.json` pour Android App Links (pattern `bookme.app/s/*`, placer dans `android/app/src/main/assets/.well-known/`)
- [ ] Mettre à jour `AndroidManifest.xml` avec les intent filters App Links
- [ ] Mettre à jour `Info.plist` / `Runner.entitlements` pour Universal Links
- [ ] Configurer GoRouter pour intercepter les deep links `bookme.app/s/{sessionId}` avec routage intelligent :
  1. Non connecté → login avec `redirect_after_login`
  2. Créateur propriétaire → `/creator/session/:id`
  3. Booker/Dual → `/booker/session/:id` (placeholder)
  4. Créateur non-propriétaire → vue lecture seule + CTA "Passer en mode réservant"

---

### Step 10 — Vérification et polish

- [ ] Vérifier le support dark mode / light mode sur tous les écrans
- [ ] Vérifier que le QR code a un fond blanc forcé en dark mode
- [ ] Vérifier l'internationalisation FR + EN sur tous les textes
- [ ] Vérifier le rendu sectoriel : ouvrir le détail d'une session de chaque secteur et vérifier que les labels, prix, metadata et planning s'adaptent correctement
- [ ] Exécuter `flutter analyze` — zéro erreurs
- [ ] Test manuel complet des flux de partage (copie, WhatsApp, SMS, QR)

---

### Step 11 — REVUE FINALE D'IMPLÉMENTATION

**Objectif** : Vérifier que 100% du plan a été implémenté et produire un rapport de conformité.

- [ ] **Audit Step-by-Step** : Reprendre chaque step (1–10) et vérifier chaque checkbox
- [ ] **Audit fichiers** : Vérifier que tous les fichiers listés ci-dessous ont été créés/modifiés
- [ ] **Audit fonctionnel** :
  - Tous les user stories (US-070 à US-075) sont couverts
  - Tous les critères d'acceptation sont satisfaits
  - Le rendu sectoriel fonctionne pour les 9 secteurs
  - Les messages de partage contiennent les bonnes infos
  - Le QR code est scannable et pointe vers le bon lien
- [ ] **Audit qualité** :
  - `flutter analyze` — zéro erreurs
  - Aucun fichier > 100 lignes
  - Pas de logique métier dans les widgets
  - Tous les textes passent par l10n
  - Const constructors partout
  - Pas de strings hardcodées
- [ ] **Produire le rapport** sous cette forme :

```
## Rapport de revue — Session Detail, Publication & Sharing

### Couverture du plan
| Step | Statut | Remarques |
|---|---|---|
| Step 1 | ✅/❌/⚠️ | ... |
| ... | ... | ... |

### User Stories
| US | Statut | Critères non couverts |
|---|---|---|
| US-070 | ✅/❌ | ... |
| ... | ... | ... |

### Fichiers créés
| Fichier | OK | Remarque |
|---|---|---|

### Fichiers modifiés
| Fichier | OK | Remarque |
|---|---|---|

### Problèmes détectés
1. [description + sévérité + action corrective]

### Score global : X/Y steps complétés
```

---

## Files to create / modify

### New files

| File | Description |
|---|---|
| `lib/shared/widgets/feedback/bm_fill_rate_bar.dart` | Barre de taux de remplissage avec gradient |
| `lib/shared/widgets/buttons/bm_share_action_button.dart` | Bouton d'action de partage (colonne icône + label) |
| `lib/shared/widgets/media/bm_qr_code_card.dart` | Conteneur QR code blanc 140x140 avec branding |
| `lib/features/creator/presentation/helpers/sector_display_helper.dart` | Helper de rendu sectoriel (labels, prix, metadata, icônes) |
| `lib/features/creator/presentation/widgets/session_detail/session_header_card.dart` | Carte en-tête de la session (sector-aware) |
| `lib/features/creator/presentation/widgets/session_detail/session_services_section.dart` | Section liste des services (sector-aware) |
| `lib/features/creator/presentation/widgets/session_detail/session_share_section.dart` | Section bloc de partage |
| `lib/features/creator/presentation/widgets/session_detail/session_reservations_section.dart` | Section dernières réservations |
| `ios/.well-known/apple-app-site-association` | Configuration Universal Links iOS |
| `android/app/src/main/assets/.well-known/assetlinks.json` | Configuration App Links Android |

### Files to modify

| File | Modification |
|---|---|
| `pubspec.yaml` | Ajouter `gal` pour sauvegarde QR en galerie |
| `lib/l10n/app_fr.arb` | Ajouter ~25 clés i18n (génériques + sectorielles + pricing + schedule) |
| `lib/l10n/app_en.arb` | Ajouter ~25 clés i18n (correspondantes EN) |
| `lib/services/sharing/sharing_service.dart` | Implémenter `shareViaWhatsApp()`, `shareViaSMS()`, ajouter `downloadQrCode()` |
| `lib/features/creator/presentation/screens/session_detail_screen.dart` | Remplacer placeholder par écran complet sector-aware |
| `lib/features/creator/presentation/screens/session_published_screen.dart` | Remplacer QR placeholder, connecter WhatsApp/SMS, ajouter CTA |
| `lib/features/creator/providers/creator_sessions_provider.dart` | Ajouter `sessionReservationsProvider` |
| `lib/shared/widgets/shared_widgets.dart` | Exporter les 3 nouveaux composants |
| `lib/config/routes/app_router.dart` | Ajouter redirect guard pour deep links |
| `android/app/src/main/AndroidManifest.xml` | Ajouter intent filters App Links + permissions gal |
| `ios/Runner/Info.plist` | Configurer associated domains + NSPhotoLibraryAddUsageDescription |
| `ios/Runner/Runner.entitlements` | Ajouter associated domains entitlement |

### Read-only files (reference)

- `lib/data/Datamodel/models/session.dart` — Modèle Session
- `lib/data/Datamodel/models/service.dart` — Modèle Service (sectorData)
- `lib/data/Datamodel/sector_config/sector_config.dart` — Interface SectorConfig
- `lib/data/Datamodel/sector_config/sector_config_registry.dart` — Registry secteur → config
- `lib/data/Datamodel/sector_config/configs/*.dart` — 9 configurations sectorielles
- `lib/config/constants/app_constants.dart` — deepLinkBaseUrl
- `lib/config/routes/route_names.dart` — Noms des routes
- `lib/config/theme/app_colors.dart` — Tokens couleurs
- `lib/config/theme/app_text_styles.dart` — Tokens typographie
- `lib/config/theme/app_dimensions.dart` — Tokens spacing/dimensions
- `wireframes/wireframe_03_corporate_v2.html` — Wireframe Screen 3
- `userStories/07_publication_partage.md` — User stories US-070 à US-075

---

## Agent delegation

| Agent | Tasks |
|---|---|
| **design-ui** | Step 5 : Créer BmFillRateBar, BmShareActionButton, BmQrCodeCard. Step 7 : Implémenter SessionDetailScreen et ses 4 sous-widgets (header, services, share, reservations) — en collaboration avec le helper sectoriel. Step 8 : Mettre à jour SessionPublishedScreen. Vérification dark/light mode |
| **flutter-expert** | Step 1 : Dépendance gal + permissions. Step 2 : Clés i18n (génériques + sectorielles). Step 3 : SharingService (WhatsApp, SMS, downloadQr). Step 4 : SectorDisplayHelper. Step 6 : Provider réservations. Step 9 : Deep linking (iOS/Android config, GoRouter redirect guard). Step 11 : Revue finale |

---

## Verification

1. `flutter analyze` — zéro erreurs
2. `flutter gen-l10n` — génération i18n sans erreurs
3. Test : ouvrir le détail d'une session **Hôtellerie** → vérifier "Chambres réservées", prix "X FCFA/nuit", calendrier continu
4. Test : ouvrir le détail d'une session **Médical** → vérifier "Créneaux réservés", prix "X FCFA", consultation type
5. Test : ouvrir le détail d'une session **Tourisme** → vérifier "Places réservées", prix "X FCFA/groupe", dates spécifiques, meetingPoint
6. Test : ouvrir le détail d'une session **Restauration** → vérifier "Couverts réservés", prix "X FCFA/pers"
7. Test : ouvrir le détail d'une session **Services Domicile** → vérifier "Interventions réservées", "Sur devis"
8. Test : copier le lien → vérifier toast + contenu presse-papier
9. Test : bouton WhatsApp → vérifier ouverture avec message pré-formaté
10. Test : bouton SMS → vérifier ouverture SMS avec lien
11. Test : QR code affiché → scanner → vérifier bon lien
12. Test : télécharger QR → vérifier PNG dans galerie
13. Test dark mode : QR reste blanc, boutons de partage s'adaptent
14. Test i18n : basculer FR → EN → vérifier tous les textes

---

## Recommended execution order

```
Step 1 (dépendance gal + permissions)
  ↓
Step 2 (i18n — génériques + sectorielles)  ─┐
  ↓                                          │  Parallélisable
Step 3 (SharingService)                      │
  ↓                                          │
Step 4 (SectorDisplayHelper)            ◄────┘
  ↓
Step 5 (3 composants Bm*) ──── peut être parallélisé avec Step 4+6
  ↓
Step 6 (provider réservations)
  ↓
Step 7 (SessionDetailScreen + sous-widgets sector-aware)
  ↓
Step 8 (MAJ SessionPublishedScreen)
  ↓
Step 9 (deep linking)
  ↓
Step 10 (vérification + polish)
  ↓
Step 11 (REVUE FINALE — rapport de conformité)
```

**Dépendances** :
- Steps 1–4 et 6 sont des prérequis pour Step 7
- Step 4 (SectorDisplayHelper) est critique : il centralise la logique sectorielle utilisée par Steps 7 et 8
- Steps 2–4 peuvent être parallélisés
- Step 5 (composants Bm*) peut être parallélisé avec Steps 3–4
- Step 7 dépend de Steps 4, 5 et 6
- Step 8 dépend de Steps 3 et 5
- Step 11 doit être le dernier step, après vérification Step 10
