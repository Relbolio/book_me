# Implementation Plan — Session Detail, Publication and Sharing

**Spec source:** `_specs/session-detail-publication-sharing.md`
**User stories:** US-070, US-071, US-072, US-073, US-074, US-075
**Branch:** `claude/feature/session-detail-publication-sharing`

---

## Context

Cette feature implémente l'écran de détail d'une session publiée (Screen 3 — Wireframe 03) et complète les fonctionnalités de partage (lien unique, copie, WhatsApp, SMS, QR code, deep linking). Elle s'inscrit dans la Phase 2 — Créateur Core (P0). Le `SessionDetailScreen` est actuellement un placeholder et le `SessionPublishedScreen` a des TODO pour WhatsApp/SMS et un placeholder QR.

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
| Route `/creator/session/:id` | OK | `config/routes/app_router.dart` |
| RouteNames.sessionDetail | OK | `config/routes/route_names.dart` |
| AppConstants.deepLinkBaseUrl | OK | `config/constants/app_constants.dart` |
| ShareOptionsWidget | Stub vide | `features/creator/presentation/widgets/share_options_widget.dart` |
| BmCard | OK | `shared/widgets/cards/bm_card.dart` |
| BmBadge | OK | `shared/widgets/feedback/bm_badge.dart` |
| BmSectionHeader | OK | `shared/widgets/layout/bm_section_header.dart` |
| BmSessionItem | OK | `shared/widgets/cards/bm_session_item.dart` |
| BmOutlineButton | OK | `shared/widgets/buttons/bm_outline_button.dart` |
| BmReservationItem | OK | `shared/widgets/cards/bm_reservation_item.dart` |
| BmSnackBar | OK | `shared/widgets/feedback/bm_snack_bar.dart` |
| BmGhostButton | OK | `shared/widgets/buttons/bm_ghost_button.dart` |
| BmFillRateBar | A créer | `shared/widgets/feedback/bm_fill_rate_bar.dart` |
| BmShareActionButton | A créer | `shared/widgets/buttons/bm_share_action_button.dart` |
| BmQrCodeCard | A créer | `shared/widgets/media/bm_qr_code_card.dart` |
| qr_flutter | OK (4.1.0) | `pubspec.yaml` |
| url_launcher | OK (6.3.2) | `pubspec.yaml` |
| share_plus | OK (12.0.1) | `pubspec.yaml` |
| gal (QR download) | Manquant | `pubspec.yaml` |
| i18n keys (copyLink, shareViaWhatsApp, etc.) | Partiellement OK | `l10n/app_fr.arb`, `l10n/app_en.arb` |

---

## Implementation steps

### Step 1 — Ajouter la dépendance `gal` pour le téléchargement QR

- [ ] Ajouter `gal` dans `pubspec.yaml` pour sauvegarder le QR en PNG dans la galerie
- [ ] Configurer les permissions nécessaires dans `AndroidManifest.xml` et `Info.plist`
- [ ] Exécuter `flutter pub get`

---

### Step 2 — Ajouter les clés i18n manquantes

- [ ] Ajouter dans `app_fr.arb` et `app_en.arb` les clés manquantes :
  - `sessionDetailTitle` : "Détail de la session" / "Session detail"
  - `servicesSection` : "Services" / "Services"
  - `shareSessionSection` : "Partager la session" / "Share session"
  - `lastReservationsSection` : "Dernières réservations" / "Last reservations"
  - `linkCopied` : "Lien copié !" / "Link copied!"
  - `fillRate` : "Taux de remplissage" / "Fill rate"
  - `qrCodeLabel` : "Code QR" / "QR Code"
  - `downloadQr` : "Télécharger" / "Download"
  - `qrSaved` : "QR code sauvegardé !" / "QR code saved!"
  - `viewSession` : "Voir la session" / "View session"
  - `sessionActive` : "Active" / "Active"
  - `sessionDraft` : "Brouillon" / "Draft"
  - `dateLabel` : "Date" / "Date"
  - `scheduleLabel` : "Horaires" / "Schedule"
  - `locationLabel` : "Lieu" / "Location"
  - `whatsappShareMessage` : "Réservez \"{name}\" sur BookMe : {url}" / "Book \"{name}\" on BookMe: {url}"
  - `smsShareMessage` : "Réservez \"{name}\" sur BookMe : {url}" / "Book \"{name}\" on BookMe: {url}"
  - `noReservationsYet` : "Aucune réservation pour le moment" / "No reservations yet"
- [ ] Vérifier que les clés existantes (`copyLink`, `shareViaWhatsApp`, `shareViaSms`, `publishedQrCode`, `statusDraft`, `statusPublished`) sont suffisantes ou les enrichir
- [ ] Exécuter `flutter gen-l10n`

---

### Step 3 — Compléter SharingService (WhatsApp + SMS)

- [ ] Implémenter `shareViaWhatsApp()` dans `sharing_service.dart`
  - Construire le message : nom session + description courte + lien
  - Encoder le message avec `Uri.encodeComponent()`
  - Ouvrir `https://wa.me/?text=$encodedMessage` via `launchUrl()`
  - Gérer le fallback si WhatsApp n'est pas installé
- [ ] Implémenter `shareViaSMS()` dans `sharing_service.dart`
  - Construire le corps du SMS avec le lien
  - Ouvrir `sms:?body=$encodedMessage` via `launchUrl()`
  - Supprimer le paramètre `phoneNumber` (le user choisit le destinataire)
- [ ] Ajouter une méthode `downloadQrCode()` pour sauvegarder le QR en PNG via `gal`

---

### Step 4 — Créer les 3 nouveaux composants Bm* (design-ui)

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
  - Label "Code QR" au-dessus (`BmSectionHeader` ou texte)
  - Props : `url`, `showDownloadButton`
  - Const constructor

- [ ] Exporter les 3 composants dans `shared/widgets/shared_widgets.dart`

---

### Step 5 — Implémenter SessionDetailScreen (design-ui + providers)

L'écran sera décomposé en sous-widgets (~100 lignes max par fichier) :

- [ ] **SessionDetailScreen** (`features/creator/presentation/screens/session_detail_screen.dart`)
  - Scaffold + CustomScrollView
  - Consomme `sessionDetailProvider(sessionId)`, `sessionServicesProvider(sessionId)`
  - Gestion loading/error/data via `AsyncValue.when()`
  - Compose les 4 sections en slivers

- [ ] **SessionHeaderCard** (`features/creator/presentation/widgets/session_detail/session_header_card.dart`)
  - `BmCard(borderLeft: AppColors.blue)`
  - Badge statut (`BmBadge green` pour Active)
  - Date de création (`bodyXs`, `textSecondary`)
  - Nom session (`h2 fontSize:18`)
  - Grille 3 colonnes (Date / Horaires / Lieu) avec `Expanded`
  - `BmFillRateBar` avec ratio réservations/capacité

- [ ] **SessionServicesSection** (`features/creator/presentation/widgets/session_detail/session_services_section.dart`)
  - `BmSectionHeader("Services")`
  - ListView des services via `BmSessionItem` (icône, nom, metadata, prix)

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
  - État vide si aucune réservation

---

### Step 6 — Créer le provider pour les réservations récentes

- [ ] Ajouter un provider `sessionReservationsProvider` dans `creator_sessions_provider.dart` (ou fichier dédié)
  - StreamProvider.family<List<Reservation>, String> par sessionId
  - Requête Firestore : sous-collection `reservations` triée par date, limitée à 5
  - Gestion loading/error

---

### Step 7 — Mettre à jour SessionPublishedScreen

- [ ] Remplacer `_QrPlaceholder` par `BmQrCodeCard(url: sessionUrl)`
- [ ] Connecter le bouton WhatsApp à `SharingService.shareViaWhatsApp()`
- [ ] Connecter le bouton SMS à `SharingService.shareViaSMS()`
- [ ] Ajouter un bouton "Voir la session" navigant vers `SessionDetailScreen`
- [ ] Supprimer tous les TODO restants

---

### Step 8 — Configuration Deep Linking (iOS + Android)

- [ ] Créer `apple-app-site-association` pour iOS Universal Links
  - Configurer le pattern `bookme.app/s/*`
  - Placer dans le répertoire approprié du projet iOS

- [ ] Créer `assetlinks.json` pour Android App Links
  - Configurer le pattern `bookme.app/s/*`
  - Placer dans `android/app/src/main/assets/.well-known/`

- [ ] Configurer GoRouter pour intercepter les deep links `bookme.app/s/{sessionId}`
  - Ajouter un redirect guard pour le routage intelligent :
    1. Non connecté → login avec `redirect_after_login`
    2. Créateur propriétaire → `/creator/session/:id`
    3. Booker/Dual → `/booker/session/:id` (placeholder)
    4. Créateur non-propriétaire → vue lecture seule + CTA "Passer en mode réservant"

- [ ] Mettre à jour `AndroidManifest.xml` avec les intent filters pour App Links
- [ ] Mettre à jour `Info.plist` / Runner.entitlements pour Universal Links

---

### Step 9 — Vérification et polish

- [ ] Vérifier le support dark mode / light mode sur tous les écrans
- [ ] Vérifier que le QR code a un fond blanc forcé en dark mode
- [ ] Vérifier l'internationalisation FR + EN sur tous les textes
- [ ] Exécuter `flutter analyze` — zéro erreurs
- [ ] Test manuel complet des flux de partage

---

## Files to create / modify

### New files

| File | Description |
|---|---|
| `lib/shared/widgets/feedback/bm_fill_rate_bar.dart` | Barre de taux de remplissage avec gradient |
| `lib/shared/widgets/buttons/bm_share_action_button.dart` | Bouton d'action de partage (colonne icône + label) |
| `lib/shared/widgets/media/bm_qr_code_card.dart` | Conteneur QR code blanc 140x140 avec branding |
| `lib/features/creator/presentation/widgets/session_detail/session_header_card.dart` | Carte en-tête de la session |
| `lib/features/creator/presentation/widgets/session_detail/session_services_section.dart` | Section liste des services |
| `lib/features/creator/presentation/widgets/session_detail/session_share_section.dart` | Section bloc de partage |
| `lib/features/creator/presentation/widgets/session_detail/session_reservations_section.dart` | Section dernières réservations |
| `ios/.well-known/apple-app-site-association` | Configuration Universal Links iOS |
| `android/app/src/main/assets/.well-known/assetlinks.json` | Configuration App Links Android |

### Files to modify

| File | Modification |
|---|---|
| `pubspec.yaml` | Ajouter `gal` pour sauvegarde QR en galerie |
| `lib/l10n/app_fr.arb` | Ajouter ~15 clés i18n manquantes (FR) |
| `lib/l10n/app_en.arb` | Ajouter ~15 clés i18n manquantes (EN) |
| `lib/services/sharing/sharing_service.dart` | Implémenter `shareViaWhatsApp()`, `shareViaSMS()`, ajouter `downloadQrCode()` |
| `lib/features/creator/presentation/screens/session_detail_screen.dart` | Remplacer placeholder par écran complet |
| `lib/features/creator/presentation/screens/session_published_screen.dart` | Remplacer QR placeholder, connecter WhatsApp/SMS, ajouter CTA "Voir session" |
| `lib/features/creator/providers/creator_sessions_provider.dart` | Ajouter `sessionReservationsProvider` |
| `lib/shared/widgets/shared_widgets.dart` | Exporter les 3 nouveaux composants |
| `lib/config/routes/app_router.dart` | Ajouter redirect guard pour deep links |
| `android/app/src/main/AndroidManifest.xml` | Ajouter intent filters App Links |
| `ios/Runner/Info.plist` | Configurer associated domains |
| `ios/Runner/Runner.entitlements` | Ajouter associated domains entitlement |

### Read-only files (reference)

- `lib/data/Datamodel/models/session.dart` — Modèle Session (champs uniqueUrl, qrCodeUrl)
- `lib/config/constants/app_constants.dart` — deepLinkBaseUrl
- `lib/config/routes/route_names.dart` — Noms des routes
- `lib/config/theme/app_colors.dart` — Tokens couleurs
- `lib/config/theme/app_text_styles.dart` — Tokens typographie
- `lib/config/theme/app_dimensions.dart` — Tokens spacing/dimensions
- `wireframes/wireframe_03_corporate_v2.html` — Wireframe Screen 3
- `userStories/07_publication_partage.md` — User stories US-070 à US-075
- `lib/shared/widgets/cards/bm_card.dart` — Référence API BmCard
- `lib/shared/widgets/feedback/bm_badge.dart` — Référence API BmBadge
- `lib/shared/widgets/cards/bm_reservation_item.dart` — Référence API BmReservationItem

---

## Agent delegation

| Agent | Tasks |
|---|---|
| **design-ui** | Step 4 : Créer BmFillRateBar, BmShareActionButton, BmQrCodeCard. Step 5 : Implémenter SessionDetailScreen et ses 4 sous-widgets (header, services, share, reservations). Step 7 : Mettre à jour SessionPublishedScreen (QR réel, boutons partage). Vérification dark/light mode |
| **flutter-expert** | Step 1 : Dépendance gal. Step 2 : Clés i18n. Step 3 : SharingService (WhatsApp, SMS, downloadQr). Step 6 : Provider réservations. Step 8 : Deep linking (iOS/Android config, GoRouter redirect guard) |

---

## Verification

1. `flutter analyze` — zéro erreurs
2. `flutter gen-l10n` — génération i18n sans erreurs
3. Test manuel : ouvrir SessionDetailScreen depuis la liste des sessions → vérifier affichage complet (en-tête, services, partage, réservations)
4. Test manuel : copier le lien → vérifier toast "Lien copié !" + contenu presse-papier
5. Test manuel : bouton WhatsApp → vérifier ouverture WhatsApp avec message pré-formaté
6. Test manuel : bouton SMS → vérifier ouverture SMS avec lien en corps
7. Test manuel : QR code affiché → vérifier que le scan pointe vers le bon lien
8. Test manuel : télécharger QR → vérifier sauvegarde PNG dans la galerie
9. Test manuel : SessionPublishedScreen → vérifier QR réel + boutons WhatsApp/SMS fonctionnels
10. Test dark mode : vérifier que le bloc QR reste blanc, que les boutons de partage s'adaptent
11. Test i18n : basculer FR → EN → vérifier tous les textes traduits

---

## Recommended execution order

```
Step 1 (dépendance gal)
  ↓
Step 2 (i18n) ──────────────────┐
  ↓                              │
Step 3 (SharingService)          │  Parallélisable
  ↓                              │
Step 4 (3 composants Bm*)  ◄────┘
  ↓
Step 6 (provider réservations)
  ↓
Step 5 (SessionDetailScreen + sous-widgets)
  ↓
Step 7 (MAJ SessionPublishedScreen)
  ↓
Step 8 (deep linking)
  ↓
Step 9 (vérification)
```

**Dépendances :**
- Steps 1-4 et 6 sont des prérequis pour Step 5 (l'écran utilise les composants, le service, les providers et les clés i18n)
- Steps 2-3 peuvent être parallélisés
- Step 4 (composants) peut être parallélisé avec Step 3 (service)
- Step 7 dépend de Steps 3 et 4 (service + QR component)
- Step 8 (deep linking) est indépendant mais recommandé après Step 5 pour tester le flux complet
