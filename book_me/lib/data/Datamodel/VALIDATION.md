# BookMe — Validation du Modele de Donnees

## Couverture des 25 User Stories

### Createur (US1-US12)

| # | User Story | Entites impliquees | Statut |
|---|-----------|-------------------|--------|
| US1 | Inscription createur | USER (role=creator) + CREATOR_PROFILE | ✅ |
| US2 | Configuration profil business | CREATOR_PROFILE (businessName, sector, physicalAddress, defaultVisioLink) | ✅ |
| US3 | Creation session etape 1 (infos) | SESSION (name, description, sector, visibility, reservationType) | ✅ |
| US4 | Creation session etape 2 (services) | SERVICE (name, duration, price, displayOrder) | ✅ |
| US5 | Creation session etape 3 (horaires) | WEEKLY_SCHEDULE (dayOfWeek, startTime, endTime) + UNAVAILABILITY_PERIOD | ✅ |
| US6 | Creation session etape 4 (config) | SESSION (capacityPerSlot, confirmationMode, cancellationPolicyHours) | ✅ |
| US7 | Publication et partage | SESSION (status=published, uniqueUrl, qrCodeUrl) | ✅ |
| US8 | Gestion reservations (confirmer/refuser) | RESERVATION (status transitions: pending→confirmed/refused) | ✅ |
| US9 | Dashboard statistiques | Aggregation TIME_SLOT + RESERVATION + PAYMENT | ✅ |
| US10 | Gestion annulations | RESERVATION (cancelledBy=creator, cancellationReason) + PAYMENT (refund*) | ✅ |
| US11 | Demande de payout | PAYOUT + PLATFORM_CONFIG (min_payout_amount) | ✅ |
| US12 | Gestion indisponibilites | UNAVAILABILITY_PERIOD + TIME_SLOT (status=blocked) | ✅ |

### Reservant (US13-US22)

| # | User Story | Entites impliquees | Statut |
|---|-----------|-------------------|--------|
| US13 | Inscription reservant | USER (role=booker) | ✅ |
| US14 | Decouverte sessions publiques | SESSION (visibility=public, status=published) | ✅ |
| US15 | Acces session privee via lien | SESSION.uniqueUrl (visibility=private) | ✅ |
| US16 | Selection service | SERVICE (isActive=true) → RESERVATION_SERVICE | ✅ |
| US17 | Selection creneau | TIME_SLOT (status=available, capacityBooked < capacityTotal) | ✅ |
| US18 | Saisie infos sectorielles | RESERVATION_SECTOR_DATA (champs selon sector) | ✅ |
| US19 | Paiement mobile money | PAYMENT (paymentMethod=mobileMoney, mobileMoneyOperator) | ✅ |
| US20 | Paiement carte bancaire | PAYMENT (paymentMethod=bankCard) | ✅ |
| US21 | Suivi reservations | RESERVATION (status, reference) + APP_NOTIFICATION | ✅ |
| US22 | Annulation par reservant | RESERVATION (cancelledBy=reservant, cancellationDeadline) + PAYMENT (refund*) | ✅ |

### Commun (US23-US25)

| # | User Story | Entites impliquees | Statut |
|---|-----------|-------------------|--------|
| US23 | Favoris | FAVORITE (reservantId + sessionId unique) | ✅ |
| US24 | Avis post-prestation | REVIEW (rating 1-5, comment, unique par reservation) | ✅ |
| US25 | Notifications | APP_NOTIFICATION (8 types: newBooking, confirmation, refusal, reminder, cancellation, modification, reviewInvitation, payoutStatus) | ✅ |

## Validation des Flows Metier

### Flow 1 : Inscription et onboarding createur
```
1. USER cree (role=creator, authProvider=email/phone/google)
2. CREATOR_PROFILE cree (sector, businessName)
3. USER.onboardingCompleted = true
```
✅ Toutes les entites et champs presents

### Flow 2 : Creation de session (4 etapes)
```
1. SESSION cree (status=draft, name, sector, visibility, reservationType)
2. SERVICE(s) ajoute(s) (durationMinutes, priceInFCFA)
3. WEEKLY_SCHEDULE(s) configure(s) (jours, heures)
4. Config finale (capacityPerSlot, confirmationMode, cancellationPolicyHours)
5. SESSION.status = published, publishedAt set
```
✅ Toutes les entites et champs presents

### Flow 3 : Reservation complete
```
1. Reservant decouvre SESSION (public) ou accede via uniqueUrl (private)
2. Selectionne SERVICE(s) → RESERVATION_SERVICE
3. Selectionne TIME_SLOT (status=available)
4. Remplit RESERVATION_SECTOR_DATA si necessaire
5. RESERVATION creee (status=pending, reference generee)
6. PAYMENT initie (mobileMoney ou bankCard)
7. Si confirmationMode=instant → status=confirmed
8. Si confirmationMode=manual → createur confirme/refuse
9. TIME_SLOT.capacityBooked incremente
```
✅ Toutes les entites et champs presents

### Flow 4 : Annulation et remboursement
```
1. Verification cancellationDeadline
2. RESERVATION.status = cancelled
3. RESERVATION.cancelledBy = creator/reservant
4. RESERVATION.cancellationReason set
5. PAYMENT.refundAmount, refundStatus, refundedAt set
6. TIME_SLOT.capacityBooked decremente
7. APP_NOTIFICATION envoyee (type=cancellation)
```
✅ Toutes les entites et champs presents

### Flow 5 : Payout createur
```
1. Verification PLATFORM_CONFIG.min_payout_amount
2. PAYOUT cree (amount, method, destination)
3. PAYOUT.status = pending → processing → completed/failed
4. APP_NOTIFICATION (type=payoutStatus)
```
✅ Toutes les entites et champs presents

### Flow 6 : Avis post-prestation
```
1. RESERVATION.status = completed
2. APP_NOTIFICATION (type=reviewInvitation)
3. REVIEW cree (rating, comment)
4. CREATOR_PROFILE.averageRating et totalReviews mis a jour
```
✅ Toutes les entites et champs presents

## Verification des Regles Metier

| Regle | Description | Implementation |
|-------|------------|----------------|
| R1 | Montants en FCFA sans decimales | Tous les montants sont `int` |
| R2 | Commission plateforme configurable | PLATFORM_CONFIG (key=commission_rate) |
| R3 | Annulation avant deadline | RESERVATION.cancellationDeadline (DateTime) |
| R4 | Un seul avis par reservation | REVIEW.reservationId (unique) |
| R5 | Favori unique par couple reservant/session | FAVORITE (reservantId + sessionId unique) |
| R6 | Capacite par creneau | TIME_SLOT (capacityTotal, capacityBooked) |
| R7 | Reference reservation formatee | RESERVATION.reference ("BM-YYYYMMDD-XXXXX") |
| R8 | Confirmation instantanee ou manuelle | SESSION.confirmationMode + snapshot dans RESERVATION |
| R9 | Politique annulation en heures | SESSION.cancellationPolicyHours |
| R10 | Montant minimum payout | PLATFORM_CONFIG (key=min_payout_amount) |

## Resume

- **17 enums** implementes ✅
- **16 entites** implementees ✅
- **25 user stories** couvertes ✅
- **6 flows metier** valides ✅
- **10 regles metier** respectees ✅
- **Pattern freezed + json_serializable** applique ✅
- **Backend-agnostique** (IDs String, pas de dependance backend) ✅
