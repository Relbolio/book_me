# BookMe — Roadmap Produit

## Vue d'ensemble

BookMe est une application mobile multiplateforme (iOS & Android) de booking et prise de rendez-vous. Le developpement est structure en **3 versions incrementales**, chacune livrable et utilisable independamment.

```
 V1 MVP              V2 INTERMEDIAIRE           V3 OPTIMALE
 ──────────────  →   ──────────────────────  →  ──────────────────
 Valider le          Monetiser &                Vision complete
 concept             enrichir l'experience      & premium
```

---

## Tableau Recapitulatif

| Fonctionnalite | V1 MVP | V2 Inter. | V3 Opt. |
|---------------|:------:|:---------:|:-------:|
| **AUTH & PROFIL** | | | |
| Inscription email / telephone | x | x | x |
| Inscription Google | | x | x |
| Profil createur minimal | x | x | x |
| Profil utilisateur complet (bio, liens) | | | x |
| 2FA | | | x |
| **CREATION DE SESSION** | | | |
| Infos generales + services | x | x | x |
| Creneaux & calendrier | x | x | x |
| Capacite par creneau/session | | x | x |
| Politique d'annulation | | x | x |
| Visibilite (publique/privee) | | x | x |
| Image de couverture | | x | x |
| Mode presentiel/en ligne/hybride | | | x |
| Delai confirmation (auto/manuel) | x (manuel) | x | x |
| **PARTAGE & ACCES** | | | |
| Lien unique partageable | x | x | x |
| Partage WhatsApp / SMS | x | x | x |
| Page web responsive | x | x | x |
| Deep linking | | x | x |
| QR code | | x | x |
| **RESERVATION** | | | |
| Reservation gratuite | x | x | x |
| Paiement Mobile Money | | x | x |
| Paiement carte bancaire | | x | x |
| Frais de reservation (configurable) | | | x |
| **GESTION CREATEUR** | | | |
| Liste des reservations | x | x | x |
| Validation / refus manuel | x | x | x |
| Historique reservations | x | x | x |
| Dashboard statistiques | | x | x |
| Dashboard analytics avance | | | x |
| Gestion des fonds & payout | | x | x |
| **DECOUVERTE** | | | |
| Exploration sessions publiques | | x | x |
| Recherche (mot-cle, categorie, lieu) | | x | x |
| Avis & notations | | x | x |
| Favoris | | x | x |
| Boost / mise en avant payante | | | x |
| **NOTIFICATIONS** | | | |
| Push basiques | x | x | x |
| Push enrichies (rappels) | | x | x |
| SMS rappels automatiques | | | x |
| Notifications personnalisables | | | x |
| **MONETISATION** | | | |
| Commission sur reservation (5-10%) | | x | x |
| Commission sur payout (1-2%) | | x | x |
| Abonnement Createur Pro | | | x |
| Boost payant | | | x |
| Frais reservation utilisateur | | | x |
| **UX & SUPPORT** | | | |
| Mode sombre / clair | | | x |
| Support multilingue (FR/EN) | | | x |
| Chat support in-app | | | x |
| Securite PCI DSS | | | x |

---

## Detail des versions

| Version | Fichier | Objectif | Prerequis |
|---------|---------|----------|-----------|
| **V1 — MVP** | [VERSION_1_MVP.md](versions/VERSION_1_MVP.md) | Valider le concept : creation session, lien partageable, reservation gratuite | Aucun |
| **V2 — Intermediaire** | [VERSION_2_INTERMEDIAIRE.md](versions/VERSION_2_INTERMEDIAIRE.md) | Monetiser : paiement, commissions, dashboard, exploration, avis | V1 deployee |
| **V3 — Optimale** | [VERSION_3_OPTIMALE.md](versions/VERSION_3_OPTIMALE.md) | Vision complete : abonnement Pro, boost, multilingue, securite avancee | V2 stable |

---

## Principe de progression

Chaque version :
1. **Inclut** toutes les fonctionnalites des versions precedentes
2. **Est livrable** et utilisable de maniere autonome
3. **Ajoute** une couche de valeur supplementaire

La V1 permet de **tester le marche** sans investissement lourd.
La V2 permet de **generer des revenus** et de valider le business model.
La V3 permet de **scaler** et de se positionner comme une plateforme premium.
