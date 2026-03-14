# Recherche et Filtres

## US-130 : Recherche par mot-cle
**En tant que** reservant
**Je veux** rechercher des sessions par mot-cle
**Afin de** trouver rapidement un service specifique

### Criteres d'acceptation
- [ ] CA1 : Une barre de recherche est accessible depuis l'accueil et la page de resultats
- [ ] CA2 : La recherche s'effectue sur : nom de session, nom de business, type de service, description
- [ ] CA3 : Les resultats s'affichent en temps reel pendant la saisie (debounce 300ms)
- [ ] CA4 : Si aucun resultat, un message "Aucun resultat pour [terme]" s'affiche
- [ ] CA5 : Les termes de recherche recents sont suggeres

### Ecran(s) de reference
- Wireframe 04, Resultats de recherche
- Ecran #17 — Resultats de Recherche / Filtres (specs section 6)

### Regles metier applicables
- Aucune

### Notes d'implementation
- Implementer une recherche full-text cote serveur (Algolia, ElasticSearch, ou Firebase)
- Debounce sur la saisie pour eviter les appels excessifs

---

## US-131 : Filtre par categorie
**En tant que** reservant
**Je veux** filtrer les resultats par categorie (secteur d'activite)
**Afin de** affiner ma recherche a un type de service precis

### Criteres d'acceptation
- [ ] CA1 : Un filtre "Categorie" est disponible sur la page de resultats
- [ ] CA2 : Les 9 secteurs sont listees comme options
- [ ] CA3 : Le filtre peut etre combine avec d'autres filtres (localisation, mot-cle)
- [ ] CA4 : Les resultats se mettent a jour instantanement lors du changement de filtre
- [ ] CA5 : Le nombre de resultats par categorie est affiche

### Ecran(s) de reference
- Wireframe 04, Resultats de recherche (section Filtres)

### Regles metier applicables
- Aucune

### Notes d'implementation
- Afficher les filtres dans une barre horizontale scrollable ou un bottom sheet

---

## US-132 : Filtre par localisation
**En tant que** reservant
**Je veux** filtrer les resultats par localisation
**Afin de** trouver des services proches de moi ou dans une ville specifique

### Criteres d'acceptation
- [ ] CA1 : Un filtre "Localisation" est disponible sur la page de resultats
- [ ] CA2 : Le reservant peut filtrer par : proximite GPS (rayon en km) ou par ville
- [ ] CA3 : Un selecteur de rayon est disponible (5 km, 10 km, 25 km, 50 km)
- [ ] CA4 : Un champ de saisie de ville est disponible avec autocompletion
- [ ] CA5 : Le filtre peut etre combine avec les autres filtres

### Ecran(s) de reference
- Wireframe 04, Resultats de recherche (section Filtres)

### Regles metier applicables
- Aucune

### Notes d'implementation
- Utiliser l'API Google Places pour l'autocompletion des villes

---

## US-133 : Affichage des resultats de recherche
**En tant que** reservant
**Je veux** voir les resultats de ma recherche sous forme de liste
**Afin de** comparer les sessions disponibles

### Criteres d'acceptation
- [ ] CA1 : Les resultats sont affiches sous forme de cartes (image, nom, createur, note, prix a partir de)
- [ ] CA2 : Le nombre total de resultats est affiche
- [ ] CA3 : Les resultats sont triables : pertinence, note, prix croissant, prix decroissant, distance
- [ ] CA4 : Chaque carte est cliquable et ouvre la page detail de la session
- [ ] CA5 : Un bouton favori (coeur) est disponible sur chaque carte
- [ ] CA6 : Le scroll infini charge les resultats supplementaires

### Ecran(s) de reference
- Wireframe 04, Resultats de recherche (4 resultats)
- Ecran #17 — Resultats de Recherche (specs section 6)

### Regles metier applicables
- Aucune

### Notes d'implementation
- Afficher un skeleton loader pendant le chargement des resultats
