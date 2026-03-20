# BookMe — Index General des User Stories

> **Version** : 1.0
> **Date** : 14 mars 2026
> **Total** : 25 fichiers de User Stories

---

## Ordre d'implementation

### Phase 1 — Fondations

| # | Fichier | Epic | Priorite |
|---|---------|------|----------|
| 01 | [01_splash_onboarding.md](01_splash_onboarding.md) | Splash Screen & Onboarding | P0 |
| 02 | [02_authentification.md](02_authentification.md) | Inscription / Connexion / Recuperation MDP | P0 |
| 03 | [03_selection_role.md](03_selection_role.md) | Choix du role (Createur / Reservant) | P0 |

### Phase 2 — Createur Core

| # | Fichier | Epic | Priorite |
|---|---------|------|----------|
| 04 | [04_profil_createur.md](04_profil_createur.md) | Creation profil business | P0 |
| 05 | [05_creation_session_generale.md](05_creation_session_generale.md) | Creation session — flux commun (4 etapes) | P0 |
| 06 | [06_creation_session_par_secteur.md](06_creation_session_par_secteur.md) | Creation session — specificites des 9 secteurs | P0 |
| 07 | [07_publication_partage.md](07_publication_partage.md) | Publication & Partage | P0 |

### Phase 3 — Reservant Core

| # | Fichier | Epic | Priorite |
|---|---------|------|----------|
| 12 | [12_accueil_reservant.md](12_accueil_reservant.md) | Page d'accueil reservant | P0 |
| 13 | [13_recherche_filtres.md](13_recherche_filtres.md) | Recherche et filtres | P0 |
| 14 | [14_page_session_reservant.md](14_page_session_reservant.md) | Page detail session (app) | P0 |
| 15 | [15_selection_service_creneau.md](15_selection_service_creneau.md) | Selection service + creneau | P0 |
| 16 | [16_formulaire_reservation.md](16_formulaire_reservation.md) | Formulaire de reservation | P0 |
| 17 | [17_paiement.md](17_paiement.md) | Paiement | P0 |
| 18 | [18_confirmation_rappels.md](18_confirmation_rappels.md) | Confirmation & Rappels | P0 |

### Phase 4 — Gestion

| # | Fichier | Epic | Priorite |
|---|---------|------|----------|
| 08 | [08_gestion_reservations_createur.md](08_gestion_reservations_createur.md) | Gestion des reservations (createur) | P1 |
| 09 | [09_dashboard_statistiques.md](09_dashboard_statistiques.md) | Tableau de bord createur | P1 |
| 10 | [10_gestion_fonds_payout.md](10_gestion_fonds_payout.md) | Gestion des fonds et payout | P1 |
| 11 | [11_profil_createur_edition.md](11_profil_createur_edition.md) | Edition profil createur | P1 |
| 19 | [19_historique_reservations.md](19_historique_reservations.md) | Historique reservations reservant | P1 |

### Phase 5 — Engagement

| # | Fichier | Epic | Priorite |
|---|---------|------|----------|
| 20 | [20_favoris.md](20_favoris.md) | Gestion des favoris | P2 |
| 21 | [21_avis_notations.md](21_avis_notations.md) | Avis et notations | P2 |
| 22 | [22_profil_reservant.md](22_profil_reservant.md) | Profil reservant | P2 |
| 23 | [23_notifications.md](23_notifications.md) | Notifications push | P2 |
| 24 | [24_annulation_remboursement.md](24_annulation_remboursement.md) | Annulation et remboursement | P2 |

### Phase 6 — Web

| # | Fichier | Epic | Priorite |
|---|---------|------|----------|
| 25 | [25_parcours_web_responsive.md](25_parcours_web_responsive.md) | Parcours reservant web | P1 |

---

## Couverture des ecrans

### Wireframe 03 — Createur (5 ecrans)

| Ecran | User Stories |
|-------|-------------|
| Screen 1 — Accueil createur | US-040, US-041, US-080 |
| Screen 2 — Creation session (4 etapes) | US-050 a US-059, US-060 a US-069 |
| Screen 3 — Detail session + Partage | US-070 a US-075 |
| Screen 4 — Dashboard statistiques | US-090 a US-093 |
| Screen 5 — Gestion fonds / Payout | US-100 a US-104 |

### Wireframe 04 — Reservant mobile (11 ecrans)

| Ecran | User Stories |
|-------|-------------|
| Accueil reservant | US-120 a US-123 |
| Recherche / Filtres | US-130 a US-133 |
| Page session | US-140 a US-143 |
| Selection service + creneau | US-150 a US-153 |
| Formulaire reservation | US-160 a US-162 |
| Paiement | US-170 a US-173 |
| Confirmation | US-180 a US-182 |
| Mes Reservations | US-190 a US-193 |
| Mes Favoris | US-200 a US-202 |
| Laisser un avis | US-210 a US-213 |
| Profil reservant | US-220 a US-222 |

### Wireframe 05 — Reservant web (5 ecrans)

| Ecran | User Stories |
|-------|-------------|
| Page session web | US-250 |
| Selection creneau web | US-251 |
| Formulaire reservation web | US-252 |
| Paiement web | US-253 |
| Confirmation web | US-254 |

---

## Regles metier referencees

| Regle | Description | User Stories concernees |
|-------|-------------|----------------------|
| R1 | Creneau reserve = indisponible | US-150, US-151, US-080, US-251 |
| R2 | Blocage temporaire pendant paiement | US-170, US-253 |
| R3 | Modification creneau reserve → notification | US-083, US-230 |
| R4 | Commissions automatiques | US-100, US-170 |
| R5 | Payout soumis a solde minimum | US-102 |
| R6 | Avis post-prestation uniquement | US-210 |
| R7 | Un avis par reservation | US-211 |
| R8 | Annulation et remboursement | US-240, US-241 |
| R9 | Unicite du lien de session | US-070 |
| R10 | Deep linking | US-073, US-075, US-250 |
| R11 | Routage contextuel des deep links | US-075 |
