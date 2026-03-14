# BookMe — Version 1 : MVP (Produit Minimum Viable)

## Objectif
Lancer une premiere version fonctionnelle permettant a un createur de publier une session de reservation et a un prospect de reserver via un lien partage. Le but est de **valider le concept** avec un minimum de developpement.

## Public cible
- Createurs : professionnels independants (coiffeurs, coachs, consultants) qui veulent tester la prise de rendez-vous en ligne
- Reservants : clients qui recoivent un lien de reservation par WhatsApp, SMS ou reseaux sociaux

---

## Fonctionnalites detaillees

### 1. Authentification & Inscription
| Element | Detail |
|---------|--------|
| Inscription | Email + mot de passe OU numero de telephone |
| Connexion | Email/telephone + mot de passe |
| Recuperation | Mot de passe oublie par email |
| Session | Token JWT, deconnexion manuelle |

### 2. Profil Createur (minimal)
- Nom du business
- Description courte
- Adresse physique OU lien visio
- Photo de profil (optionnel)

### 3. Creation & Configuration de Session
| Element | Detail |
|---------|--------|
| Informations | Nom de la session, description |
| Services | Liste de services avec nom, duree estimee, prix indicatif |
| Horaires | Calendrier hebdomadaire (jours d'ouverture, heures debut/fin) |
| Jours de repos | Selection des jours fermes |
| Type | Reservation gratuite uniquement (pas de paiement en ligne) |

### 4. Publication & Partage
- Generation automatique d'un **lien unique** a la publication de la session
- Bouton **copier le lien**
- Partage direct vers **WhatsApp** et **SMS** (via intent natif du telephone)

### 5. Page de Reservation (Web Responsive)
Le reservant accede a une **page web responsive** via le lien partage :
- Visualisation de la session : nom, description, services proposes, horaires
- Selection d'un service
- Choix d'un creneau disponible sur le calendrier
- Formulaire : nom, numero de telephone, notes (optionnel)
- Bouton de confirmation

### 6. Gestion des Reservations (Createur)
- Liste des reservations recues avec details (nom, contact, service, creneau, date)
- **Validation** ou **refus** manuel d'une demande
- Modification ou annulation d'un creneau

### 7. Notifications
- Notification push au createur : nouvelle reservation recue
- Notification push au reservant : reservation confirmee / refusee

### 8. Historique
- Createur : historique de toutes les reservations (passees et futures)
- Reservant : historique de ses reservations

---

## Ecrans / Pages principaux

### Application Mobile
1. **Splash Screen** — logo + chargement
2. **Inscription / Connexion** — formulaire auth
3. **Accueil Createur** — liste de ses sessions + bouton creer
4. **Creation de Session** — formulaire multi-etapes (infos, services, horaires)
5. **Detail Session** — vue complete + bouton partager/copier lien
6. **Liste Reservations** — reservations recues avec statut
7. **Detail Reservation** — infos reservant + actions (valider/refuser)
8. **Profil** — infos du createur + deconnexion

### Page Web (Reservant)
1. **Page Session** — presentation du business + services + horaires
2. **Selection Creneau** — calendrier interactif
3. **Formulaire Reservation** — infos du reservant
4. **Confirmation** — recapitulatif + message de succes

---

## Criteres de Validation (Definition of Done)

- [ ] Un createur peut s'inscrire, creer une session avec des services et des horaires
- [ ] Un lien unique est genere et partageable via WhatsApp/SMS
- [ ] Un reservant peut ouvrir le lien dans un navigateur et voir la page de session
- [ ] Le reservant peut selectionner un service, un creneau, et soumettre une reservation
- [ ] Le createur recoit une notification et peut valider/refuser la reservation
- [ ] Le reservant recoit une notification de confirmation/refus
- [ ] L'historique des reservations est accessible des deux cotes

---

## Ce qui n'est PAS dans cette version
- Paiement en ligne (Mobile Money, carte)
- Deep linking
- Exploration/decouverte de sessions publiques
- Avis et notations
- Statistiques et dashboard avance
- QR code
- Abonnement Pro / Boost
- Mode sombre
- Multilingue
- Support client integre
