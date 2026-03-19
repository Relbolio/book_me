# Session Detail, Publication and Sharing

## Status: Draft

## Context

Feature de Phase 2 — Createur Core, priorite P0. Ce spec couvre les user stories US-070 a US-075 (`userStories/07_publication_partage.md`) : generation de lien unique, copie dans le presse-papier, partage WhatsApp/SMS, QR code, et deep linking.

L'objectif est d'implementer l'ecran de detail d'une session publiee (Screen 3 du Wireframe 03 — "Detail session + Partage") et de completer les fonctionnalites de partage deja amorcees dans l'ecran de confirmation post-publication.

**Etat actuel du code** :

- `SessionDetailScreen` existe comme placeholder (TODO `Text('Detail Session')`) — `book_me/lib/features/creator/presentation/screens/session_detail_screen.dart`
- `SessionPublishedScreen` existe et fonctionne — affiche le succes, le lien (cliquable pour copier), un placeholder QR, et 3 boutons de partage (copier fonctionne, WhatsApp et SMS sont TODO) — `book_me/lib/features/creator/presentation/screens/session_published_screen.dart`
- `SharingService` existe avec `getSessionUrl()` et `shareLink()` implementes. `shareViaWhatsApp()` et `shareViaSMS()` sont TODO — `book_me/lib/services/sharing/sharing_service.dart`
- Le `SessionController.createSessionComplete()` genere deja le `uniqueUrl` au format `https://bookme.app/s/{sessionId}` et sauvegarde en Firestore — `book_me/lib/features/creator/providers/creator_sessions_provider.dart`
- La route `/creator/session/:id` est definie dans `app_router.dart` et pointe vers `SessionDetailScreen`
- Le modele `Session` a deja les champs `uniqueUrl` et `qrCodeUrl` — `book_me/lib/data/Datamodel/models/session.dart`
- `AppConstants.deepLinkBaseUrl` = `https://bookme.app/s/` — `book_me/lib/config/constants/app_constants.dart`

**Prerequis** : Le createur a publie au moins une session. Le flux de creation de session (US-050 a US-068) est implemente et fonctionnel. La session a le status `published` et un `uniqueUrl` genere.

## User Stories

### US-070 : Generation du lien unique de session

**En tant que** createur
**Je veux** qu'un lien unique soit genere automatiquement a la publication de ma session
**Afin de** pouvoir partager ma session facilement

#### Criteres d'acceptation

- CA1 : Un lien unique est genere automatiquement a la publication de la session
- CA2 : Le lien est permanent : la modification de la session ne change pas l'URL
- CA3 : Le lien est affiche sur l'ecran de detail de la session
- CA4 : Le lien est au format court et lisible (ex: bookme.app/s/abc123)

### US-071 : Copier le lien dans le presse-papier

**En tant que** createur
**Je veux** copier le lien de ma session en un clic
**Afin de** le coller ou le partager facilement

#### Criteres d'acceptation

- CA1 : Un bouton "Copier le lien" est disponible sur la page detail session
- CA2 : Au clic, le lien est copie dans le presse-papier
- CA3 : Un feedback visuel confirme la copie (toast "Lien copie !")

### US-072 : Partage via WhatsApp

**En tant que** createur
**Je veux** partager ma session directement sur WhatsApp
**Afin de** atteindre mes clients via le canal le plus utilise

#### Criteres d'acceptation

- CA1 : Un bouton "WhatsApp" est disponible sur la page detail session
- CA2 : Au clic, WhatsApp s'ouvre avec un message pre-formate contenant le lien et une description courte
- CA3 : Le message inclut : nom de la session, description courte, lien

### US-073 : Partage via SMS

**En tant que** createur
**Je veux** partager ma session par SMS
**Afin de** atteindre les clients qui n'utilisent pas WhatsApp

#### Criteres d'acceptation

- CA1 : Un bouton "SMS" est disponible sur la page detail session
- CA2 : Au clic, l'application SMS native s'ouvre avec un message pre-rempli contenant le lien
- CA3 : Le createur peut choisir le(s) destinataire(s)

### US-074 : Generation et affichage du QR code

**En tant que** createur
**Je veux** generer un QR code pour ma session
**Afin de** le partager physiquement (flyers, vitrine, carte de visite)

#### Criteres d'acceptation

- CA1 : Un QR code est genere automatiquement a la publication de la session
- CA2 : Le QR code est affiche sur l'ecran de detail session
- CA3 : Le QR code peut etre telecharge en format image (PNG)
- CA4 : Le QR code pointe vers le lien unique de la session
- CA5 : Le QR code inclut le logo BookMe au centre (branding)

### US-075 : Deep linking (ouverture app ou web)

**En tant que** reservant
**Je veux** que le lien partage ouvre l'app si elle est installee, sinon la page web
**Afin de** acceder a la session de la maniere la plus fluide possible

#### Criteres d'acceptation

- CA1 : Sur iOS, les Universal Links sont configures pour ouvrir l'app BookMe
- CA2 : Sur Android, les App Links sont configures pour ouvrir l'app BookMe
- CA3 : Si l'app est installee, le lien ouvre directement la page de la session dans l'app
- CA4 : Si l'app n'est pas installee, le lien redirige vers la page web responsive
- CA5 : La page web responsive affiche les memes informations que l'app

## Requirements

### Functional

#### Ecran de detail session (Screen 3 — Wireframe 03)

- Remplacer le placeholder actuel de `SessionDetailScreen` par l'ecran complet
- L'ecran charge la session depuis Firestore via son `sessionId` (parametre de route)
- Affiche un `CustomScrollView` avec les sections suivantes :
  - **En-tete session** : carte avec bordure bleue gauche contenant le badge de statut (Active/Brouillon), la date de creation, le nom de la session, une grille 3 colonnes (Date / Horaires / Lieu), et une barre de taux de remplissage avec gradient bleu → indigo
  - **Liste des services** : section "Services" avec les services de la session affiches comme items (icone coloree, nom, metadata sectorielle, prix)
  - **Bloc de partage** : section "Partager la session" contenant le champ URL en lecture seule avec bouton "Copier", le QR code centre dans un conteneur blanc 140x140, et une grille 3 colonnes de boutons d'action de partage (Copier le lien, WhatsApp, SMS)
  - **Dernieres reservations** : section "Dernieres reservations" avec les reservations recentes (avatar initiales, nom, info session, chip horaire)

#### Lien unique (US-070)

- Le lien unique est deja genere a la publication (`uniqueUrl` dans le modele `Session`). S'assurer que ce champ est bien affiche dans l'ecran de detail
- Le lien est permanent et ne change jamais meme si la session est modifiee
- Format : `bookme.app/s/{sessionId}` (utilise `AppConstants.deepLinkBaseUrl`)

#### Copier le lien (US-071)

- Bouton "Copier" a cote du champ URL dans le bloc de partage
- Copie le `uniqueUrl` dans le presse-papier via l'API Clipboard du systeme
- Affiche un toast de succes "Lien copie !" via `BmSnackBar(variant: success)`
- Le bouton de copie dans le bloc partage (grille 3 colonnes) a le meme comportement

#### Partage WhatsApp (US-072)

- Completer le TODO dans `SharingService.shareViaWhatsApp()`
- Bouton "WhatsApp" dans la grille de partage de l'ecran de detail
- Au clic, ouvre WhatsApp avec un message pre-formate : nom de session + description courte + lien
- Utiliser `url_launcher` avec le schema `https://wa.me/?text=...` (encode le message)
- Meme implementation dans `SessionPublishedScreen` (remplacer le TODO existant)

#### Partage SMS (US-073)

- Completer le TODO dans `SharingService.shareViaSMS()`
- Bouton "SMS" dans la grille de partage de l'ecran de detail
- Au clic, ouvre l'app SMS native avec le lien en corps du message
- Utiliser `url_launcher` avec le schema `sms:?body=...`
- Meme implementation dans `SessionPublishedScreen` (remplacer le TODO existant)

#### QR code (US-074)

- Generer le QR code cote client a partir du `uniqueUrl` de la session
- Utiliser le package `qr_flutter` (ou equivalent) pour le rendu
- Afficher le QR code dans un conteneur blanc 140x140 centre dans le bloc de partage
- Le QR code inclut le logo BookMe au centre (branding) — superposition d'un petit logo sur le QR
- Bouton "Telecharger" pour sauvegarder le QR en PNG dans la galerie du device
- Le conteneur QR doit rester blanc quel que soit le theme (dark/light) pour garantir la lisibilite du scan

#### Deep linking (US-075)

- Configurer `apple-app-site-association` pour iOS Universal Links
- Configurer `assetlinks.json` pour Android App Links
- Configurer GoRouter pour intercepter les deep links entrants sur le pattern `bookme.app/s/{sessionId}`
- Fallback : si l'app n'est pas installee, le lien redirige vers la page web responsive (hors scope de ce feature — juste configurer les fichiers de base)

#### Routage intelligent des deep links

Le deep link `bookme.app/s/{sessionId}` doit s'adapter au contexte de l'utilisateur connecte. La logique de resolution dans le router (ou un guard/redirect) suit cet ordre :

1. **Utilisateur non connecte** : rediriger vers l'ecran de connexion avec le deep link en parametre de retour (`redirect_after_login`). Apres connexion, reprendre le flux ci-dessous
2. **Createur proprietaire de la session** (`session.creatorId == currentUser.uid`) : naviguer vers la vue createur `/creator/session/:id` (ecran de gestion/partage)
3. **Utilisateur avec role Booker ou Dual** : naviguer vers la vue reservant `/booker/session/:id` (ecran de detail/reservation — implemente dans une feature future)
4. **Createur sans role Booker** (clique sur la session d'un autre createur) : afficher la session en mode lecture seule (vue reservant) avec un bandeau ou bottom sheet proposant "Passer en mode reservant" qui ajoute le role Booker (devenir Dual). Le CTA declenche la mise a jour du role utilisateur (`UserRole.dual`) puis recharge l'ecran avec les fonctionnalites de reservation actives

#### Mise a jour de SessionPublishedScreen

- Remplacer le placeholder QR par le vrai widget QR code
- Connecter les boutons WhatsApp et SMS aux methodes du `SharingService` (supprimer les TODO)
- Ajouter un bouton "Voir la session" qui navigue vers `SessionDetailScreen`

#### Provider Riverpod pour le detail session

- Creer un provider qui charge une session par ID depuis Firestore (stream ou future)
- Charger egalement les services associes (sous-collection)
- Charger les dernieres reservations pour la section "Dernieres reservations"
- Gerer les etats loading/error/data

### Non-functional

- Utiliser le pattern Riverpod existant (providers manuels, pas de codegen)
- Tous les textes internationalises via ARB (FR + EN)
- Support dark mode et light mode
- Pas de logique metier dans les widgets — utiliser les providers
- Max ~100 lignes par fichier — decomposer en sous-widgets
- Le QR code doit etre genere rapidement (pas de latence perceptible)
- Le partage doit fonctionner offline pour la copie du lien (le lien est deja en memoire)

## Design Context

> Design derive du wireframe 03 (Screen 3 — Detail session + Partage) dans `wireframes/wireframe_03_corporate_v2.html` et du design system etabli.

### Layout et Spacing

- Ecran plein avec `CustomScrollView`, padding horizontal 16px (`AppDimensions.screenPadding`). Sections separees par 24px de marge verticale
- Carte en-tete avec `BmCard(borderLeft: AppColors.blue)` et 18px de padding interne. Trois rows separees par des `Divider` : statut, metadata 3 colonnes (`Row` avec `Expanded`), barre de remplissage
- Barre de taux de remplissage : 6px de hauteur, `AppDimensions.radiusFull` coins arrondis, gradient `LinearGradient(colors: [AppColors.blue, Color(0xFF6366F1)])` pour le remplissage, `colors.surfaceElevated` pour la piste
- Bloc de partage dans `BmCard` (sans bordure coloree) : champ URL + bouton "Copier" en `Row(gap: 8px)`, bloc QR 140x140 centre, grille 3 colonnes de boutons d'action avec gap 10px
- Boutons d'action de partage : layout en colonne (icone 22px + label 11px), padding 16px vertical / 8px horizontal, `AppDimensions.radiusSm` (10px) coins arrondis, espaces en tiers egaux

### Couleurs et Typography

| Element | Token |
|---|---|
| Carte en-tete accent | `BmCard(borderLeft: AppColors.blue)` |
| Badge statut | `BmBadge(variant: BmBadgeVariant.green)` pour "Active" |
| Date creation | `AppTextStyles.bodyXs(context)`, `colors.textSecondary` |
| Nom session | `AppTextStyles.h2(context).copyWith(fontSize: 18)` |
| Labels metadata | `AppTextStyles.bodyXs(context)`, `colors.textSecondary` |
| Valeurs metadata | `AppTextStyles.bodySm(context)`, `FontWeight.w600` |
| Taux remplissage label | `AppTextStyles.bodySm + w600` |
| Taux remplissage count | `AppColors.blue + w700` |
| Piste progress bar | `colors.surfaceElevated` |
| Remplissage progress bar | `LinearGradient` bleu → indigo |
| Boutons partage idle | bg `colors.surface`, border `colors.glassBorder`, label `colors.textTertiary`, icone `colors.textTertiary` |
| Boutons partage pressed | border `AppColors.blue`, label `colors.textPrimary` |
| Icone WhatsApp | `Color(0xFF25D366)` (couleur de marque) |
| Icone Copier | `AppColors.blue` |
| QR conteneur | `Color(0xFFFFFFFF)` fond blanc force, `AppDimensions.radiusXs` coins |
| Chip horaire reservation | `colors.blueDim` bg, `AppColors.blue` texte |

### Composants Bm* existants a reutiliser

- `BmCard(borderLeft: AppColors.blue)` — carte en-tete session et carte partage
- `BmBadge(variant: BmBadgeVariant.green)` — badge statut "Active"
- `BmSectionHeader` — titres "Services", "Partager la session", "Dernieres reservations"
- `BmSessionItem` — lignes de services (icone, nom, meta, prix)
- `BmOutlineButton(isSmall: true)` — bouton "Copier" a cote du champ URL
- `BmReservationItem` — lignes de reservations recentes (avatar initiales, nom, info, chip horaire)
- `BmSnackBar(variant: success)` — toast "Lien copie !"
- `BmBottomTabBar` — navigation persistante en bas
- `BmSuccessCircle` — reutilise dans `SessionPublishedScreen`

### Nouveaux composants a creer

- **`BmFillRateBar`** (`shared/widgets/feedback/bm_fill_rate_bar.dart`) — row avec label + compteur bleu + barre de progression 6px avec gradient bleu → indigo. Reutilisable pour tout indicateur de capacite
- **`BmShareActionButton`** (`shared/widgets/buttons/bm_share_action_button.dart`) — tile de partage en colonne : icone 22px + label 11px, fond `colors.surface`, bordure `colors.glassBorder`, `radiusSm`. Etat presse : bordure `AppColors.blue`. Distinct de `BmIconButton` (circulaire) et `BmGhostButton` (horizontal)
- **`BmQrCodeCard`** (`shared/widgets/media/bm_qr_code_card.dart`) — conteneur blanc 140x140 qui encapsule le widget QR (via `qr_flutter`), fond blanc force `Color(0xFFFFFFFF)` quel que soit le theme, label "Code QR" au-dessus, logo BookMe superpose au centre

### Dark / Light Mode

- Le bloc QR doit **toujours** utiliser un fond blanc (`Color(0xFFFFFFFF)`) pour garantir la lisibilite — seule couleur hardcodee autorisee dans cette feature
- Les boutons d'action de partage utilisent `colors.surface` et `colors.glassBorder` — adaptation automatique via le theme
- La barre de progression utilise `colors.surfaceElevated` — adaptation automatique
- L'accent `AppColors.blue` est constant dans les deux modes
- La glassmorphie de `BmCard` est geree en interne (dark mode only)

## Scope

### In scope

- Implementation complete de `SessionDetailScreen` (remplacement du placeholder)
- Affichage du lien unique de session (US-070)
- Copie du lien dans le presse-papier avec feedback toast (US-071)
- Partage WhatsApp avec message pre-formate (US-072)
- Partage SMS avec lien pre-rempli (US-073)
- Generation et affichage du QR code avec branding BookMe (US-074)
- Telechargement du QR code en PNG (US-074)
- Configuration de base des fichiers deep linking iOS/Android (US-075)
- Mise a jour de `SessionPublishedScreen` (remplacement des placeholders QR et partage)
- Completion du `SharingService` (WhatsApp et SMS)
- Provider Riverpod pour le chargement du detail session
- Creation de 3 nouveaux composants partages (`BmFillRateBar`, `BmShareActionButton`, `BmQrCodeCard`)
- Internationalisation de tous les textes (FR + EN)
- Support dark mode et light mode

### Out of scope

- Page de detail session cote reservant (sera dans le feature booker — US-140 a US-143)
- Page web responsive fallback pour le deep linking (US-075 CA5 — sera dans le feature web — US-250)
- Modification d'une session publiee (sera une feature separee)
- Flux de reservation (selection service, creneau, paiement)
- Notifications push liees aux reservations
- Partage via d'autres canaux (email, reseaux sociaux)
- Tests unitaires et d'integration
- Configuration Firebase Hosting pour servir les fichiers deep linking

## Success Metrics

- L'ecran de detail session charge et affiche toutes les informations de la session (en-tete, services, partage, reservations recentes) depuis Firestore
- Le badge de statut affiche correctement "Active" pour une session publiee
- La barre de taux de remplissage affiche le ratio reservations/capacite avec le gradient bleu → indigo
- Le lien unique est affiche dans le champ URL en lecture seule dans le bloc de partage
- Le bouton "Copier" copie le lien dans le presse-papier et affiche le toast "Lien copie !"
- Le bouton "WhatsApp" ouvre WhatsApp avec un message contenant le nom de la session et le lien
- Le bouton "SMS" ouvre l'app SMS native avec le lien en corps du message
- Le QR code est genere et affiche dans un conteneur blanc 140x140 avec le logo BookMe au centre
- Le bouton "Telecharger" sauvegarde le QR en PNG dans la galerie du device
- `SessionPublishedScreen` affiche le vrai QR code et les boutons WhatsApp/SMS sont fonctionnels
- L'ecran fonctionne correctement en dark mode et light mode
- Tous les textes sont internationalises (FR + EN)
- Les fichiers `apple-app-site-association` et `assetlinks.json` sont presents dans le projet
