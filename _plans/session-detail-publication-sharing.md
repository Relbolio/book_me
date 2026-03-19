# Implementation Plan — Session Detail, Publication & Sharing (v3 — Deep Link Aware)

**Spec source:** `_specs/session-detail-publication-sharing.md`
**User stories:** US-070, US-071, US-072, US-073, US-074, US-075
**Branch:** `claude/feature/session-detail-publication-sharing`

---

## Context

Cette feature implémente l'écran de détail d'une session publiée (Screen 3 — Wireframe 03) et complète les fonctionnalités de partage. **Évolution v2** : l'écran tient compte des 9 secteurs d'activité via `SectorConfig` pour adapter l'affichage (labels, prix, metadata, planning). **Évolution v3** : le deep linking inclut un routage intelligent contextuel avec 4 branches conditionnelles (non connecté, créateur owner, booker/dual, créateur non-owner) et un mécanisme de redirect post-login.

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
| Reservation model | OK | `data/Datamodel/models/reservation.dart` |
| SectorConfig system (9 configs) | OK | `data/Datamodel/sector_config/` |
| SectorConfigRegistry | OK | `data/Datamodel/sector_config/sector_config_registry.dart` |
| Route `/creator/session/:id` | OK | `config/routes/app_router.dart` |
| Route `/booker/session/:id` | OK (SessionPageScreen) | `config/routes/app_router.dart` |
| RouteNames.sessionDetail | OK | `config/routes/route_names.dart` |
| RouteNames.sessionPage | OK (booker) | `config/routes/route_names.dart` |
| AppConstants.deepLinkBaseUrl | OK | `config/constants/app_constants.dart` |
| ShareOptionsWidget | Stub vide | `features/creator/presentation/widgets/share_options_widget.dart` |
| SessionFirestoreService.getByUniqueUrl() | OK | `services/firestore/session_firestore_service.dart` |
| ReservationFirestoreService.watchBySession() | OK | `services/firestore/reservation_firestore_service.dart` |
| UserRole enum (creator/booker/dual) | OK | `data/Datamodel/enums/user_role.dart` |
| Auth providers (authState, currentUserProfile) | OK | `features/auth/providers/auth_provider.dart` |
| GoRouter redirect (auth-based) | OK, pas de deep link | `config/routes/app_router.dart` |
| BmCard, BmBadge, BmSectionHeader, etc. | OK | `shared/widgets/` |
| BmFillRateBar | À créer | `shared/widgets/feedback/bm_fill_rate_bar.dart` |
| BmShareActionButton | À créer | `shared/widgets/buttons/bm_share_action_button.dart` |
| BmQrCodeCard | À créer | `shared/widgets/media/bm_qr_code_card.dart` |
| qr_flutter, url_launcher, share_plus | OK | `pubspec.yaml` |
| gal (QR download) | Manquant | `pubspec.yaml` |
| i18n keys | Partiellement OK | `l10n/app_fr.arb`, `l10n/app_en.arb` |
| apple-app-site-association | Manquant | `ios/.well-known/` |
| assetlinks.json | Manquant | `android/app/src/main/assets/.well-known/` |
| Runner.entitlements | Manquant | `ios/Runner/` |
| AndroidManifest intent filters | Manquants | `android/app/src/main/AndroidManifest.xml` |
| Deep link resolver | Manquant | À créer |
| Redirect post-login mechanism | Manquant | À créer |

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
- [ ] Ajouter les clés pour le deep link / role switching :
  - `viewSession` : "Voir la session" / "View session"
  - `switchToBookerMode` : "Passer en mode réservant" / "Switch to booking mode"
  - `switchToBookerDesc` : "Pour réserver cette session, activez le mode réservant" / "To book this session, enable booking mode"
  - `roleUpgradeSuccess` : "Mode réservant activé !" / "Booking mode enabled!"
- [ ] Exécuter `flutter gen-l10n`

---

### Step 3 — Compléter SharingService (WhatsApp + SMS + QR download)

- [ ] Ajouter `import 'package:url_launcher/url_launcher.dart';` dans `sharing_service.dart`
- [ ] Implémenter `shareViaWhatsApp()` :
  - Le message est déjà construit et encodé (ligne 30-32)
  - Décommenter et compléter : `await launchUrl(Uri.parse('https://wa.me/?text=$message'))`
  - Ajouter un fallback si `canLaunchUrl()` retourne false (utiliser `shareLink()` natif)
- [ ] Implémenter `shareViaSMS()` :
  - Supprimer le paramètre `phoneNumber` (le user choisit le destinataire)
  - Construire le corps du SMS avec le lien : `final body = Uri.encodeComponent('Réservez "$sessionName" sur BookMe : $url');`
  - Ouvrir `sms:?body=$body` via `launchUrl()`
- [ ] Ajouter une méthode `downloadQrCode()` pour sauvegarder le QR en PNG via `gal`
  - Paramètres : `RenderRepaintBoundary boundary` (capture du widget QR)
  - Convertir en image PNG via `boundary.toImage()` + `image.toByteData(format: ImageByteFormat.png)`
  - Sauvegarder via `Gal.putImageBytes(pngBytes)`
  - Retourner un `bool` de succès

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

- [ ] Ajouter un provider `sessionReservationsProvider` dans `creator_sessions_provider.dart`
  - `StreamProvider.family<List<Reservation>, String>` par sessionId
  - Utiliser `ReservationFirestoreService.watchBySession(sessionId)` (déjà disponible)
  - Limiter à 5 résultats côté client (ou ajouter un paramètre limit au service)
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

### Step 9 — Configuration Deep Linking — Fichiers iOS + Android

Cette étape configure uniquement les fichiers natifs nécessaires au deep linking. La logique de routage est dans le Step 10.

#### 9a — Fichiers Android App Links

- [ ] Créer le répertoire `android/app/src/main/assets/.well-known/`
- [ ] Créer `assetlinks.json` :
  ```json
  [{
    "relation": ["delegate_permission/common.handle_all_urls"],
    "target": {
      "namespace": "android_app",
      "package_name": "com.bookme.app",
      "sha256_cert_fingerprints": ["TO_FILL_WITH_REAL_SHA256"]
    }
  }]
  ```
- [ ] Mettre à jour `AndroidManifest.xml` — ajouter un `<intent-filter>` à la `<activity>` principale :
  ```xml
  <intent-filter android:autoVerify="true">
    <action android:name="android.intent.action.VIEW" />
    <category android:name="android.intent.category.DEFAULT" />
    <category android:name="android.intent.category.BROWSABLE" />
    <data android:scheme="https" android:host="bookme.app" android:pathPrefix="/s/" />
  </intent-filter>
  ```

#### 9b — Fichiers iOS Universal Links

- [ ] Créer `apple-app-site-association` dans `ios/.well-known/` :
  ```json
  {
    "applinks": {
      "apps": [],
      "details": [{
        "appID": "TEAM_ID.com.bookme.app",
        "paths": ["/s/*"]
      }]
    }
  }
  ```
- [ ] Créer `ios/Runner/Runner.entitlements` avec le domain `applinks:bookme.app`
- [ ] Mettre à jour `Info.plist` pour ajouter `NSPhotoLibraryAddUsageDescription` (pour gal)
- [ ] Mettre à jour `ios/Runner.xcodeproj` pour référencer l'entitlements file (note : à faire manuellement dans Xcode)

---

### Step 10 — Logique de routage intelligent des deep links

Cette étape implémente le routage contextuel quand un deep link `bookme.app/s/{sessionId}` est ouvert. C'est le cœur du US-075.

#### 10a — Créer le provider de résolution de deep link

- [ ] Créer `features/creator/providers/deep_link_resolver_provider.dart` (~60 lignes)
  - `deepLinkResolverProvider` : `FutureProvider.family<String, String>` prenant un `sessionId`
  - **Logique de résolution** (dans cet ordre) :
    1. Lire `currentUserProfileProvider` → si null (non connecté), retourner `RouteNames.login`
    2. Lire `sessionDetailProvider(sessionId)` → charger la session depuis Firestore
    3. Si `session == null` → retourner une route d'erreur (session introuvable)
    4. Si `session.creatorId == currentUser.uid` → retourner `'${RouteNames.sessionDetail}/$sessionId'` (vue créateur)
    5. Si `currentUser.role == UserRole.booker || currentUser.role == UserRole.dual` → retourner `'${RouteNames.sessionPage}/$sessionId'` (vue réservant)
    6. Si `currentUser.role == UserRole.creator` (non-owner) → retourner `'/deep-link/upgrade/$sessionId'` (vue upgrade role)
  - Ce provider est stateless et peut être appelé depuis le router redirect

#### 10b — Ajouter le mécanisme redirect_after_login

- [ ] Créer `core/providers/pending_deep_link_provider.dart` (~20 lignes)
  - `pendingDeepLinkProvider` : `StateProvider<String?>` — stocke le sessionId du deep link en attente
  - Quand un deep link arrive et l'utilisateur n'est pas connecté, le sessionId est sauvegardé ici
  - Après un login réussi, le router vérifie ce provider et reprend la résolution

#### 10c — Ajouter la route deep link dans GoRouter

- [ ] Ajouter une route top-level `/s/:sessionId` dans `app_router.dart` :
  ```dart
  GoRoute(
    path: '/s/:sessionId',
    redirect: (context, state) async {
      final sessionId = state.pathParameters['sessionId']!;
      // Utiliser le deep link resolver pour déterminer la destination
    },
  ),
  ```
  - **Note** : GoRouter ne supporte pas les redirects async dans la version actuelle. On utilisera plutôt un **écran intermédiaire** `DeepLinkResolverScreen` qui fait la résolution et navigue

- [ ] Créer `features/creator/presentation/screens/deep_link_resolver_screen.dart` (~50 lignes)
  - `ConsumerStatefulWidget` qui :
    1. Affiche un loader centré (spinner + "Chargement...")
    2. En `initState()`, lance la résolution via `deepLinkResolverProvider`
    3. Quand le résultat arrive, navigue avec `context.go(targetRoute)`
    4. Si non connecté : sauvegarde le sessionId dans `pendingDeepLinkProvider` puis `context.go(RouteNames.login)`

#### 10d — Modifier le redirect du router pour reprendre après login

- [ ] Dans `app_router.dart`, dans le bloc redirect **après un login réussi** (là où on redirige vers la home) :
  - Vérifier `ref.read(pendingDeepLinkProvider)` — si non null, naviguer vers `/s/$pendingSessionId` et reset le provider
  - Cela assure la continuité du flux : deep link → login → retour au deep link

#### 10e — Créer l'écran d'upgrade de rôle (créateur non-owner)

- [ ] Créer `features/creator/presentation/screens/role_upgrade_screen.dart` (~70 lignes)
  - `ConsumerWidget` recevant `sessionId` en paramètre
  - Affiche :
    - Le nom de la session (via `sessionDetailProvider`)
    - Un message expliquant qu'il faut activer le mode réservant
    - Un `BmPrimaryButton` "Passer en mode réservant"
  - Au clic sur le CTA :
    1. Mettre à jour le role de l'utilisateur en `UserRole.dual` via `UserFirestoreService`
    2. Recharger `currentUserProfileProvider`
    3. Afficher un toast de succès (`roleUpgradeSuccess`)
    4. Naviguer vers `'${RouteNames.sessionPage}/$sessionId'` (vue réservant)
  - Un `BmGhostButton` "Retour" pour annuler

#### 10f — Ajouter les routes dans GoRouter et RouteNames

- [ ] Ajouter dans `RouteNames` :
  - `static const deepLink = '/s';` // + /:sessionId
  - `static const roleUpgrade = '/deep-link/upgrade';` // + /:sessionId
- [ ] Ajouter dans `app_router.dart` les 2 nouvelles routes :
  ```dart
  // Deep link entry point
  GoRoute(
    path: '${RouteNames.deepLink}/:sessionId',
    builder: (_, state) => DeepLinkResolverScreen(
      sessionId: state.pathParameters['sessionId']!,
    ),
  ),
  // Role upgrade for creator viewing another's session
  GoRoute(
    path: '${RouteNames.roleUpgrade}/:sessionId',
    builder: (_, state) => RoleUpgradeScreen(
      sessionId: state.pathParameters['sessionId']!,
    ),
  ),
  ```

---

### Step 11 — Vérification et polish

- [ ] Vérifier le support dark mode / light mode sur tous les écrans
- [ ] Vérifier que le QR code a un fond blanc forcé en dark mode
- [ ] Vérifier l'internationalisation FR + EN sur tous les textes
- [ ] Vérifier le rendu sectoriel : ouvrir le détail d'une session de chaque secteur et vérifier que les labels, prix, metadata et planning s'adaptent correctement
- [ ] Vérifier le flux deep link : `/s/{sessionId}` → résolution → bonne destination
- [ ] Vérifier le flux non connecté : deep link → login → retour à la session
- [ ] Vérifier le flux creator non-owner : deep link → upgrade screen → passage en dual → vue réservant
- [ ] Exécuter `flutter analyze` — zéro erreurs
- [ ] Test manuel complet des flux de partage (copie, WhatsApp, SMS, QR)

---

### Step 12 — REVUE FINALE D'IMPLÉMENTATION

**Objectif** : Vérifier que 100% du plan a été implémenté et produire un rapport de conformité.

- [ ] **Audit Step-by-Step** : Reprendre chaque step (1–11) et vérifier chaque checkbox
- [ ] **Audit fichiers** : Vérifier que tous les fichiers listés ci-dessous ont été créés/modifiés
- [ ] **Audit fonctionnel** :
  - Tous les user stories (US-070 à US-075) sont couverts
  - Tous les critères d'acceptation sont satisfaits
  - Le rendu sectoriel fonctionne pour les 9 secteurs
  - Les messages de partage contiennent les bonnes infos
  - Le QR code est scannable et pointe vers le bon lien
  - Le deep link résout correctement les 4 cas (non connecté, owner, booker/dual, creator non-owner)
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
| `lib/features/creator/providers/deep_link_resolver_provider.dart` | Provider de résolution contextuelle des deep links |
| `lib/core/providers/pending_deep_link_provider.dart` | StateProvider stockant le deep link en attente post-login |
| `lib/features/creator/presentation/screens/deep_link_resolver_screen.dart` | Écran intermédiaire de résolution deep link (loader + navigation) |
| `lib/features/creator/presentation/screens/role_upgrade_screen.dart` | Écran d'upgrade créateur → dual (CTA + explication) |
| `ios/.well-known/apple-app-site-association` | Configuration Universal Links iOS |
| `android/app/src/main/assets/.well-known/assetlinks.json` | Configuration App Links Android |
| `ios/Runner/Runner.entitlements` | Entitlements iOS pour associated domains |

### Files to modify

| File | Modification |
|---|---|
| `pubspec.yaml` | Ajouter `gal` pour sauvegarde QR en galerie |
| `lib/l10n/app_fr.arb` | Ajouter ~30 clés i18n (génériques + sectorielles + pricing + schedule + deep link) |
| `lib/l10n/app_en.arb` | Ajouter ~30 clés i18n (correspondantes EN) |
| `lib/services/sharing/sharing_service.dart` | Implémenter `shareViaWhatsApp()`, `shareViaSMS()`, ajouter `downloadQrCode()` |
| `lib/features/creator/presentation/screens/session_detail_screen.dart` | Remplacer placeholder par écran complet sector-aware |
| `lib/features/creator/presentation/screens/session_published_screen.dart` | Remplacer QR placeholder, connecter WhatsApp/SMS, ajouter CTA |
| `lib/features/creator/providers/creator_sessions_provider.dart` | Ajouter `sessionReservationsProvider` |
| `lib/shared/widgets/shared_widgets.dart` | Exporter les 3 nouveaux composants |
| `lib/config/routes/app_router.dart` | Ajouter routes `/s/:sessionId` et `/deep-link/upgrade/:sessionId` + modifier redirect post-login |
| `lib/config/routes/route_names.dart` | Ajouter `deepLink` et `roleUpgrade` |
| `android/app/src/main/AndroidManifest.xml` | Ajouter intent filters App Links + permissions gal |
| `ios/Runner/Info.plist` | Ajouter NSPhotoLibraryAddUsageDescription |

### Read-only files (reference)

- `lib/data/Datamodel/models/session.dart` — Modèle Session (creatorId, sector, uniqueUrl, qrCodeUrl)
- `lib/data/Datamodel/models/service.dart` — Modèle Service (sectorData)
- `lib/data/Datamodel/models/reservation.dart` — Modèle Reservation
- `lib/data/Datamodel/enums/user_role.dart` — Enum UserRole (creator, booker, dual)
- `lib/data/Datamodel/sector_config/sector_config.dart` — Interface SectorConfig (ScheduleType, PricingMode)
- `lib/data/Datamodel/sector_config/sector_config_registry.dart` — Registry secteur → config
- `lib/data/Datamodel/sector_config/configs/*.dart` — 9 configurations sectorielles
- `lib/config/constants/app_constants.dart` — deepLinkBaseUrl
- `lib/config/theme/app_colors.dart` — Tokens couleurs
- `lib/config/theme/app_text_styles.dart` — Tokens typographie
- `lib/config/theme/app_dimensions.dart` — Tokens spacing/dimensions
- `lib/services/firestore/session_firestore_service.dart` — getByUniqueUrl(), watchById()
- `lib/services/firestore/reservation_firestore_service.dart` — watchBySession()
- `lib/features/auth/providers/auth_provider.dart` — authStateProvider, currentUserProfileProvider
- `wireframes/wireframe_03_corporate_v2.html` — Wireframe Screen 3
- `userStories/07_publication_partage.md` — User stories US-070 à US-075

---

## Agent delegation

| Agent | Tasks |
|---|---|
| **design-ui** | Step 5 : Créer BmFillRateBar, BmShareActionButton, BmQrCodeCard. Step 7 : Implémenter SessionDetailScreen et ses 4 sous-widgets (header, services, share, reservations). Step 8 : Mettre à jour SessionPublishedScreen. Step 10e : Créer RoleUpgradeScreen (layout). Vérification dark/light mode |
| **flutter-expert** | Step 1 : Dépendance gal + permissions. Step 2 : Clés i18n. Step 3 : SharingService. Step 4 : SectorDisplayHelper. Step 6 : Provider réservations. Step 9 : Fichiers deep linking iOS/Android. Step 10a–d, 10f : Deep link resolver, pending provider, route config, redirect post-login. Step 12 : Revue finale |

---

## Verification

1. `flutter analyze` — zéro erreurs
2. `flutter gen-l10n` — génération i18n sans erreurs
3. Test sectoriel : ouvrir le détail d'une session **Hôtellerie** → vérifier "Chambres réservées", prix "X FCFA/nuit", calendrier continu
4. Test sectoriel : ouvrir le détail d'une session **Médical** → vérifier "Créneaux réservés", prix "X FCFA", consultation type
5. Test sectoriel : ouvrir le détail d'une session **Tourisme** → vérifier "Places réservées", prix "X FCFA/groupe", dates spécifiques, meetingPoint
6. Test sectoriel : ouvrir le détail d'une session **Restauration** → vérifier "Couverts réservés", prix "X FCFA/pers"
7. Test sectoriel : ouvrir le détail d'une session **Services Domicile** → vérifier "Interventions réservées", "Sur devis"
8. Test partage : copier le lien → vérifier toast + contenu presse-papier
9. Test partage : bouton WhatsApp → vérifier ouverture avec message pré-formaté
10. Test partage : bouton SMS → vérifier ouverture SMS avec lien
11. Test QR : QR code affiché → scanner → vérifier bon lien
12. Test QR : télécharger QR → vérifier PNG dans galerie
13. Test dark mode : QR reste blanc, boutons de partage s'adaptent
14. Test i18n : basculer FR → EN → vérifier tous les textes
15. **Test deep link — créateur owner** : ouvrir `bookme.app/s/{ownSessionId}` → atterrir sur `/creator/session/:id`
16. **Test deep link — booker** : ouvrir `bookme.app/s/{sessionId}` avec un compte booker → atterrir sur `/booker/session/:id`
17. **Test deep link — non connecté** : ouvrir `bookme.app/s/{sessionId}` déconnecté → login → après login, atterrir sur la bonne vue selon le rôle
18. **Test deep link — créateur non-owner** : ouvrir `bookme.app/s/{otherSessionId}` avec un compte créateur → voir l'écran d'upgrade → cliquer "Passer en mode réservant" → rôle passe à dual → atterrir sur la vue réservant

---

## Recommended execution order

```
Step 1 (dépendance gal + permissions)
  ↓
Step 2 (i18n — génériques + sectorielles + deep link)  ─┐
  ↓                                                       │  Parallélisable
Step 3 (SharingService)                                   │
  ↓                                                       │
Step 4 (SectorDisplayHelper)                         ◄────┘
  ↓
Step 5 (3 composants Bm*) ──── peut être parallélisé avec Step 4+6
  ↓
Step 6 (provider réservations)
  ↓
Step 7 (SessionDetailScreen + sous-widgets sector-aware)
  ↓
Step 8 (MAJ SessionPublishedScreen)
  ↓
Step 9 (fichiers deep linking iOS/Android) ──── peut être parallélisé avec Steps 7-8
  ↓
Step 10 (logique de routage intelligent deep links)
  ↓
Step 11 (vérification + polish)
  ↓
Step 12 (REVUE FINALE — rapport de conformité)
```

**Dépendances** :
- Steps 1–4 et 6 sont des prérequis pour Step 7
- Step 4 (SectorDisplayHelper) est critique : il centralise la logique sectorielle utilisée par Steps 7 et 8
- Steps 2–4 peuvent être parallélisés
- Step 5 (composants Bm*) peut être parallélisé avec Steps 3–4
- Step 7 dépend de Steps 4, 5 et 6
- Step 8 dépend de Steps 3 et 5
- Step 9 (fichiers natifs) est indépendant et peut être parallélisé avec Steps 7–8
- Step 10 (routing logic) dépend de Step 9 (routes) et peut être fait en parallèle partiel avec Steps 7–8
- Step 10a (deep_link_resolver_provider) doit être fait avant 10c–10f
- Step 10e (RoleUpgradeScreen) peut être parallélisé avec 10a–10d
- Step 12 doit être le dernier step, après vérification Step 11
