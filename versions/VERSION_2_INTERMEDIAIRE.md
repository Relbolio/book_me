# BookMe — Version 2 : Intermediaire (Complet & Monetisable)

## Objectif
Activer le **modele economique** avec le paiement en ligne et les commissions. Enrichir l'experience pour les createurs (dashboard, stats) et les reservants (exploration, avis, favoris). Cette version rend BookMe **viable commercialement**.

## Prerequis
- Version 1 (MVP) deployee et fonctionnelle

## Public cible
- Createurs a volume moyen (salons, restaurants, cliniques) prets a accepter des paiements en ligne
- Reservants qui decouvrent des services via l'app (pas seulement via lien)

---

## Fonctionnalites detaillees

### 1. Paiement en Ligne
| Element | Detail |
|---------|--------|
| Mobile Money | Integration operateurs locaux (Orange Money, MTN MoMo, Wave...) |
| Carte bancaire | Visa / Mastercard via passerelle de paiement |
| Prix par service | Chaque service a son prix individuel |
| Reservation gratuite | Toujours possible si le createur le souhaite |
| Securite | Chiffrement des transactions |

### 2. Modele de Commission
| Source de revenus | Taux |
|-------------------|------|
| Commission sur reservation payante | 5% - 10% du montant |
| Commission sur payout (retrait) | 1% - 2% des fonds retires |

- Prelevement automatique a chaque reservation confirmee
- Calcul transparent visible dans le dashboard

### 3. Gestion des Fonds & Payout
- **Solde disponible** : montant total des reservations moins commissions
- **Historique des paiements recus** : detail par reservation
- **Demande de payout** : virement vers Mobile Money ou compte bancaire
- Delai de traitement configurable

### 4. Tableau de Bord Createur (Dashboard)
| Statistique | Description |
|-------------|-------------|
| Taux de remplissage | % de creneaux reserves vs disponibles |
| Revenus generes | Total et par periode (jour, semaine, mois) |
| Reservations par service | Volume par type de service |
| Tendances | Evolution dans le temps |

### 5. Deep Linking
- Si l'app est installee : ouverture directe dans l'app via le lien partage
- Si l'app n'est pas installee : **fallback automatique** vers la page web responsive
- Configuration des liens universels (iOS) et App Links (Android)

### 6. Exploration des Sessions Publiques
- **Page d'accueil** avec sessions publiques recommandees
- Filtrage par **categorie** (beaute, sante, restauration, etc.)
- Filtrage par **localisation** (ville, proximite GPS)
- **Recherche** par mot-cle, secteur d'activite ou nom de business
- Vue detaillee d'une session avec profil du createur

### 7. Avis & Notations
- Le reservant peut laisser un **avis** et une **note** (1-5 etoiles) apres la prestation
- Les avis sont visibles sur la page de la session
- Note moyenne affichee sur la fiche du createur

### 8. Favoris
- Le reservant peut sauvegarder des createurs/sessions en **favoris**
- Acces rapide depuis son profil

### 9. QR Code
- Generation d'un **QR code** pour chaque session
- Le createur peut le telecharger et l'imprimer (affiche, carte de visite)
- Scan du QR code → ouverture de la page de reservation

### 10. Ameliorations Session
| Element | Detail |
|---------|--------|
| Capacite | Nombre de places maximum par creneau ou par session |
| Politique d'annulation | Delai et conditions de remboursement configurables |
| Visibilite | Session publique (decouvrable) ou privee (lien uniquement) |
| Image de couverture | Photo ou banniere personnalisee |

### 11. Inscription Google
- Inscription / connexion via **Google Sign-In** (en plus d'email/telephone)
- Liaison de comptes existants

### 12. Notifications Enrichies
- Notification push : nouvelle reservation, annulation, rappel avant RDV
- Notification au createur si un creneau est modifie ou annule
- Rappel automatique au reservant X heures avant le rendez-vous

### 13. Annulation par le Reservant
- Annulation possible selon la **politique definie** par le createur
- Remboursement automatique si dans le delai autorise
- Notification au createur

---

## Ecrans / Pages supplementaires (par rapport a V1)

### Application Mobile
1. **Accueil Reservant** — exploration sessions publiques, recherche, categories
2. **Page Decouverte** — carte ou liste avec filtres
3. **Dashboard Createur** — statistiques, revenus, graphiques
4. **Gestion des Fonds** — solde, historique, bouton payout
5. **Page Paiement** — choix methode + confirmation paiement
6. **Avis** — formulaire notation + commentaire
7. **Favoris** — liste des createurs sauvegardes
8. **QR Code** — affichage + telechargement

### Page Web (Reservant)
1. **Etape Paiement** — integration Mobile Money / carte dans le flux web

---

## Criteres de Validation (Definition of Done)

- [ ] Un reservant peut payer en ligne via Mobile Money ou carte
- [ ] La commission est prelevee automatiquement sur chaque transaction
- [ ] Le createur voit ses statistiques (revenus, taux remplissage) sur le dashboard
- [ ] Le createur peut demander un payout vers Mobile Money ou banque
- [ ] Le deep linking fonctionne sur iOS et Android
- [ ] Un reservant peut explorer les sessions publiques par categorie et localisation
- [ ] Un reservant peut laisser un avis et une note apres sa prestation
- [ ] Un reservant peut sauvegarder des favoris
- [ ] Le QR code est genere et scannable
- [ ] La politique d'annulation est configurable et respectee
- [ ] L'inscription Google fonctionne

---

## Ce qui n'est PAS dans cette version
- Abonnement Createur Pro
- Boost / mise en avant payante
- Frais de reservation utilisateur
- Mode presentiel / en ligne / hybride
- Support multilingue
- Mode sombre / clair
- Support client integre (chat in-app)
- Conformite PCI DSS complete
- Notifications personnalisables
- SMS rappels (uniquement push)
