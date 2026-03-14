# Creation de Session — Specificites par Secteur d'Activite

> Ce fichier documente les User Stories specifiques a chacun des 9 secteurs d'activite de BookMe.
> Ces US viennent **completer** le flux commun decrit dans `05_creation_session_generale.md`.
> Chaque secteur ajoute des champs, des comportements et des regles specifiques aux 4 etapes de creation.

---

## 1. Hotellerie

### US-060 : Configuration session Hotellerie
**En tant que** createur du secteur Hotellerie
**Je veux** configurer une session adaptee a la reservation de chambres
**Afin de** permettre a mes clients de reserver des sejours multi-jours

### Criteres d'acceptation
- [ ] CA1 : Le formulaire de service affiche un champ "Type de chambre" (simple, double, suite, familiale)
- [ ] CA2 : Un champ "Capacite par chambre" est disponible (nombre de personnes max)
- [ ] CA3 : Le tarif est configure a la nuitee (et non a la seance)
- [ ] CA4 : Le calendrier de l'etape 3 est un calendrier continu (et non hebdomadaire) avec selection date d'arrivee + date de depart
- [ ] CA5 : La duree du sejour est calculee automatiquement (nombre de nuitees)
- [ ] CA6 : Le prix total est calcule : prix nuitee x nombre de nuits
- [ ] CA7 : Le createur peut definir des periodes d'indisponibilite (chambres occupees)
- [ ] CA8 : Plusieurs types de chambres peuvent etre ajoutes comme services distincts

### Ecran(s) de reference
- Wireframe 03, Screen 2 — Creation session (adapte Hotellerie)

### Regles metier applicables
- R1 : Une chambre reservee pour des dates donnees n'est plus disponible pour ces dates
- R2 : Le creneau (ici les dates) est bloque pendant le paiement

### Notes d'implementation
- Le calendrier doit supporter la selection de plage de dates (range picker)
- Afficher le nombre de chambres disponibles par type et par date
- Gerer les chevauchements de reservations pour la meme chambre

---

## 2. Restauration

### US-061 : Configuration session Restauration
**En tant que** createur du secteur Restauration
**Je veux** configurer une session adaptee a la reservation de tables
**Afin de** permettre a mes clients de reserver une table et un menu

### Criteres d'acceptation
- [ ] CA1 : Le formulaire de service affiche un champ "Nombre de couverts" par service/creneau
- [ ] CA2 : Un champ "Menu associe" est disponible pour chaque service (ex: menu degustation, brunch, a la carte)
- [ ] CA3 : La capacite est definie en nombre de couverts total par creneau
- [ ] CA4 : Le createur peut creer des evenements gastronomiques ponctuels (date unique, capacite specifique)
- [ ] CA5 : La capacite peut varier selon la salle (salle principale, terrasse, salon prive)
- [ ] CA6 : Le reservant peut indiquer le nombre de convives lors de la reservation
- [ ] CA7 : Le prix peut etre par personne ou par table selon le service

### Ecran(s) de reference
- Wireframe 03, Screen 2 — Creation session (adapte Restauration)

### Regles metier applicables
- R1 : Les couverts reserves sont deduits de la capacite totale du creneau

### Notes d'implementation
- Gerer la capacite comme un pool de couverts (pas de places individuelles)
- Pour les evenements ponctuels, utiliser le mode "date unique" du calendrier

---

## 3. Medical / Sante

### US-062 : Configuration session Medical / Sante
**En tant que** createur du secteur Medical / Sante
**Je veux** configurer une session adaptee aux consultations medicales
**Afin de** permettre a mes patients de prendre rendez-vous facilement

### Criteres d'acceptation
- [ ] CA1 : Un selecteur "Type de consultation" est disponible (generaliste, specialiste, teleconsultation, suivi)
- [ ] CA2 : Si teleconsultation : un lien de visioconference est genere automatiquement pour chaque reservation
- [ ] CA3 : Les durees sont variables selon le type (15 min, 30 min, 45 min, 1h)
- [ ] CA4 : Un champ "Notes medicales" est ajoute au formulaire reservant (confidentiel, visible uniquement par le createur)
- [ ] CA5 : La confidentialite est renforcee : les informations du patient ne sont visibles que par le createur de la session
- [ ] CA6 : La capacite par creneau est fixee a 1 (consultations individuelles)
- [ ] CA7 : Un rappel specifique est envoye 2h avant la teleconsultation avec le lien visio

### Ecran(s) de reference
- Wireframe 03, Screen 2 — Creation session (adapte Medical)

### Regles metier applicables
- R1 : Un creneau medical reserve = indisponible (capacite 1)
- R3 : Toute modification de creneau declenche une notification au patient

### Notes d'implementation
- Le lien visio doit etre unique par reservation (pas le meme pour tous les patients)
- Les notes medicales sont chiffrees en base de donnees
- Ajouter un label "Confidentiel" sur les champs sensibles

---

## 4. Beaute & Bien-etre

### US-063 : Configuration session Beaute & Bien-etre
**En tant que** createur du secteur Beaute & Bien-etre
**Je veux** configurer une session avec des services combinables
**Afin de** permettre a mes clients de reserver plusieurs prestations en une seule fois

### Criteres d'acceptation
- [ ] CA1 : Le createur peut ajouter plusieurs services (coupe, coloration, brushing, manucure, etc.)
- [ ] CA2 : Les services sont configurables comme "combinables" : le reservant peut en selectionner plusieurs
- [ ] CA3 : La duree totale est calculee automatiquement (somme des durees des services selectionnes)
- [ ] CA4 : Le prix total est cumule automatiquement (somme des prix des services selectionnes)
- [ ] CA5 : Les creneaux disponibles s'adaptent a la duree totale des services selectionnes
- [ ] CA6 : La capacite est generalement 1 (prestation individuelle)
- [ ] CA7 : Le createur peut definir un temps de pause entre deux rendez-vous

### Ecran(s) de reference
- Wireframe 03, Screen 2 — Creation session (adapte Beaute)
- Wireframe 04, Selection service + creneau (multi-selection)

### Regles metier applicables
- R1 : Le creneau bloque correspond a la duree cumulee de tous les services selectionnes
- R2 : Le blocage temporaire pendant le paiement couvre la totalite de la plage horaire

### Notes d'implementation
- Algorithme de calcul de creneaux disponibles : verifier qu'il existe une plage continue suffisante pour la duree cumulee
- Afficher le recapitulatif dynamique (services + duree + prix) en temps reel lors de la selection

---

## 5. Sport & Fitness

### US-064 : Configuration session Sport & Fitness
**En tant que** createur du secteur Sport & Fitness
**Je veux** configurer des sessions adaptees aux cours collectifs et individuels
**Afin de** gerer les inscriptions a mes cours et coachings

### Criteres d'acceptation
- [ ] CA1 : La capacite par creneau peut etre elevee (jusqu'a 50+ pour les cours collectifs)
- [ ] CA2 : Le nombre de places restantes est affiche en temps reel aux reservants
- [ ] CA3 : Le createur peut definir un tarif unitaire (par seance) ou par pack (5, 10, 20 seances)
- [ ] CA4 : Le type "Coaching prive" force la capacite a 1
- [ ] CA5 : Un badge "Complet" s'affiche quand toutes les places sont prises
- [ ] CA6 : Le createur peut definir des sessions recurrentes (meme horaire chaque semaine)
- [ ] CA7 : Les services types incluent : seance individuelle, cours collectif, coaching personnalise, seance d'essai, stage intensif

### Ecran(s) de reference
- Wireframe 03, Screen 2 — Creation session (adapte Sport)

### Regles metier applicables
- R1 : Chaque inscription decremente le compteur de places. A 0, le creneau est indisponible.

### Notes d'implementation
- La gestion des packs necessite un systeme de credits (hors scope V1 si complexe — simplifier en tarif unitaire)
- Afficher une jauge visuelle du taux de remplissage (ex: "12/15 places")

---

## 6. Formation

### US-065 : Configuration session Formation
**En tant que** createur du secteur Formation
**Je veux** configurer des sessions de formation avec gestion de recurrence
**Afin de** proposer des cours reguliers ou ponctuels a mes apprenants

### Criteres d'acceptation
- [ ] CA1 : Le createur peut definir des sessions recurrentes (meme creneau chaque semaine, chaque mois)
- [ ] CA2 : Un selecteur de format est disponible : en ligne / presentiel / hybride
- [ ] CA3 : Si "en ligne" ou "hybride" : un lien visio est genere automatiquement
- [ ] CA4 : Les durees sont variables : 1h, 2h, demi-journee (4h), journee complete (8h)
- [ ] CA5 : Un champ "Supports pedagogiques" permet au createur de mentionner les ressources fournies
- [ ] CA6 : La capacite varie selon le type (1 pour cours particulier, N pour atelier/masterclass)
- [ ] CA7 : Le createur peut ajouter des prerequis dans la description du service

### Ecran(s) de reference
- Wireframe 03, Screen 2 — Creation session (adapte Formation)

### Regles metier applicables
- R1 : Places limitees pour les ateliers/masterclass, decrementees a chaque inscription

### Notes d'implementation
- La recurrence genere automatiquement les creneaux sur les semaines suivantes (horizon configurable : 4, 8, 12 semaines)
- Le lien visio peut etre le meme pour toutes les seances d'une formation recurrente

---

## 7. Conseil & Juridique

### US-066 : Configuration session Conseil & Juridique
**En tant que** createur du secteur Conseil & Juridique
**Je veux** configurer une session de consultation professionnelle
**Afin de** permettre a mes clients de reserver un rendez-vous de conseil

### Criteres d'acceptation
- [ ] CA1 : Le createur peut choisir entre tarification horaire et forfaitaire
- [ ] CA2 : Un champ "Objet de la consultation" est ajoute au formulaire reservant (obligatoire)
- [ ] CA3 : La possibilite de sessions en visioconference est disponible avec generation automatique de lien
- [ ] CA4 : La confidentialite est renforcee : les informations du client ne sont accessibles qu'au createur
- [ ] CA5 : Les durees typiques sont : 30 min, 1h, 1h30, 2h
- [ ] CA6 : La capacite est fixee a 1 (consultations individuelles)
- [ ] CA7 : Le createur peut definir des creneaux specifiques par type de consultation (ex: fiscalite le lundi, droit des affaires le mardi)

### Ecran(s) de reference
- Wireframe 03, Screen 2 — Creation session (adapte Conseil)

### Regles metier applicables
- R1 : Un creneau de consultation reserve = indisponible (capacite 1)
- R3 : Toute modification d'un creneau reserve necessite notification au client

### Notes d'implementation
- Le champ "Objet de la consultation" est visible uniquement par le createur (confidentiel)
- Pour la tarification horaire, le prix affiche au reservant correspond a la duree du creneau

---

## 8. Services a Domicile

### US-067 : Configuration session Services a Domicile
**En tant que** createur du secteur Services a Domicile
**Je veux** configurer une session d'intervention a domicile
**Afin de** permettre a mes clients de reserver mon intervention chez eux

### Criteres d'acceptation
- [ ] CA1 : Les creneaux sont definis en plages larges : matin (8h-12h), apres-midi (13h-18h), journee (8h-18h)
- [ ] CA2 : Un champ "Adresse d'intervention" est ajoute au formulaire reservant (obligatoire)
- [ ] CA3 : La reservation peut etre gratuite (paiement sur place, hors app)
- [ ] CA4 : Un champ "Description du besoin" est obligatoire dans le formulaire reservant
- [ ] CA5 : Le createur peut definir une zone d'intervention (ville, rayon en km)
- [ ] CA6 : La capacite est de 1 par plage horaire (une intervention a la fois)
- [ ] CA7 : Le service peut etre marque comme "Devis sur place" (pas de prix fixe)

### Ecran(s) de reference
- Wireframe 03, Screen 2 — Creation session (adapte Services a Domicile)

### Regles metier applicables
- R1 : Une plage horaire reservee est indisponible
- R8 : L'annulation d'une reservation gratuite libere le creneau sans remboursement

### Notes d'implementation
- Si reservation gratuite, le flux de paiement est saute (confirmation directe)
- L'adresse d'intervention doit etre validee (format ou geocodage)
- Afficher une indication "Paiement sur place" sur la page session

---

## 9. Tourisme & Loisirs

### US-068 : Configuration session Tourisme & Loisirs
**En tant que** createur du secteur Tourisme & Loisirs
**Je veux** configurer une session d'activite touristique ou de loisir
**Afin de** permettre aux clients de reserver des excursions et activites

### Criteres d'acceptation
- [ ] CA1 : La capacite est definie par groupe ou par sortie (ex: 20 personnes max par excursion)
- [ ] CA2 : Le tarif est configurable par personne ou par groupe
- [ ] CA3 : Un champ "Conditions / Recommandations" est disponible (ex: conditions meteo, equipement requis)
- [ ] CA4 : Un champ "Point de rendez-vous" est obligatoire (adresse ou coordonnees GPS)
- [ ] CA5 : Le reservant peut indiquer le nombre de participants lors de la reservation
- [ ] CA6 : Le prix total est calcule : prix par personne x nombre de participants (ou prix forfaitaire par groupe)
- [ ] CA7 : Le createur peut definir des dates specifiques (activite non recurrente, liee a la saison ou la meteo)
- [ ] CA8 : Les places restantes sont affichees en temps reel

### Ecran(s) de reference
- Wireframe 03, Screen 2 — Creation session (adapte Tourisme)

### Regles metier applicables
- R1 : Les places reservees sont deduites de la capacite totale du groupe
- R2 : Les places sont bloquees temporairement pendant le paiement

### Notes d'implementation
- La gestion multi-participants necessite un champ "Nombre de participants" dans le formulaire de reservation
- Le point de rendez-vous peut etre affiche sur une carte (integration Google Maps)
- Gerer le cas ou le nombre de participants depasse les places restantes (afficher une erreur)

---

## Resume des specificites par secteur

| Secteur | Calendrier | Capacite | Tarification | Champs specifiques |
|---------|-----------|----------|-------------|-------------------|
| Hotellerie | Continu (arrivee/depart) | Par chambre | A la nuitee | Type chambre, capacite chambre |
| Restauration | Creneaux horaires | Couverts/salle | Par personne ou table | Nb couverts, menu, salle |
| Medical/Sante | Creneaux horaires | 1 (individuel) | Par consultation | Notes medicales, lien visio auto |
| Beaute & Bien-etre | Creneaux adaptatifs | 1 (individuel) | Cumul services | Multi-services, duree cumulee |
| Sport & Fitness | Creneaux horaires | Elevee (collectif) | Unitaire ou pack | Places restantes, type coaching |
| Formation | Recurrent ou ponctuel | Variable | Par session | Format (en ligne/presentiel), supports |
| Conseil & Juridique | Creneaux horaires | 1 (individuel) | Horaire ou forfait | Objet consultation, confidentialite |
| Services a Domicile | Plages larges | 1 par plage | Gratuit ou devis | Adresse intervention, description besoin |
| Tourisme & Loisirs | Dates specifiques | Par groupe | Par personne ou groupe | Nb participants, point RDV, conditions |
