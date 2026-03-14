# Page Detail Session (Reservant App)

## US-140 : Affichage des informations de la session
**En tant que** reservant
**Je veux** voir les details complets d'une session
**Afin de** decider si je veux reserver ce service

### Criteres d'acceptation
- [ ] CA1 : Le nom de la session et du createur sont affiches en haut
- [ ] CA2 : L'image de couverture est affichee en grand format
- [ ] CA3 : Le logo/photo du createur est visible
- [ ] CA4 : La description du business et de la session sont affichees
- [ ] CA5 : La note moyenne et le nombre d'avis sont affichees
- [ ] CA6 : La localisation (adresse ou "En ligne") est indiquee
- [ ] CA7 : Un bouton "Reserver" est visible et accessible

### Ecran(s) de reference
- Wireframe 04, Page Session (detail)
- Ecran #18 — Page Session (specs section 6)

### Regles metier applicables
- Aucune

### Notes d'implementation
- L'image de couverture peut etre swipeable si plusieurs images (V1 : une seule image)

---

## US-141 : Affichage de la liste des services
**En tant que** reservant
**Je veux** voir la liste des services proposes dans la session
**Afin de** choisir le service qui me convient

### Criteres d'acceptation
- [ ] CA1 : La liste des services est affichee avec : nom, duree, prix
- [ ] CA2 : Les services sont affiches dans l'ordre defini par le createur
- [ ] CA3 : Les services gratuits affichent "Gratuit" au lieu du prix
- [ ] CA4 : Chaque service est cliquable pour voir sa description detaillee

### Ecran(s) de reference
- Wireframe 04, Page Session (section Services)

### Regles metier applicables
- Aucune

### Notes d'implementation
- Afficher la duree en format lisible (ex: "1h30" au lieu de "90 min")

---

## US-142 : Affichage des creneaux disponibles
**En tant que** reservant
**Je veux** voir les creneaux disponibles pour la session
**Afin de** identifier les dates et heures ou je peux reserver

### Criteres d'acceptation
- [ ] CA1 : Les prochains creneaux disponibles sont affiches sous forme de tags/badges
- [ ] CA2 : Les creneaux passes ou complets ne sont pas affiches
- [ ] CA3 : Un lien "Voir tous les creneaux" ouvre le calendrier interactif complet

### Ecran(s) de reference
- Wireframe 04, Page Session (section Creneaux disponibles)

### Regles metier applicables
- R1 : Seuls les creneaux avec des places disponibles sont affiches

### Notes d'implementation
- Afficher les 5-6 prochains creneaux disponibles pour donner un apercu rapide

---

## US-143 : Affichage des avis sur la session
**En tant que** reservant
**Je veux** lire les avis des autres clients
**Afin de** me faire une idee de la qualite du service

### Criteres d'acceptation
- [ ] CA1 : La note moyenne est affichee avec le nombre total d'avis
- [ ] CA2 : Les derniers avis sont affiches (nom, note, commentaire, date)
- [ ] CA3 : Un lien "Voir tous les avis" ouvre la liste complete
- [ ] CA4 : Les avis sont tries par date (plus recents en premier)

### Ecran(s) de reference
- Wireframe 04, Page Session (section Avis)

### Regles metier applicables
- R6 : Seuls les avis post-prestation sont affiches
- R7 : Un seul avis par reservation

### Notes d'implementation
- Afficher les 3 derniers avis sur la page session, avec un lien pour voir tous les avis
