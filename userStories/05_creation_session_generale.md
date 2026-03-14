# Creation de Session — Flux Commun (4 Etapes)

## US-050 : Acces a la creation de session
**En tant que** createur
**Je veux** acceder a la creation d'une nouvelle session depuis l'accueil
**Afin de** proposer un service a mes clients

### Criteres d'acceptation
- [ ] CA1 : Un bouton "Creer une session" est visible sur l'accueil createur
- [ ] CA2 : Le clic ouvre un formulaire multi-etapes (4 etapes)
- [ ] CA3 : Un indicateur de progression affiche l'etape actuelle (1/4, 2/4, etc.)
- [ ] CA4 : L'utilisateur peut naviguer entre les etapes (suivant / precedent)
- [ ] CA5 : Les donnees saisies sont conservees lors de la navigation entre etapes

### Ecran(s) de reference
- Wireframe 03, Screen 1 — Accueil createur (bouton creation)
- Wireframe 03, Screen 2 — Creation session

### Regles metier applicables
- Aucune

### Notes d'implementation
- Sauvegarder le brouillon en local pour eviter la perte de donnees

---

## US-051 : Etape 1 — Informations generales
**En tant que** createur
**Je veux** renseigner les informations generales de ma session
**Afin de** decrire mon offre aux reservants

### Criteres d'acceptation
- [ ] CA1 : Champ "Nom de la session" (obligatoire, max 100 caracteres)
- [ ] CA2 : Champ "Description detaillee" (obligatoire, max 1000 caracteres)
- [ ] CA3 : Upload d'une image de couverture (optionnel mais recommande)
- [ ] CA4 : Selecteur de categorie / secteur d'activite (pre-rempli depuis le profil, modifiable)
- [ ] CA5 : Validation des champs obligatoires avant passage a l'etape 2

### Ecran(s) de reference
- Wireframe 03, Screen 2 — Creation session, Etape 1
- Ecran #6 — Creation Session Etape 1 (specs section 6)

### Regles metier applicables
- Aucune

### Notes d'implementation
- L'image de couverture suit les memes contraintes que le logo (JPG, PNG, WEBP, max 5 Mo)
- La categorie determine les champs specifiques des etapes suivantes

---

## US-052 : Etape 2 — Services proposes
**En tant que** createur
**Je veux** definir les services proposes dans ma session
**Afin que** les reservants puissent choisir ce qu'ils souhaitent reserver

### Criteres d'acceptation
- [ ] CA1 : Un bouton "Ajouter un service" permet de creer un nouveau service
- [ ] CA2 : Pour chaque service : nom (obligatoire), description (optionnel), duree en minutes (obligatoire), prix en FCFA (obligatoire, 0 si gratuit)
- [ ] CA3 : Au moins un service doit etre ajoute pour valider l'etape
- [ ] CA4 : Les services peuvent etre reordonnes par glisser-deposer
- [ ] CA5 : Un service peut etre modifie ou supprime
- [ ] CA6 : Le prix peut etre defini comme "Gratuit" (0 FCFA)

### Ecran(s) de reference
- Wireframe 03, Screen 2 — Creation session, Etape 2
- Ecran #7 — Creation Session Etape 2 (specs section 6)

### Regles metier applicables
- Aucune

### Notes d'implementation
- Afficher un recapitulatif des services en bas de l'ecran (nombre de services, fourchette de prix)

---

## US-053 : Etape 3 — Creneaux et horaires
**En tant que** createur
**Je veux** configurer mes disponibilites
**Afin que** les reservants puissent reserver sur mes creneaux disponibles

### Criteres d'acceptation
- [ ] CA1 : Un calendrier hebdomadaire permet de selectionner les jours ouvrables
- [ ] CA2 : Pour chaque jour actif, des horaires de debut et de fin sont configurables
- [ ] CA3 : La duree des creneaux est calculee automatiquement selon le service (ou personnalisable)
- [ ] CA4 : Les jours de repos / indisponibilites peuvent etre marques
- [ ] CA5 : Un apercu des creneaux generes est affiche
- [ ] CA6 : Les creneaux sont generes automatiquement selon l'horaire et la duree

### Ecran(s) de reference
- Wireframe 03, Screen 2 — Creation session, Etape 3
- Ecran #8 — Creation Session Etape 3 (specs section 6)

### Regles metier applicables
- R1 : Les creneaux sont independants — un creneau reserve n'affecte pas les autres (sauf si capacite > 1)

### Notes d'implementation
- Si plusieurs services ont des durees differentes, utiliser la duree du service le plus long ou permettre au createur de definir une duree de creneau personnalisee
- Gerer les fuseaux horaires (par defaut : fuseau local du createur)

---

## US-054 : Etape 4 — Configuration avancee
**En tant que** createur
**Je veux** configurer les parametres avances de ma session
**Afin de** personnaliser l'experience de reservation

### Criteres d'acceptation
- [ ] CA1 : Champ capacite par creneau (1 = individuel, N = collectif, min 1, max 500)
- [ ] CA2 : Selecteur type de reservation : presentiel / en ligne / hybride
- [ ] CA3 : Si "en ligne" ou "hybride" : un lien visio est genere automatiquement ou saisi manuellement
- [ ] CA4 : Politique d'annulation configurable (delai : 24h, 48h, 72h, ou personnalise)
- [ ] CA5 : Mode de confirmation : instantane (auto) ou validation manuelle par le createur
- [ ] CA6 : Visibilite : publique (visible dans l'exploration) ou privee (lien direct uniquement)
- [ ] CA7 : Un recapitulatif complet de la session est affiche avant la publication

### Ecran(s) de reference
- Wireframe 03, Screen 2 — Creation session, Etape 4
- Ecran #9 — Creation Session Etape 4 (specs section 6)

### Regles metier applicables
- R8 : La politique d'annulation definie ici s'applique a toutes les reservations de cette session

### Notes d'implementation
- La visibilite "privee" signifie que la session n'apparait pas dans les resultats de recherche ni sur la page d'accueil reservant
- Pour le type "en ligne", generer un lien visio unique par reservation (ou utiliser le lien par defaut du profil)

---

## US-055 : Publication de la session
**En tant que** createur
**Je veux** publier ma session apres avoir complete les 4 etapes
**Afin de** la rendre accessible aux reservants

### Criteres d'acceptation
- [ ] CA1 : Un bouton "Publier" est disponible apres validation de l'etape 4
- [ ] CA2 : Un lien unique est genere automatiquement pour la session
- [ ] CA3 : La session apparait dans la liste "Mes sessions" sur l'accueil createur
- [ ] CA4 : Si visibilite publique, la session est indexee dans l'exploration
- [ ] CA5 : Un ecran de confirmation affiche le lien et les options de partage
- [ ] CA6 : La session peut etre modifiee apres publication

### Ecran(s) de reference
- Wireframe 03, Screen 2 (fin du flow) → Screen 3 (Detail + Partage)
- Ecran #10 — Detail Session + Partage (specs section 6)

### Regles metier applicables
- R9 : Le lien unique est permanent — la modification de la session ne change pas le lien

### Notes d'implementation
- Le lien genere doit suivre le format : `bookme.app/s/{session_id}` ou equivalent
- Generer simultanement le QR code associe au lien
