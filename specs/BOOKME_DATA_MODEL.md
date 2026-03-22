# BookMe — Documentation du Modele de Donnees

> Ce document decrit l'ensemble du modele de donnees de BookMe : collections Firestore, modeles Dart (Freezed), enumerations, configurations sectorielles, et les relations entre entites. Il sert de reference pour comprendre la structure des donnees, faciliter les evolutions et preparer d'eventuelles migrations.

**Derniere mise a jour :** 2026-03-19
**Source :** `book_me/lib/data/Datamodel/`

---

## Table des matieres

1. [Vue d'ensemble](#vue-densemble)
2. [Architecture Firestore](#architecture-firestore)
3. [Modeles (Entites)](#modeles-entites)
4. [Enumerations](#enumerations)
5. [Configuration sectorielle](#configuration-sectorielle)
6. [Relations entre entites](#relations-entre-entites)
7. [Flux de donnees principaux](#flux-de-donnees-principaux)
8. [Conventions et patterns techniques](#conventions-et-patterns-techniques)
9. [Considerations pour evolutions futures](#considerations-pour-evolutions-futures)

---

## Vue d'ensemble

BookMe utilise **Firebase Firestore** comme base de donnees NoSQL. Le modele de donnees est structure en :

- **8 collections racines** : users, sessions, reservations, payments, payouts, reviews, favorites, notifications
- **7 sous-collections** : creatorProfile, services, weeklySchedules, timeSlots, unavailabilities, reservationServices, reservationSectorData
- **15 modeles Freezed** immutables avec serialisation JSON
- **19 enumerations** pour typer les statuts, roles, secteurs, etc.
- **9 configurations sectorielles** definissant le comportement metier par secteur d'activite

### Statistiques

| Element | Nombre |
|---------|--------|
| Collections Firestore racines | 8 |
| Sous-collections | 7 |
| Modeles Freezed | 15 + 1 (PlatformConfig) |
| Enumerations | 19 |
| Configurations sectorielles | 9 |
| Champs total (tous modeles) | ~130 |

---

## Architecture Firestore

### Collections racines

```
firestore/
├── users/                          Comptes utilisateurs
│   └── {userId}/
│       └── creatorProfile/         Profil business du createur
├── sessions/                       Sessions de reservation
│   └── {sessionId}/
│       ├── services/               Services proposes dans la session
│       ├── weeklySchedules/        Horaires hebdomadaires recurrents
│       ├── timeSlots/              Creneaux individuels reservables
│       └── unavailabilities/       Periodes d'indisponibilite
├── reservations/                   Reservations des clients
│   └── {reservationId}/
│       ├── services/               Services inclus dans la reservation
│       └── sectorData/             Donnees sectorielles specifiques
├── payments/                       Transactions de paiement
├── payouts/                        Retraits des createurs
├── reviews/                        Avis et notations
├── favorites/                      Sessions mises en favoris
├── notifications/                  Notifications in-app
└── platformConfig/                 Configuration globale de la plateforme
```

### Chemins definis dans `FirestorePaths`

| Methode | Chemin |
|---------|--------|
| `users` | `users` |
| `sessions` | `sessions` |
| `reservations` | `reservations` |
| `payments` | `payments` |
| `payouts` | `payouts` |
| `reviews` | `reviews` |
| `favorites` | `favorites` |
| `notifications` | `notifications` |
| `platformConfig` | `platformConfig` |
| `creatorProfile(userId)` | `users/{userId}/creatorProfile` |
| `services(sessionId)` | `sessions/{sessionId}/services` |
| `weeklySchedules(sessionId)` | `sessions/{sessionId}/weeklySchedules` |
| `timeSlots(sessionId)` | `sessions/{sessionId}/timeSlots` |
| `unavailabilities(sessionId)` | `sessions/{sessionId}/unavailabilities` |
| `reservationServices(reservationId)` | `reservations/{reservationId}/services` |
| `sectorData(reservationId)` | `reservations/{reservationId}/sectorData` |

---

## Modeles (Entites)

### 1. User — Compte utilisateur

**Fichier :** `models/user.dart`
**Collection :** `users`
**Role :** Represente tout utilisateur inscrit sur la plateforme (createur, reservant, ou les deux).

| Champ | Type | Defaut | Description |
|-------|------|--------|-------------|
| `id` | `String` | requis | UID Firebase Auth |
| `email` | `String?` | null | Adresse email |
| `phone` | `String?` | null | Numero de telephone |
| `firstName` | `String` | requis | Prenom |
| `lastName` | `String` | requis | Nom de famille |
| `role` | `UserRole` | requis | Role : creator / booker / dual |
| `authProvider` | `AuthProvider` | requis | Methode d'inscription : email / phone / google |
| `profilePhotoUrl` | `String?` | null | URL photo de profil (Firebase Storage) |
| `emailVerified` | `bool` | false | Email verifie via lien |
| `phoneVerified` | `bool` | false | Telephone verifie via SMS |
| `onboardingCompleted` | `bool` | false | Onboarding termine |
| `roleSelected` | `bool` | false | Role choisi apres inscription |
| `fcmToken` | `String?` | null | Token Firebase Cloud Messaging pour les push notifications |
| `createdAt` | `DateTime` | requis | Date de creation du compte |
| `updatedAt` | `DateTime` | requis | Date de derniere modification |

---

### 2. CreatorProfile — Profil business createur

**Fichier :** `models/creator_profile.dart`
**Collection :** `users/{userId}/creatorProfile`
**Role :** Informations metier d'un createur (nom business, secteur, adresse). Un utilisateur avec `role: creator` ou `role: dual` possede un CreatorProfile.

| Champ | Type | Defaut | Description |
|-------|------|--------|-------------|
| `id` | `String` | requis | ID unique du profil |
| `userId` | `String` | requis | Reference vers User.id |
| `businessName` | `String` | requis | Nom commercial |
| `businessDescription` | `String?` | null | Description de l'activite (max 300 chars) |
| `businessLogoUrl` | `String?` | null | URL du logo (Firebase Storage) |
| `sector` | `Sector` | requis | Secteur d'activite (1 parmi 9) |
| `physicalAddress` | `String?` | null | Adresse physique du business |
| `defaultVisioLink` | `String?` | null | Lien visio par defaut (Zoom, Meet) |
| `averageRating` | `double` | 0.0 | Note moyenne (1-5 etoiles) |
| `totalReviews` | `int` | 0 | Nombre total d'avis recus |
| `createdAt` | `DateTime` | requis | Date de creation |
| `updatedAt` | `DateTime` | requis | Date de modification |

---

### 3. Session — Session de reservation

**Fichier :** `models/session.dart`
**Collection :** `sessions`
**Role :** Entite centrale de BookMe. Une session represente une offre de service cree par un createur (ex: "Consultations du lundi", "Chambre Deluxe"). Elle contient la configuration complete : secteur, visibilite, creneaux, politique d'annulation, etc.

| Champ | Type | Defaut | Description |
|-------|------|--------|-------------|
| `id` | `String` | requis | ID unique |
| `creatorId` | `String` | requis | Reference vers User.id du createur |
| `name` | `String` | requis | Nom de la session (max 100 chars) |
| `description` | `String?` | null | Description detaillee (max 1000 chars) |
| `coverImageUrl` | `String?` | null | URL image de couverture (Firebase Storage) |
| `sector` | `Sector` | requis | Secteur d'activite |
| `visibility` | `SessionVisibility` | requis | Publique ou privee |
| `status` | `SessionStatus` | requis | Brouillon / publiee / archivee |
| `uniqueUrl` | `String?` | null | URL unique de partage (`bookme.app/s/{id}`) |
| `qrCodeUrl` | `String?` | null | URL du QR code genere |
| `reservationType` | `ReservationType` | requis | Presentiel / en ligne / hybride |
| `capacityPerSlot` | `int` | 1 | Places par creneau (1=individuel, N=collectif) |
| `confirmationMode` | `ConfirmationMode` | requis | Instantanee ou manuelle |
| `cancellationPolicyHours` | `int` | 24 | Delai d'annulation en heures |
| `isRecurrent` | `bool` | false | Session recurrente |
| `recurrencePattern` | `String?` | null | Pattern de recurrence (ex: "weekly_4w") |
| `latitude` | `double?` | null | Latitude GPS de la session (pour "A proximite") |
| `longitude` | `double?` | null | Longitude GPS de la session (pour "A proximite") |
| `createdAt` | `DateTime` | requis | Date de creation |
| `publishedAt` | `DateTime?` | null | Date de premiere publication |
| `updatedAt` | `DateTime` | requis | Date de modification |

---

### 4. Service — Service propose

**Fichier :** `models/service.dart`
**Collection :** `sessions/{sessionId}/services`
**Role :** Un service individuel dans une session (ex: "Coupe homme", "Chambre Standard", "Consultation generaliste"). Les champs generiques (nom, description) sont completes par des donnees sectorielles dynamiques dans `sectorData`.

| Champ | Type | Defaut | Description |
|-------|------|--------|-------------|
| `id` | `String` | requis | ID unique |
| `sessionId` | `String` | requis | Reference vers Session.id parent |
| `name` | `String` | requis | Nom du service |
| `description` | `String?` | null | Description |
| `durationMinutes` | `int?` | null | Duree en minutes (deplace vers sectorData) |
| `priceInFCFA` | `int?` | null | Prix en FCFA (deplace vers sectorData) |
| `displayOrder` | `int` | 0 | Ordre d'affichage dans la liste |
| `isActive` | `bool` | true | Service actif/inactif |
| `sectorData` | `Map<String, dynamic>?` | null | Donnees sectorielles (tarif nuitee, type consultation, etc.) |
| `createdAt` | `DateTime` | requis | Date de creation |
| `updatedAt` | `DateTime` | requis | Date de modification |

**Note :** `durationMinutes` et `priceInFCFA` sont conserves comme champs optionnels pour la retrocompatibilite. Pour les nouvelles sessions, la duree et le prix sont dans `sectorData` avec la bonne semantique sectorielle (nuitee, par personne, forfait, etc.).

---

### 5. WeeklySchedule — Horaire hebdomadaire

**Fichier :** `models/weekly_schedule.dart`
**Collection :** `sessions/{sessionId}/weeklySchedules`
**Role :** Definit les plages horaires recurrentes par jour de semaine pour une session.

| Champ | Type | Defaut | Description |
|-------|------|--------|-------------|
| `id` | `String` | requis | ID unique |
| `sessionId` | `String` | requis | Reference vers Session.id parent |
| `dayOfWeek` | `DayOfWeek` | requis | Jour de la semaine |
| `startTime` | `String` | requis | Heure de debut (format "HH:mm") |
| `endTime` | `String` | requis | Heure de fin (format "HH:mm") |
| `isOpen` | `bool` | true | Jour ouvert/ferme |

---

### 6. TimeSlot — Creneau reservable

**Fichier :** `models/time_slot.dart`
**Collection :** `sessions/{sessionId}/timeSlots`
**Role :** Creneau horaire individuel genere a partir des WeeklySchedules. C'est l'unite de reservation — un reservant reserve un TimeSlot.

| Champ | Type | Defaut | Description |
|-------|------|--------|-------------|
| `id` | `String` | requis | ID unique |
| `sessionId` | `String` | requis | Reference vers Session.id parent |
| `serviceId` | `String?` | null | Reference optionnelle vers un Service specifique |
| `startDateTime` | `DateTime` | requis | Debut du creneau |
| `endDateTime` | `DateTime` | requis | Fin du creneau |
| `capacityTotal` | `int` | requis | Nombre total de places |
| `capacityBooked` | `int` | 0 | Nombre de places reservees |
| `status` | `SlotStatus` | requis | Disponible / complet / bloque / passe |

---

### 7. UnavailabilityPeriod — Periode d'indisponibilite

**Fichier :** `models/unavailability_period.dart`
**Collection :** `sessions/{sessionId}/unavailabilities`
**Role :** Periode de blocage pendant laquelle aucune reservation n'est possible (vacances, fermeture exceptionnelle).

| Champ | Type | Defaut | Description |
|-------|------|--------|-------------|
| `id` | `String` | requis | ID unique |
| `sessionId` | `String` | requis | Reference vers Session.id parent |
| `startDate` | `DateTime` | requis | Date de debut de l'indisponibilite |
| `endDate` | `DateTime` | requis | Date de fin |
| `reason` | `String?` | null | Motif (ex: "Conges annuels") |

---

### 8. Reservation — Reservation

**Fichier :** `models/reservation.dart`
**Collection :** `reservations`
**Role :** Represente une reservation effectuee par un client. Contient les montants financiers (total, commission, net createur), le statut du cycle de vie, et les timestamps de chaque etape.

| Champ | Type | Defaut | Description |
|-------|------|--------|-------------|
| `id` | `String` | requis | ID unique |
| `reference` | `String` | requis | Reference lisible (format "BM-YYYYMMDD-XXXXX") |
| `sessionId` | `String` | requis | Reference vers Session.id |
| `reservantId` | `String` | requis | Reference vers User.id du reservant |
| `creatorId` | `String` | requis | Reference vers User.id du createur |
| `slotId` | `String` | requis | Reference vers TimeSlot.id |
| `status` | `ReservationStatus` | requis | Pending / confirmed / refused / cancelled / completed |
| `totalAmount` | `int` | requis | Montant total en FCFA |
| `commissionAmount` | `int` | requis | Commission BookMe (8%) |
| `creatorNetAmount` | `int` | requis | Montant net createur |
| `confirmationMode` | `ConfirmationMode` | requis | Mode de confirmation utilise |
| `notes` | `String?` | null | Notes du reservant |
| `cancellationDeadline` | `DateTime?` | null | Date limite d'annulation |
| `cancelledBy` | `CancelledBy?` | null | Qui a annule (creator / reservant) |
| `cancellationReason` | `String?` | null | Motif d'annulation |
| `createdAt` | `DateTime` | requis | Date de creation |
| `confirmedAt` | `DateTime?` | null | Date de confirmation |
| `cancelledAt` | `DateTime?` | null | Date d'annulation |
| `completedAt` | `DateTime?` | null | Date de completion |

---

### 9. ReservationService — Service dans une reservation

**Fichier :** `models/reservation_service.dart`
**Collection :** `reservations/{reservationId}/services`
**Role :** Table de liaison entre une reservation et les services reserves (relation N:N).

| Champ | Type | Description |
|-------|------|-------------|
| `reservationId` | `String` | Reference vers Reservation.id |
| `serviceId` | `String` | Reference vers Service.id |

---

### 10. ReservationSectorData — Donnees sectorielles de reservation

**Fichier :** `models/reservation_sector_data.dart`
**Collection :** `reservations/{reservationId}/sectorData`
**Role :** Informations specifiques au secteur collectees lors de la reservation (notes medicales, adresse d'intervention, nombre de convives, etc.).

| Champ | Type | Description |
|-------|------|-------------|
| `reservationId` | `String` | Reference vers Reservation.id |
| `medicalNotes` | `String?` | Notes medicales (secteur Medical) |
| `consultationSubject` | `String?` | Sujet de consultation (secteur Conseil) |
| `interventionAddress` | `String?` | Adresse d'intervention (secteur Services Domicile) |
| `needDescription` | `String?` | Description du besoin (secteur Services Domicile) |
| `numberOfGuests` | `int?` | Nombre de convives (secteur Restauration) |
| `numberOfParticipants` | `int?` | Nombre de participants (secteur Tourisme) |
| `arrivalDate` | `DateTime?` | Date d'arrivee (secteur Hotellerie) |
| `departureDate` | `DateTime?` | Date de depart (secteur Hotellerie) |

---

### 11. Payment — Transaction de paiement

**Fichier :** `models/payment.dart`
**Collection :** `payments`
**Role :** Enregistre chaque transaction de paiement. Liee a une reservation. Supporte Mobile Money et carte bancaire.

| Champ | Type | Defaut | Description |
|-------|------|--------|-------------|
| `id` | `String` | requis | ID unique |
| `reservationId` | `String` | requis | Reference vers Reservation.id |
| `reservantId` | `String` | requis | Reference vers User.id du payeur |
| `amount` | `int` | requis | Montant total FCFA |
| `commissionAmount` | `int` | requis | Commission BookMe |
| `creatorNetAmount` | `int` | requis | Net createur |
| `currency` | `String` | 'FCFA' | Devise |
| `paymentMethod` | `PaymentMethod` | requis | Mobile Money ou carte |
| `mobileMoneyOperator` | `MobileMoneyOperator?` | null | Orange / MTN / Wave |
| `status` | `PaymentStatus` | requis | Pending / completed / failed / refunded |
| `pspReference` | `String?` | null | Reference du prestataire de paiement |
| `createdAt` | `DateTime` | requis | Date d'initiation |
| `completedAt` | `DateTime?` | null | Date de completion |
| `refundAmount` | `int?` | null | Montant rembourse |
| `refundStatus` | `PaymentStatus?` | null | Statut du remboursement |
| `refundedAt` | `DateTime?` | null | Date du remboursement |

---

### 12. Payout — Retrait createur

**Fichier :** `models/payout.dart`
**Collection :** `payouts`
**Role :** Represente un retrait de gains demande par un createur. Le montant net tient compte de la commission payout (1.5%).

| Champ | Type | Defaut | Description |
|-------|------|--------|-------------|
| `id` | `String` | requis | ID unique |
| `creatorId` | `String` | requis | Reference vers User.id |
| `amount` | `int` | requis | Montant brut FCFA |
| `feeAmount` | `int` | requis | Frais de retrait (1.5%) |
| `netAmount` | `int` | requis | Montant net envoye |
| `method` | `PayoutMethod` | requis | Orange / MTN / Wave / Virement |
| `destination` | `String` | requis | Numero de telephone ou IBAN |
| `status` | `PayoutStatus` | requis | Pending / processing / completed / failed |
| `requestedAt` | `DateTime` | requis | Date de la demande |
| `completedAt` | `DateTime?` | null | Date d'envoi |
| `failureReason` | `String?` | null | Motif d'echec |

---

### 13. Review — Avis et notation

**Fichier :** `models/review.dart`
**Collection :** `reviews`
**Role :** Avis laisse par un reservant apres une prestation completee. Un seul avis par reservation.

| Champ | Type | Description |
|-------|------|-------------|
| `id` | `String` | ID unique |
| `reservationId` | `String` | Reference vers Reservation.id (contrainte unique) |
| `reviewerId` | `String` | Reference vers User.id du reservant |
| `creatorId` | `String` | Reference vers User.id du createur |
| `sessionId` | `String` | Reference vers Session.id |
| `rating` | `int` | Note de 1 a 5 etoiles |
| `comment` | `String?` | Commentaire (max 500 chars) |
| `createdAt` | `DateTime` | Date de creation |

---

### 14. Favorite — Session en favoris

**Fichier :** `models/favorite.dart`
**Collection :** `favorites`
**Role :** Permet a un reservant de sauvegarder des sessions pour les retrouver facilement.

| Champ | Type | Description |
|-------|------|-------------|
| `id` | `String` | ID unique |
| `reservantId` | `String` | Reference vers User.id (contrainte unique avec sessionId) |
| `sessionId` | `String` | Reference vers Session.id |
| `createdAt` | `DateTime` | Date d'ajout |

---

### 15. AppNotification — Notification in-app

**Fichier :** `models/app_notification.dart`
**Collection :** `notifications`
**Role :** Notification interne a l'application (nouvelle reservation, rappel, annulation, etc.). Peut etre liee a une entite specifique (reservation, session).

| Champ | Type | Defaut | Description |
|-------|------|--------|-------------|
| `id` | `String` | requis | ID unique |
| `userId` | `String` | requis | Destinataire (Reference vers User.id) |
| `type` | `NotificationType` | requis | Categorie de notification |
| `title` | `String` | requis | Titre affiche |
| `body` | `String` | requis | Contenu du message |
| `relatedEntityId` | `String?` | null | ID de l'entite liee |
| `relatedEntityType` | `String?` | null | Type de l'entite liee (session, reservation, etc.) |
| `isRead` | `bool` | false | Lu / non lu |
| `sentAt` | `DateTime` | requis | Date d'envoi |
| `readAt` | `DateTime?` | null | Date de lecture |

---

### 16. PlatformConfig — Configuration plateforme

**Fichier :** `models/platform_config.dart`
**Collection :** `platformConfig`
**Role :** Configuration cle-valeur pour les parametres globaux de la plateforme (taux de commission, limites, feature flags).

| Champ | Type | Description |
|-------|------|-------------|
| `key` | `String` | Cle de configuration (cle primaire) |
| `value` | `String` | Valeur |
| `description` | `String?` | Documentation de la cle |

---

## Enumerations

### Authentification et roles

| Enum | Valeurs | Usage |
|------|---------|-------|
| `AuthProvider` | email, phone, google | Methode d'inscription |
| `UserRole` | creator, booker, dual | Role utilisateur |

### Statuts de session

| Enum | Valeurs | Usage |
|------|---------|-------|
| `SessionStatus` | draft, published, archived | Cycle de vie d'une session |
| `SessionVisibility` | public_, private_ | Visibilite dans la recherche |
| `SlotStatus` | available, full, blocked, passed | Disponibilite d'un creneau |

### Reservation et paiement

| Enum | Valeurs | Usage |
|------|---------|-------|
| `ReservationStatus` | pending, confirmed, refused, cancelled, completed | Cycle de vie reservation |
| `ReservationType` | presentiel, enLigne, hybride | Format de la prestation |
| `ConfirmationMode` | instant, manual | Mode de validation |
| `CancelledBy` | creator, reservant | Initiateur de l'annulation |
| `PaymentStatus` | pending, completed, failed, refunded | Statut du paiement |
| `PaymentMethod` | mobileMoney, bankCard | Moyen de paiement |
| `MobileMoneyOperator` | orangeMoney, mtnMomo, wave | Operateur Mobile Money |
| `PayoutStatus` | pending, processing, completed, failed | Statut du retrait |
| `PayoutMethod` | orangeMoney, mtnMomo, wave, bankAccount | Moyen de retrait |

### Metier

| Enum | Valeurs | Usage |
|------|---------|-------|
| `Sector` | hotellerie, restauration, medical, beaute, sport, formation, conseil, servicesDomicile, tourisme | 9 secteurs d'activite |
| `DayOfWeek` | lundi, mardi, mercredi, jeudi, vendredi, samedi, dimanche | Jours de la semaine |
| `NotificationType` | newBooking, confirmation, refusal, reminder, cancellation, modification, reviewInvitation, payoutStatus | Types de notification |

### Configuration sectorielle (internes)

| Enum | Valeurs | Usage |
|------|---------|-------|
| `ScheduleType` | weekly, continuous, largePlages, specificDates | Type de planning par secteur |
| `FieldType` | text, number, duration, select, toggle | Type de champ dynamique |
| `PricingMode` | fixed, perPerson, perNight, perGroup, hourly, quote | Mode de tarification |

---

## Configuration sectorielle

Le pattern **Strategy** permet d'adapter dynamiquement le flow de creation de session selon le secteur d'activite du createur. Chaque secteur definit :

| Propriete | Description |
|-----------|-------------|
| `serviceLabels` | Labels i18n pour nom/description de service |
| `serviceFields` | Champs dynamiques specifiques (tarif, duree, type, etc.) |
| `scheduleType` | Type de planning (hebdomadaire, continu, plages, dates) |
| `defaultCapacity` | Capacite par defaut par creneau |
| `isCapacityForced` | Capacite verrouillee (ex: 1 pour Medical) |
| `pricingMode` | Mode de tarification |
| `supportsRecurrence` | Recurrence supportee |
| `supportsPauseBetween` | Pause entre RDV supportee |

### Resume par secteur

| Secteur | Planning | Capacite | Tarification | Recurrence | Pause |
|---------|----------|----------|-------------|------------|-------|
| Hotellerie | Continu (nuitees) | Flexible (defaut 1) | Par nuitee | Non | Non |
| Restauration | Hebdomadaire | Defaut 20 | Par personne | Non | Non |
| Medical | Hebdomadaire | Forcee a 1 | Fixe | Non | Non |
| Beaute | Hebdomadaire | Defaut 1 | Fixe | Non | **Oui** |
| Sport | Hebdomadaire | Defaut 20 | Fixe | **Oui** | Non |
| Formation | Hebdomadaire | Defaut 10 | Fixe | **Oui** | Non |
| Conseil | Hebdomadaire | Forcee a 1 | Horaire | Non | Non |
| Services Domicile | Plages larges | Defaut 1 | Devis | Non | Non |
| Tourisme | Dates specifiques | Defaut 15 | Par groupe | Non | Non |

---

## Relations entre entites

```
User (1) ──────── (0..1) CreatorProfile
  │                         │
  │ [role: creator]         │ [sector]
  │                         │
  │ (1) ──── (N) Session ──┤── (N) Service
  │                        │      └── sectorData {}
  │                        │
  │                        ├── (N) WeeklySchedule
  │                        ├── (N) TimeSlot
  │                        └── (N) UnavailabilityPeriod
  │
  │ [role: booker]
  │
  │ (1) ──── (N) Reservation ──┤── (1) Payment
  │               │             ├── (N) ReservationService
  │               │             └── (0..1) ReservationSectorData
  │               │
  │               └──── (0..1) Review
  │
  │ (1) ──── (N) Favorite
  │ (1) ──── (N) AppNotification
  │
  └──── (N) Payout [createurs uniquement]
```

### Cles etrangeres principales

| De | Vers | Champ | Cardinalite |
|----|------|-------|-------------|
| CreatorProfile | User | `userId` | N:1 |
| Session | User (creator) | `creatorId` | N:1 |
| Service | Session | `sessionId` | N:1 |
| WeeklySchedule | Session | `sessionId` | N:1 |
| TimeSlot | Session | `sessionId` | N:1 |
| TimeSlot | Service | `serviceId` | N:1 (optionnel) |
| UnavailabilityPeriod | Session | `sessionId` | N:1 |
| Reservation | Session | `sessionId` | N:1 |
| Reservation | User (reservant) | `reservantId` | N:1 |
| Reservation | User (creator) | `creatorId` | N:1 |
| Reservation | TimeSlot | `slotId` | N:1 |
| Payment | Reservation | `reservationId` | 1:1 |
| Review | Reservation | `reservationId` | 1:1 |
| Review | User (reviewer) | `reviewerId` | N:1 |
| Review | User (creator) | `creatorId` | N:1 |
| Favorite | User (reservant) | `reservantId` | N:1 |
| Favorite | Session | `sessionId` | N:1 |
| Payout | User (creator) | `creatorId` | N:1 |
| AppNotification | User | `userId` | N:1 |

---

## Flux de donnees principaux

### 1. Creation de session (Createur)

```
CreatorProfile.sector
       │
       ▼
SectorConfigRegistry → SectorConfig
       │
       ▼
SessionDraftState (local, SharedPreferences)
       │
       ▼ [Publier]
Session (Firestore) + Services[] + WeeklySchedules[] + TimeSlots[]
```

### 2. Reservation (Reservant)

```
Session → Services[] → TimeSlots[] (disponibles)
       │
       ▼ [Choisir service + creneau]
Reservation (status: pending/confirmed)
       │
       ▼ [Payer]
Payment (status: pending → completed)
       │
       ▼ [Confirmer]
TimeSlot.capacityBooked += 1
Notification → Createur
```

### 3. Cycle financier

```
Reservation.totalAmount
       │
       ├── commissionAmount (8% booking) → BookMe
       └── creatorNetAmount (92%) → Payout
              │
              ├── feeAmount (1.5% payout) → BookMe
              └── netAmount (98.5%) → Createur
```

---

## Conventions et patterns techniques

### Modeles Freezed
- Tous les modeles sont **immutables** via le package `freezed`
- Chaque modele a `fromJson` / `toJson` generes par `json_serialization`
- Les fichiers generes (`.freezed.dart`, `.g.dart`) sont commites dans le repo
- Commande de regeneration : `dart run build_runner build --delete-conflicting-outputs`

### Serialisation des enums
- Toutes les enums utilisent `@JsonEnum(valueField: 'value')` pour stocker des strings lisibles en Firestore
- Chaque valeur d'enum a un `final String value` correspondant a la valeur Firestore

### Donnees sectorielles dynamiques
- `Service.sectorData` est un `Map<String, dynamic>?` qui stocke les champs specifiques au secteur
- Les cles du map sont definies dans `SectorConfig.serviceFields[].key`
- Chaque secteur a ses propres champs (ex: `roomType`, `consultationType`, `isCombinable`)

### Montants financiers
- Tous les montants sont en **FCFA** (entiers, pas de decimales)
- Les commissions sont calculees a la creation de la reservation
- Commission booking : 8% (`AppConstants.bookingCommissionRate`)
- Commission payout : 1.5% (`AppConstants.payoutCommissionRate`)

### Timestamps
- Tous les modeles avec persistance ont `createdAt` et `updatedAt`
- Les heures sont stockees en `String` "HH:mm" pour les schedules
- Les dates sont stockees en `DateTime` (ISO 8601 en Firestore)

---

## Considerations pour evolutions futures

### Migrations potentielles

1. **Suppression de `durationMinutes` / `priceInFCFA` sur Service** — ces champs sont deprecated au profit de `sectorData`. Une migration Firestore sera necessaire pour les sessions existantes.

2. **Typage fort de `sectorData`** — remplacer `Map<String, dynamic>` par des unions Freezed typees par secteur (ex: `HotellerieServiceData`, `MedicalServiceData`) pour la validation compile-time.

3. **Ajout de nouveaux secteurs** — creer une nouvelle implementation de `SectorConfig`, l'enregistrer dans `SectorConfigRegistry`, et ajouter les traductions ARB. Aucune modification des modeles ou des ecrans.

4. **Indexation Firestore** — les requetes composites (ex: `creatorId + status + createdAt`) necessiteront des index Firestore dedies.

5. **Pagination cote serveur** — les `StreamProvider` actuels chargent toutes les entites. Pour les gros volumes, migrer vers des requetes paginées avec curseurs Firestore.

6. **Soft delete** — actuellement les documents sont supprimes physiquement. Envisager un champ `deletedAt` pour le soft delete.

7. **Historique de modifications** — ajouter un audit trail pour les changements de statut (reservation, paiement) via des sous-collections ou Cloud Functions.
