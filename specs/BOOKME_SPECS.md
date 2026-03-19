# BookMe — Specifications Commerciales (V1 + V2 Consolidees)

> **Version** : 1.0
> **Date** : 13 mars 2026
> **Perimetre** : Version commerciale unique (fusion V1 MVP + V2 Intermediaire)

---

## Table des matieres

1. [Presentation Generale](#1-presentation-generale)
2. [Secteurs d'Activite Couverts](#2-secteurs-dactivite-couverts)
3. [Parcours Utilisateur (UX Flows)](#3-parcours-utilisateur-ux-flows)
4. [Fonctionnalites Detaillees](#4-fonctionnalites-detaillees)
5. [Modele Economique](#5-modele-economique)
6. [Inventaire des Ecrans (App Mobile)](#6-inventaire-des-ecrans-app-mobile)
7. [Regles Metier & Contraintes](#7-regles-metier--contraintes)
8. [Criteres de Validation Globaux](#8-criteres-de-validation-globaux-definition-of-done)
9. [Hors Perimetre (reserve V3)](#9-ce-qui-est-hors-perimetre-reserve-a-la-v3)

---

## 1. Presentation Generale

### 1.1 Vision Produit

BookMe est une application mobile multiplateforme (iOS & Android) de booking et de prise de rendez-vous. Elle permet a tout professionnel — quel que soit son secteur d'activite — de creer des sessions de reservation, de les publier et de les partager instantanement via un lien unique, un QR code ou les reseaux sociaux. Les clients (reservants) peuvent reserver et payer en ligne, directement depuis l'application ou via une page web responsive accessible sans installation.

BookMe democratise la prise de rendez-vous en offrant un outil simple, rapide et professionnel a destination des createurs de services dans les marches africains et francophones, avec un support natif du paiement Mobile Money.

### 1.2 Objectif de cette Version Commerciale

Cette version consolide les fonctionnalites prevues en V1 (MVP) et V2 (Intermediaire) en une **seule version directement monetisable**. L'objectif est de livrer une experience utilisateur complete et soignee, couvrant :

- L'ensemble du parcours createur (creation, publication, gestion, payout)
- L'ensemble du parcours reservant (decouverte, reservation, paiement, avis)
- Le modele economique par commissions (revenus des la premiere transaction)
- Les 9 secteurs d'activite identifies dans la documentation fondatrice

### 1.3 Public Cible

| Profil | Description |
|--------|-------------|
| **Createur** | Professionnel independant, micro-entreprise ou PME souhaitant proposer des services sur rendez-vous. Exemples : coiffeuse, medecin, coach sportif, restaurateur, consultant, guide touristique. |
| **Reservant** | Toute personne souhaitant reserver un service. Peut acceder via l'application mobile ou via un simple lien web partage (aucune installation requise). |

---

## 2. Secteurs d'Activite Couverts

BookMe couvre **9 secteurs d'activite** afin de repondre aux besoins de reservation les plus courants.

### 2.1 Hotellerie

| Element | Detail |
|---------|--------|
| **Icone** | 🏨 Hotel |
| **Cas d'usage typique** | Un voyageur reserve une chambre double pour 3 nuits dans un hotel a Dakar via le lien partage sur Instagram par l'etablissement. Il selectionne ses dates d'arrivee et de depart, choisit le type de chambre et paie par Orange Money. |
| **Services types** | Chambre simple, chambre double, suite, chambre familiale, nuitee, sejour longue duree |
| **Specificites** | Sejours multi-jours (date d'arrivee + date de depart), capacite par chambre, gestion des disponibilites sur calendrier continu, tarification a la nuitee |

### 2.2 Restauration

| Element | Detail |
|---------|--------|
| **Icone** | 🍽️ Restaurant |
| **Cas d'usage typique** | Un couple reserve une table pour 2 personnes le samedi soir dans un restaurant gastronomique. Ils selectionnent le creneau de 20h, le menu degustation et paient un acompte par carte bancaire. |
| **Services types** | Reservation de table, menu degustation, brunch, evenement prive, soiree a theme |
| **Specificites** | Nombre de couverts par creneau, choix de menu associe au service, gestion d'evenements gastronomiques ponctuels, capacite variable selon la salle |

### 2.3 Medical / Sante

| Element | Detail |
|---------|--------|
| **Icone** | 🏥 Medical |
| **Cas d'usage typique** | Un patient reserve une teleconsultation avec un medecin generaliste le mardi a 14h. Il remplit le formulaire avec ses symptomes, confirme la reservation et recoit un lien de visioconference automatique. |
| **Services types** | Consultation generaliste, consultation specialiste, examen medical, teleconsultation, suivi post-operatoire |
| **Specificites** | Teleconsultation avec generation automatique de lien visio, durees variables selon le type de consultation, champ notes medical dans le formulaire reservant, confidentialite renforcee |

### 2.4 Beaute & Bien-etre

| Element | Detail |
|---------|--------|
| **Icone** | 💇 Beaute |
| **Cas d'usage typique** | Une cliente reserve un soin complet (coupe + coloration + brushing) dans un salon de coiffure. Elle selectionne les 3 services, voit la duree totale cumulee et le prix, choisit un creneau disponible et paie par Wave. |
| **Services types** | Coupe, coloration, brushing, manucure, pedicure, massage, soin du visage, epilation, spa |
| **Specificites** | Multi-services combinables dans une meme reservation, duree cumulee automatique, prix cumule, creneaux adaptes a la duree totale, forte recurrence client |

### 2.5 Sport & Fitness

| Element | Detail |
|---------|--------|
| **Icone** | 🏋️ Sport |
| **Cas d'usage typique** | Un pratiquant reserve un cours collectif de yoga le mercredi a 18h. Il voit qu'il reste 5 places sur 15, confirme sa participation et paie le cours unitaire par MTN MoMo. |
| **Services types** | Seance individuelle, cours collectif, coaching personnalise, seance d'essai, stage intensif |
| **Specificites** | Capacite elevee par creneau (cours collectifs), gestion du nombre de places restantes en temps reel, tarification unitaire ou par pack, coaching = session privee avec capacite 1 |

### 2.6 Formation

| Element | Detail |
|---------|--------|
| **Icone** | 📚 Formation |
| **Cas d'usage typique** | Un etudiant reserve un cours particulier de mathematiques avec un professeur. Il selectionne la matiere, le creneau du jeudi 16h-17h et opte pour un cours en visio. Le lien de visioconference est genere automatiquement a la confirmation. |
| **Services types** | Cours particulier, atelier pratique, formation professionnelle, masterclass, soutien scolaire |
| **Specificites** | Possibilite de sessions recurrentes (meme creneau chaque semaine), en ligne / presentiel / hybride, duree variable (1h, 2h, demi-journee), supports pedagogiques mentionnes dans la description |

### 2.7 Conseil & Juridique

| Element | Detail |
|---------|--------|
| **Icone** | ⚖️ Conseil |
| **Cas d'usage typique** | Un entrepreneur reserve une consultation de 30 minutes avec un avocat specialise en droit des affaires. Il selectionne le creneau disponible le lundi matin, remplit le formulaire avec l'objet de sa demande et paie les honoraires par carte bancaire. |
| **Services types** | Consultation juridique, conseil fiscal, accompagnement notarial, audit comptable, coaching business |
| **Specificites** | Tarification horaire ou forfaitaire, champ « objet de la consultation » dans le formulaire, confidentialite des echanges, possibilite de sessions en visioconference |

### 2.8 Services a Domicile

| Element | Detail |
|---------|--------|
| **Icone** | 🔧 Services |
| **Cas d'usage typique** | Un particulier reserve l'intervention d'un plombier a son domicile le vendredi entre 9h et 12h. Il decrit la panne dans le champ notes, confirme sa reservation et paie apres prestation (reservation gratuite, paiement hors app). |
| **Services types** | Plomberie, electricite, jardinage, menage, demenagement, peinture, reparation |
| **Specificites** | Creneaux larges (matin / apres-midi), localisation du client requise (adresse d'intervention), reservation souvent gratuite (paiement sur place), champ description du besoin obligatoire |

### 2.9 Tourisme & Loisirs

| Element | Detail |
|---------|--------|
| **Icone** | 🌍 Tourisme |
| **Cas d'usage typique** | Un groupe de 4 amis reserve une excursion guidee de l'ile de Goree pour le samedi. Ils selectionnent la visite guidee de 3h, indiquent 4 participants et paient le total par Orange Money. |
| **Services types** | Excursion guidee, visite culturelle, activite nautique, randonnee, sortie nature, activite locale |
| **Specificites** | Capacite par groupe / par sortie, tarification par personne ou par groupe, gestion des conditions meteo (description), localisation du point de rendez-vous, multi-participants par reservation |

---

## 3. Parcours Utilisateur (UX Flows)

### 3.A Parcours Createur

#### 3.A.1 Inscription / Connexion

1. **Ecran Splash** : affichage du logo BookMe (2-3 secondes)
2. **Onboarding** : 3 a 4 ecrans presentant les benefices de l'application
3. **Choix du mode d'inscription** :
   - Email + mot de passe
   - Numero de telephone + code OTP
   - Google Sign-In
4. **Selection du role** : le nouvel utilisateur choisit « Je suis un createur » ou « Je cherche un service »
5. **Verification** : validation de l'email ou du numero de telephone
6. **Acces a l'espace createur**

#### 3.A.2 Creation de Profil Business

1. Saisie du nom du business
2. Upload du logo / photo de profil
3. Description courte de l'activite
4. Selection du secteur d'activite (parmi les 9 secteurs)
5. Adresse physique OU lien de visioconference par defaut
6. Validation du profil

#### 3.A.3 Creation et Configuration de Session (Multi-etapes)

**Etape 1 — Informations generales**
- Nom de la session
- Description detaillee
- Image de couverture
- Categorie / secteur d'activite

**Etape 2 — Services proposes**
- Ajout d'un ou plusieurs services
- Pour chaque service : nom, description, duree, prix (ou gratuit)
- Possibilite de reordonner les services

**Etape 3 — Creneaux & Horaires**
- Definition du calendrier hebdomadaire (jours ouvrables)
- Horaires de debut et de fin par jour
- Duree des creneaux (automatique selon le service ou personnalisee)
- Jours de repos / indisponibilites

**Etape 4 — Configuration avancee**
- Capacite par creneau (1 pour individuel, N pour collectif)
- Type : presentiel / en ligne / hybride
- Politique d'annulation (delai, remboursement)
- Confirmation : instantanee ou validation manuelle
- Visibilite : publique (apparait dans l'exploration) ou privee (accessible uniquement via lien)

#### 3.A.4 Publication et Partage

1. La session est creee et un **lien unique** est genere automatiquement
2. Le createur accede aux options de partage :
   - **Copier le lien** dans le presse-papier
   - **Partager via WhatsApp** (message pre-formate avec lien)
   - **Partager via SMS**
   - **Partager sur les reseaux sociaux**
   - **QR code** : affichage, telechargement et impression
3. Le lien active le **deep linking** (ouvre l'app si installee, sinon redirige vers la page web responsive)

#### 3.A.5 Gestion des Reservations

1. Acces a la **liste des reservations** depuis l'accueil createur
2. Chaque reservation affiche : nom du reservant, service, date, heure, statut
3. Actions disponibles :
   - **Valider** une reservation (si confirmation manuelle activee)
   - **Refuser** une reservation (avec motif optionnel)
   - **Annuler** une reservation existante (notification envoyee au reservant)
   - **Voir le detail** complet (informations du reservant, notes, paiement)
4. Vue calendrier des reservations en temps reel

#### 3.A.6 Tableau de Bord (Statistiques & Revenus)

1. **Taux de remplissage** : pourcentage de creneaux reserves vs disponibles
2. **Revenus generes** : affichage par jour, semaine, mois
3. **Reservations par service** : repartition du volume par service propose
4. **Tendances temporelles** : evolution des reservations sur la periode

#### 3.A.7 Gestion des Fonds et Payout

1. **Solde disponible** : montant total des paiements recus, moins les commissions BookMe
2. **Historique des paiements** : liste des transactions recues avec date, montant, service, reservant
3. **Demande de payout** :
   - Vers un compte Mobile Money (Orange Money, MTN MoMo, Wave...)
   - Vers un compte bancaire
   - Soumis a un solde minimum configurable
4. **Suivi du payout** : statut de la demande (en cours, effectue, echoue)

---

### 3.B Parcours Reservant — Via Lien Partage

Ce parcours est le plus courant : le reservant recoit un lien partage par le createur (WhatsApp, SMS, reseaux sociaux, QR code).

#### 3.B.1 Ouverture du Lien

1. Le reservant clique sur le lien partage
2. **Si l'application est installee** : deep link → ouverture directe dans l'app sur la page de la session
3. **Si l'application n'est pas installee** : ouverture de la **page web responsive** (fallback) permettant de reserver sans installation

**Routage contextuel du deep link (dans l'app)** :
- **Utilisateur non connecte** : redirection vers l'ecran de connexion, puis retour automatique vers la session apres authentification
- **Createur proprietaire de la session** : ouverture de la vue createur (ecran #10 — Detail session + Partage) et non de la vue reservant
- **Utilisateur avec role Reservant ou Dual** : ouverture de la vue reservant (ecran #18 — Page Session)
- **Createur sans role reservant** (session d'un autre createur) : affichage de la session en lecture seule avec proposition de passer en mode reservant (ajout du role Dual). Si accepte, le role est mis a jour et les fonctionnalites de reservation deviennent actives

#### 3.B.2 Visualisation de la Session

- Nom de la session et du createur
- Photo de couverture, logo du business
- Description du business et de la session
- Liste des services proposes (nom, duree, prix)
- Horaires et disponibilites
- Avis et note moyenne du createur
- Localisation (adresse ou mention « en ligne »)

#### 3.B.3 Selection Service + Creneau

1. Le reservant selectionne un ou plusieurs services
2. Un **calendrier interactif** affiche les creneaux disponibles
3. Le reservant choisit la date et l'heure souhaitees
4. Le recapitulatif s'affiche (services, duree totale, prix total)

#### 3.B.4 Formulaire d'Informations

- Nom complet
- Numero de telephone
- Notes / commentaires (optionnel, ex: « allergie au latex », « 4 personnes »)
- Si non connecte : possibilite de creer un compte ou de continuer en tant qu'invite (web uniquement)

#### 3.B.5 Paiement Securise

- **Si le service est payant** :
  - Choix du moyen de paiement : Mobile Money (Orange Money, MTN MoMo, Wave) ou Carte bancaire (Visa / Mastercard)
  - Saisie des informations de paiement
  - Confirmation et validation securisee
  - Le creneau est bloque temporairement pendant le processus de paiement
- **Si le service est gratuit** :
  - Pas d'etape de paiement, confirmation directe

#### 3.B.6 Confirmation + Rappels

1. **Ecran de confirmation** avec recapitulatif complet (service, date, heure, prix, reference)
2. **Notification push** de confirmation (si app installee)
3. **Rappel automatique** X heures avant le rendez-vous (push notification)

---

### 3.C Parcours Reservant — Via App (Exploration)

Ce parcours concerne les utilisateurs qui explorent l'application pour decouvrir des services.

#### 3.C.1 Page d'Accueil

- Sessions publiques mises en avant
- Categories (les 9 secteurs d'activite)
- Sessions a proximite (basees sur la localisation GPS)
- Barre de recherche prominente

#### 3.C.2 Exploration par Categorie, Localisation, Recherche

- **Par categorie** : clic sur un secteur → liste des sessions correspondantes
- **Par localisation** : filtre par ville ou proximite GPS
- **Par recherche** : saisie de mots-cles, nom de business, type de service
- Combinaison de filtres possible

#### 3.C.3 Decouverte d'un Createur → Reservation

1. Le reservant clique sur une session dans les resultats
2. Affichage de la page session complete (identique a 3.B.2)
3. Le parcours de reservation suit les memes etapes (3.B.3 a 3.B.6)

#### 3.C.4 Gestion des Favoris

- Bouton favori (coeur) sur chaque session ou profil createur
- Acces rapide a la liste des favoris depuis le profil reservant
- Notification possible si un favori publie une nouvelle session (optionnel)

#### 3.C.5 Historique des Reservations

- Liste chronologique de toutes les reservations passees et a venir
- Statut de chaque reservation (confirmee, en attente, annulee, terminee)
- Acces au detail de chaque reservation
- Possibilite de re-reserver un service deja utilise

#### 3.C.6 Avis et Notation apres Prestation

1. Apres la date de la prestation, le reservant recoit une notification l'invitant a laisser un avis
2. **Note** : 1 a 5 etoiles
3. **Commentaire** : texte libre optionnel
4. L'avis est publie sur la page de la session et du createur
5. La note moyenne est recalculee et affichee

---

## 4. Fonctionnalites Detaillees

### 4.1 Authentification & Inscription

| Fonctionnalite | Description |
|----------------|-------------|
| **Email + mot de passe** | Inscription classique avec validation de l'adresse email par lien de confirmation |
| **Numero de telephone** | Inscription via numero de telephone avec verification par code OTP (SMS) |
| **Google Sign-In** | Connexion rapide via compte Google (OAuth 2.0) |
| **Recuperation mot de passe** | Envoi d'un lien de reinitialisation par email ou code OTP par SMS |
| **Token JWT** | Authentification basee sur JSON Web Token pour securiser les sessions |
| **Deconnexion** | Invalidation du token et retour a l'ecran de connexion |

### 4.2 Profils Utilisateurs (Minimal)

**Profil Createur :**
- Nom du business
- Logo / photo de profil
- Description courte de l'activite
- Secteur d'activite
- Adresse physique OU lien de visioconference
- Note moyenne (calculee automatiquement a partir des avis)

**Profil Reservant :**
- Nom complet
- Photo de profil (optionnelle)
- Numero de telephone

> **Note** : Le profil complet avec bio detaillee, liens professionnels et reseaux sociaux est reserve a la V3.

### 4.3 Creation & Configuration de Session

| Element | Detail |
|---------|--------|
| **Informations generales** | Nom de la session, description, image de couverture, categorie |
| **Services proposes** | Liste de services avec nom, duree, prix unitaire, description pour chacun |
| **Creneaux & Disponibilites** | Calendrier hebdomadaire, horaires par jour, jours de repos, creneaux automatiques ou manuels |
| **Capacite** | Nombre de places par creneau (1 = individuel, N = collectif) ou par session |
| **Type de reservation** | Presentiel / en ligne (lien visio genere automatiquement) / hybride |
| **Prix** | Gratuit, payant fixe, variable par service |
| **Politique d'annulation** | Delai d'annulation configurable (ex: 24h avant), remboursement total ou partiel |
| **Confirmation** | Instantanee (auto) ou validation manuelle par le createur |
| **Visibilite** | Publique (visible dans l'exploration) ou privee (accessible uniquement via lien direct) |
| **Image de couverture** | Upload d'une image personnalisee pour la session |

### 4.4 Publication & Partage

| Fonctionnalite | Description |
|----------------|-------------|
| **Lien unique** | URL unique generee automatiquement a la creation de chaque session |
| **Copier le lien** | Bouton de copie dans le presse-papier en un clic |
| **Partage WhatsApp** | Ouverture de WhatsApp avec message pre-formate contenant le lien |
| **Partage SMS** | Envoi d'un SMS avec le lien de la session |
| **Reseaux sociaux** | Partage natif via le menu de partage du systeme (Facebook, Twitter, etc.) |
| **QR code** | Generation d'un QR code telechargeable et imprimable pointant vers la session |
| **Deep linking** | iOS Universal Links + Android App Links : ouvre l'app si installee, sinon redirige vers la page web |

### 4.5 Page de Reservation (Web Responsive)

La page web responsive est le fallback lorsque le reservant n'a pas l'application installee. Elle offre une experience de reservation complete :

1. **Visualisation de la session** : toutes les informations (services, horaires, prix, avis, localisation)
2. **Selection service + creneau** : calendrier interactif identique a l'app
3. **Formulaire reservant** : nom, telephone, notes optionnelles
4. **Integration paiement** : Mobile Money et carte bancaire
5. **Confirmation** : recapitulatif complet avec reference de reservation

L'experience web doit etre fluide, rapide et optimisee pour mobile (responsive first).

### 4.6 Paiement en Ligne

| Moyen de paiement | Detail |
|-------------------|--------|
| **Mobile Money** | Orange Money, MTN MoMo, Wave et autres operateurs locaux |
| **Carte bancaire** | Visa et Mastercard |
| **Reservation gratuite** | Toujours possible — aucun paiement requis pour les services gratuits |
| **Securite** | Chiffrement des transactions (TLS/SSL), tokenisation des donnees sensibles |

Le paiement est integre via un prestataire de paiement (PSP) qui gere les transactions Mobile Money et carte. BookMe ne stocke jamais les informations de carte bancaire.

### 4.7 Gestion des Reservations (Createur)

| Fonctionnalite | Description |
|----------------|-------------|
| **Calendrier temps reel** | Vue calendrier affichant toutes les reservations avec code couleur par statut |
| **Liste des reservants** | Liste detaillee avec nom, service, date, heure, statut, montant |
| **Validation / Refus** | Accepter ou refuser une reservation en attente (si mode validation manuelle) |
| **Modification** | Modifier la date/heure d'une reservation avec notification automatique au reservant |
| **Annulation** | Annuler une reservation avec notification et remboursement selon la politique |
| **Historique** | Historique complet de toutes les reservations (passees, en cours, a venir, annulees) |

### 4.8 Tableau de Bord Createur

| Indicateur | Description |
|------------|-------------|
| **Taux de remplissage** | Ratio creneaux reserves / creneaux disponibles (en %) |
| **Revenus generes** | Montant total des paiements recus, filtrable par jour, semaine, mois |
| **Reservations par service** | Nombre de reservations ventile par service propose |
| **Tendances temporelles** | Graphique d'evolution des reservations sur la periode selectionnee |

### 4.9 Gestion des Fonds & Payout

| Fonctionnalite | Description |
|----------------|-------------|
| **Solde disponible** | Montant des paiements recus moins les commissions BookMe |
| **Historique des paiements** | Liste des transactions recues (date, montant, service, reservant) |
| **Demande de payout** | Transfert vers Mobile Money (Orange Money, MTN MoMo, Wave) ou compte bancaire |
| **Solde minimum** | Un seuil minimum est requis pour effectuer un payout |
| **Suivi** | Statut de chaque demande de payout (en cours, effectue, echoue) |

### 4.10 Exploration & Decouverte

| Fonctionnalite | Description |
|----------------|-------------|
| **Sessions publiques** | Les sessions marquees « publiques » apparaissent sur la page d'accueil |
| **Filtrage par categorie** | Navigation par les 9 secteurs d'activite |
| **Filtrage par localisation** | Filtrage par ville ou proximite GPS (basee sur la localisation du device) |
| **Recherche** | Recherche par mot-cle, secteur d'activite, nom de business, type de service |

### 4.11 Avis & Notations

| Fonctionnalite | Description |
|----------------|-------------|
| **Note** | Systeme de notation de 1 a 5 etoiles |
| **Commentaire** | Texte libre accompagnant la note |
| **Note moyenne** | Calculee automatiquement et affichee sur la fiche createur et la page session |
| **Visibilite** | Les avis sont publics et visibles par tous sur la page de la session |
| **Condition** | Un avis ne peut etre laisse qu'apres la date de prestation |
| **Unicite** | Un reservant ne peut noter qu'une seule fois par reservation |

### 4.12 Favoris

| Fonctionnalite | Description |
|----------------|-------------|
| **Ajout aux favoris** | Bouton coeur sur chaque session ou profil createur |
| **Liste des favoris** | Accessible depuis le profil reservant |
| **Acces rapide** | Clic sur un favori ouvre directement la page session pour reserver |

### 4.13 Notifications

| Type | Destinataire | Declencheur |
|------|-------------|-------------|
| **Nouvelle reservation** | Createur | Un reservant effectue une reservation |
| **Confirmation** | Reservant | Le createur valide la reservation (mode manuel) |
| **Refus** | Reservant | Le createur refuse la reservation |
| **Rappel avant RDV** | Reservant + Createur | X heures avant le rendez-vous (configurable) |
| **Annulation** | Reservant | Le createur annule une reservation |
| **Annulation** | Createur | Le reservant annule sa reservation |
| **Modification** | Reservant | Le createur modifie la date/heure |
| **Creneau annule** | Createur | Un creneau est annule par le reservant |

Toutes les notifications sont envoyees en **push notification** (FCM pour Android, APNs pour iOS).

### 4.14 Annulation

| Regle | Description |
|-------|-------------|
| **Politique configurable** | Le createur definit le delai d'annulation (ex: 24h, 48h, jusqu'au dernier moment) |
| **Annulation dans le delai** | Remboursement automatique integrale du reservant |
| **Annulation hors delai** | Pas de remboursement (ou remboursement partiel selon la politique) |
| **Notification** | Les deux parties (createur + reservant) sont notifiees |
| **Liberation du creneau** | Le creneau redevient disponible apres annulation |

---

## 5. Modele Economique

### 5.1 Sources de Revenus

| Source | Taux | Description |
|--------|------|-------------|
| **Commission sur reservation payante** | 5% a 10% | Prelevee automatiquement sur chaque paiement recu par le createur |
| **Commission sur payout** | 1% a 2% | Prelevee lors du transfert des fonds vers le compte du createur |

### 5.2 Exemple Chiffre — Salon de Beaute

| Element | Valeur |
|---------|--------|
| Prix moyen d'un service | 5 000 FCFA |
| Reservations par jour | 8 |
| Jours ouvrables par mois | 25 |
| **Revenus mensuels du createur** | **1 000 000 FCFA** |
| Commission BookMe (8%) | **80 000 FCFA** |
| Commission payout (1.5%) | **15 000 FCFA** |
| **Revenu BookMe par createur/mois** | **95 000 FCFA** |

### 5.3 Projection a 500 Createurs Actifs

| Indicateur | Valeur |
|------------|--------|
| Createurs actifs | 500 |
| Revenu moyen par createur/mois | 95 000 FCFA |
| **Revenu mensuel BookMe** | **47 500 000 FCFA** |
| **Revenu annuel BookMe** | **570 000 000 FCFA** |

> Ces projections sont basees sur un scenario median. Le revenu reel variera en fonction du nombre de createurs, du volume de reservations et du prix moyen des services.

---

## 6. Inventaire des Ecrans (App Mobile)

### Communs / Authentification

| # | Ecran | Description |
|---|-------|-------------|
| 1 | **Splash Screen** | Logo BookMe, chargement initial |
| 2 | **Onboarding** | 3-4 ecrans de presentation des fonctionnalites cles |
| 3 | **Inscription / Connexion** | Formulaire email/telephone/Google + selection du role |
| 4 | **Mot de passe oublie** | Saisie email/telephone + envoi du lien/code de reinitialisation |

### Espace Createur

| # | Ecran | Description |
|---|-------|-------------|
| 5 | **Accueil Createur** | Liste de mes sessions, bouton « Creer une session », apercu des reservations du jour |
| 6 | **Creation Session — Etape 1** | Infos generales : nom, description, image, categorie |
| 7 | **Creation Session — Etape 2** | Services : ajout, edition, suppression de services avec nom/duree/prix |
| 8 | **Creation Session — Etape 3** | Creneaux & horaires : calendrier hebdomadaire, horaires, jours de repos |
| 9 | **Creation Session — Etape 4** | Configuration : capacite, type (presentiel/en ligne), annulation, visibilite |
| 10 | **Detail Session + Partage** | Vue complete de la session avec boutons de partage (lien, QR, WhatsApp, SMS) |
| 11 | **Liste des Reservations** | Vue liste et calendrier des reservations avec filtres par statut |
| 12 | **Detail d'une Reservation** | Informations completes du reservant + actions (valider/refuser/annuler) |
| 13 | **Dashboard Statistiques** | Taux de remplissage, revenus, reservations par service, tendances |
| 14 | **Gestion des Fonds / Payout** | Solde, historique des paiements, demande de retrait |
| 15 | **Profil Createur** | Edition du profil business (nom, logo, description, adresse) |

### Espace Reservant

| # | Ecran | Description |
|---|-------|-------------|
| 16 | **Accueil Reservant** | Exploration : categories, sessions a proximite, recherche |
| 17 | **Resultats de Recherche / Filtres** | Liste des sessions filtrees par categorie, localisation, mot-cle |
| 18 | **Page Session** | Detail complet : services, horaires, prix, avis, localisation, bouton reserver |
| 19 | **Selection Service + Creneau** | Choix du/des service(s) + calendrier interactif pour choisir date et heure |
| 20 | **Formulaire de Reservation** | Nom, telephone, notes + recapitulatif avant paiement |
| 21 | **Page Paiement** | Choix Mobile Money / Carte + saisie des informations + confirmation |
| 22 | **Confirmation Reservation** | Recapitulatif complet avec reference, date, heure, montant |
| 23 | **Mes Reservations** | Historique de toutes les reservations (a venir, passees, annulees) |
| 24 | **Mes Favoris** | Liste des sessions et createurs sauvegardes |
| 25 | **Laisser un Avis** | Formulaire : etoiles (1-5) + commentaire textuel |
| 26 | **Profil Reservant** | Edition du profil (nom, photo, telephone) |

### Page Web Responsive (Reservant sans App)

| # | Ecran | Description |
|---|-------|-------------|
| 27 | **Page Session Web** | Affichage complet de la session (identique a l'ecran 18 en version web) |
| 28 | **Selection Creneau Web** | Calendrier interactif + choix service/date/heure |
| 29 | **Formulaire Reservation Web** | Saisie des informations du reservant |
| 30 | **Paiement Web** | Integration paiement Mobile Money / Carte bancaire |
| 31 | **Confirmation Web** | Recapitulatif de la reservation avec reference |

**Total : 31 ecrans**

---

## 7. Regles Metier & Contraintes

| # | Regle | Detail |
|---|-------|--------|
| R1 | **Creneau reserve = indisponible** | Un creneau reserve n'est plus disponible pour d'autres reservants. Si la capacite est > 1, le compteur de places est decremente. |
| R2 | **Blocage temporaire pendant paiement** | Le creneau est bloque temporairement (X minutes) pendant que le reservant effectue le paiement. Si le paiement echoue ou expire, le creneau est libere. |
| R3 | **Modification d'un creneau reserve** | Le createur ne peut pas modifier un creneau deja reserve sans envoyer une notification au reservant. Le reservant peut accepter ou annuler. |
| R4 | **Commissions automatiques** | Les commissions BookMe sont prelevees automatiquement sur chaque transaction. Aucune intervention manuelle n'est requise. |
| R5 | **Payout soumis a un solde minimum** | Le createur ne peut demander un payout que si son solde disponible depasse le seuil minimum defini par la plateforme. |
| R6 | **Avis post-prestation uniquement** | Un reservant ne peut laisser un avis qu'apres la date et l'heure de la prestation reservee. |
| R7 | **Un avis par reservation** | Un reservant ne peut noter et commenter qu'une seule fois par reservation effectuee. |
| R8 | **Annulation et remboursement** | L'annulation dans le delai configure par le createur declenche un remboursement automatique. Hors delai, pas de remboursement (ou partiel selon la politique). |
| R9 | **Unicite du lien de session** | Chaque session possede un lien unique et permanent. La modification de la session ne change pas le lien. |
| R10 | **Deep linking** | Le lien de session ouvre l'app si installee (Universal Links iOS / App Links Android), sinon redirige vers la page web responsive. |
| R11 | **Routage contextuel des deep links** | Le comportement du deep link varie selon le contexte : le createur proprietaire est redirige vers la vue gestion, le reservant vers la vue reservation, un createur non-proprietaire sans role reservant voit la session en lecture seule avec proposition de passer en mode dual. Un utilisateur non connecte est redirige vers la connexion puis ramene vers la session. |

---

## 8. Criteres de Validation Globaux (Definition of Done)

- [ ] Inscription et connexion fonctionnelles (email, telephone, Google)
- [ ] Un createur peut creer, configurer et publier une session complete (4 etapes)
- [ ] Le lien unique et le QR code sont generes et fonctionnels
- [ ] Le deep linking fonctionne sur iOS et Android
- [ ] La page web responsive permet une reservation complete (du choix du service a la confirmation)
- [ ] Le paiement Mobile Money et carte bancaire fonctionne (bout en bout)
- [ ] Les commissions sont calculees et prelevees automatiquement sur chaque transaction
- [ ] Le dashboard createur affiche les statistiques en temps reel
- [ ] Le payout vers Mobile Money et banque fonctionne
- [ ] L'exploration par categorie / localisation / recherche est operationnelle
- [ ] Les avis et notations sont fonctionnels (post-prestation, unicite respectee)
- [ ] Les favoris sont sauvegardables et accessibles depuis le profil reservant
- [ ] Les notifications push sont envoyees (reservation, rappel, annulation, confirmation, refus)
- [ ] L'annulation respecte la politique configuree avec remboursement automatique
- [ ] Les 9 secteurs d'activite sont couverts dans les categories d'exploration
- [ ] L'experience utilisateur est fluide et coherente sur tous les parcours (createur, reservant app, reservant web)

---

## 9. Ce qui est HORS Perimetre (Reserve a la V3)

Les fonctionnalites suivantes ne sont **pas incluses** dans cette version commerciale et sont reportees a une version ulterieure (V3) :

| Fonctionnalite | Raison de l'exclusion |
|----------------|----------------------|
| Abonnement Createur Pro | Modele de monetisation additionnel, non necessaire au lancement |
| Mise en avant / Boost payant | Fonctionnalite de marketplace avancee |
| Frais de reservation utilisateur | Non prioritaire, le modele repose sur les commissions createur |
| Support multilingue (FR/EN) | Lancement en francais uniquement, internationalisation en V3 |
| Mode sombre / clair adaptatif | Amelioration UX non critique pour le MVP commercial |
| Support client integre (chat in-app) | Necessite une infrastructure de support dediee |
| Profil utilisateur complet (bio, liens professionnels) | Le profil minimal suffit pour cette version |
| Notifications personnalisables | Les notifications sont pre-definies, la personnalisation viendra en V3 |
| SMS rappels automatiques | Les rappels sont en push uniquement, les SMS en V3 |
| Securite PCI DSS complete | La conformite basique est assuree via le PSP, la certification complete en V3 |
| Dashboard analytics avance (comparaisons, export, heatmap) | Le dashboard basique couvre les besoins essentiels |

---

*Document genere le 13 mars 2026 — BookMe Specifications Commerciales V1+V2*
