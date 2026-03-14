# BookMe — Entity Relationship Diagram

```mermaid
erDiagram

    USER {
        String id PK
        String email
        String phone
        String firstName
        String lastName
        UserRole role
        AuthProvider authProvider
        String profilePhotoUrl
        bool emailVerified
        bool phoneVerified
        bool onboardingCompleted
        String fcmToken
        DateTime createdAt
        DateTime updatedAt
    }

    CREATOR_PROFILE {
        String id PK
        String userId FK
        String businessName
        String businessDescription
        String businessLogoUrl
        Sector sector
        String physicalAddress
        String defaultVisioLink
        double averageRating
        int totalReviews
        DateTime createdAt
        DateTime updatedAt
    }

    SESSION {
        String id PK
        String creatorId FK
        String name
        String description
        String coverImageUrl
        Sector sector
        SessionVisibility visibility
        SessionStatus status
        String uniqueUrl
        String qrCodeUrl
        ReservationType reservationType
        int capacityPerSlot
        ConfirmationMode confirmationMode
        int cancellationPolicyHours
        bool isRecurrent
        String recurrencePattern
        DateTime createdAt
        DateTime publishedAt
        DateTime updatedAt
    }

    SERVICE {
        String id PK
        String sessionId FK
        String name
        String description
        int durationMinutes
        int priceInFCFA
        int displayOrder
        bool isActive
        DateTime createdAt
        DateTime updatedAt
    }

    WEEKLY_SCHEDULE {
        String id PK
        String sessionId FK
        DayOfWeek dayOfWeek
        String startTime
        String endTime
        bool isOpen
    }

    UNAVAILABILITY_PERIOD {
        String id PK
        String sessionId FK
        DateTime startDate
        DateTime endDate
        String reason
    }

    TIME_SLOT {
        String id PK
        String sessionId FK
        String serviceId FK
        DateTime startDateTime
        DateTime endDateTime
        int capacityTotal
        int capacityBooked
        SlotStatus status
    }

    RESERVATION {
        String id PK
        String reference
        String sessionId FK
        String reservantId FK
        String creatorId FK
        String slotId FK
        ReservationStatus status
        int totalAmount
        int commissionAmount
        int creatorNetAmount
        ConfirmationMode confirmationMode
        String notes
        DateTime cancellationDeadline
        CancelledBy cancelledBy
        String cancellationReason
        DateTime createdAt
        DateTime confirmedAt
        DateTime cancelledAt
        DateTime completedAt
    }

    RESERVATION_SERVICE {
        String reservationId FK
        String serviceId FK
    }

    RESERVATION_SECTOR_DATA {
        String reservationId FK
        String medicalNotes
        String consultationSubject
        String interventionAddress
        String needDescription
        int numberOfGuests
        int numberOfParticipants
        DateTime arrivalDate
        DateTime departureDate
    }

    PAYMENT {
        String id PK
        String reservationId FK
        String reservantId FK
        int amount
        int commissionAmount
        int creatorNetAmount
        String currency
        PaymentMethod paymentMethod
        MobileMoneyOperator mobileMoneyOperator
        PaymentStatus status
        String pspReference
        DateTime createdAt
        DateTime completedAt
        int refundAmount
        PaymentStatus refundStatus
        DateTime refundedAt
    }

    PAYOUT {
        String id PK
        String creatorId FK
        int amount
        int feeAmount
        int netAmount
        PayoutMethod method
        String destination
        PayoutStatus status
        DateTime requestedAt
        DateTime completedAt
        String failureReason
    }

    REVIEW {
        String id PK
        String reservationId FK
        String reviewerId FK
        String creatorId FK
        String sessionId FK
        int rating
        String comment
        DateTime createdAt
    }

    FAVORITE {
        String id PK
        String reservantId FK
        String sessionId FK
        DateTime createdAt
    }

    APP_NOTIFICATION {
        String id PK
        String userId FK
        NotificationType type
        String title
        String body
        String relatedEntityId
        String relatedEntityType
        bool isRead
        DateTime sentAt
        DateTime readAt
    }

    PLATFORM_CONFIG {
        String key PK
        String value
        String description
    }

    %% Relations

    USER ||--o| CREATOR_PROFILE : "1:1 has profile"
    USER ||--o{ RESERVATION : "1:N makes reservations"
    USER ||--o{ REVIEW : "1:N writes reviews"
    USER ||--o{ FAVORITE : "1:N has favorites"
    USER ||--o{ APP_NOTIFICATION : "1:N receives notifications"

    CREATOR_PROFILE ||--o{ SESSION : "1:N creates sessions"
    CREATOR_PROFILE ||--o{ PAYOUT : "1:N receives payouts"
    CREATOR_PROFILE ||--o{ REVIEW : "1:N receives reviews"

    SESSION ||--o{ SERVICE : "1:N has services"
    SESSION ||--o{ WEEKLY_SCHEDULE : "1:N has schedules"
    SESSION ||--o{ UNAVAILABILITY_PERIOD : "1:N has unavailabilities"
    SESSION ||--o{ TIME_SLOT : "1:N has time slots"
    SESSION ||--o{ RESERVATION : "1:N has reservations"
    SESSION ||--o{ REVIEW : "1:N has reviews"
    SESSION ||--o{ FAVORITE : "1:N is favorited"

    SERVICE ||--o{ TIME_SLOT : "0:N optional slot link"
    SERVICE ||--o{ RESERVATION_SERVICE : "1:N in junction"

    TIME_SLOT ||--o{ RESERVATION : "1:N has reservations"

    RESERVATION ||--o{ RESERVATION_SERVICE : "1:N selects services"
    RESERVATION ||--o| RESERVATION_SECTOR_DATA : "1:1 sector-specific data"
    RESERVATION ||--o| PAYMENT : "1:1 has payment"
    RESERVATION ||--o| REVIEW : "1:1 has review"
```

## Notes sur les relations

| Relation | Cardinalite | Description |
|----------|-------------|-------------|
| USER → CREATOR_PROFILE | 1:0..1 | Un user peut optionnellement etre createur |
| CREATOR_PROFILE → SESSION | 1:N | Un createur a plusieurs sessions |
| SESSION → SERVICE | 1:N | Une session propose plusieurs services |
| SESSION → WEEKLY_SCHEDULE | 1:N | Horaires hebdomadaires (max 7 jours) |
| SESSION → TIME_SLOT | 1:N | Creneaux generes a partir du planning |
| RESERVATION → RESERVATION_SERVICE | 1:N | Table de jonction multi-services |
| RESERVATION → RESERVATION_SECTOR_DATA | 1:0..1 | Donnees sectorielles optionnelles |
| RESERVATION → PAYMENT | 1:0..1 | Paiement associe (0 si gratuit) |
| RESERVATION → REVIEW | 1:0..1 | Un seul avis par reservation |
| USER → FAVORITE | 1:N | Contrainte unique sur (reservantId, sessionId) |
