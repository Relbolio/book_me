# Page d'Accueil Reservant

## US-120 : Affichage de la page d'accueil reservant
**En tant que** reservant
**Je veux** voir une page d'accueil avec des sessions a decouvrir
**Afin de** trouver facilement un service a reserver

### Criteres d'acceptation
- [ ] CA1 : La page d'accueil affiche une barre de recherche prominente en haut
- [ ] CA2 : Les 9 categories (secteurs d'activite) sont affichees sous forme de grille avec icones
- [ ] CA3 : Une section "A proximite" affiche les sessions proches de la localisation de l'utilisateur
- [ ] CA4 : Une section "En vedette" affiche les sessions populaires ou recentes
- [ ] CA5 : Chaque carte de session affiche : image, nom, createur, note, prix a partir de

### Ecran(s) de reference
- Wireframe 04, Accueil Reservant
- Ecran #16 — Accueil Reservant (specs section 6)

### Regles metier applicables
- Aucune

### Notes d'implementation
- Seules les sessions avec visibilite "publique" apparaissent
- L'ordre des sessions "A proximite" est base sur la distance GPS

---

## US-121 : Navigation par categories
**En tant que** reservant
**Je veux** cliquer sur une categorie pour voir les sessions correspondantes
**Afin de** explorer les services d'un secteur d'activite

### Criteres d'acceptation
- [ ] CA1 : Chaque categorie est cliquable (Hotellerie, Restauration, Medical, Beaute, Sport, Formation, Conseil, Services a Domicile, Tourisme)
- [ ] CA2 : Le clic redirige vers la page de resultats filtree par la categorie selectionnee
- [ ] CA3 : Le nom de la categorie est affiche en titre de la page de resultats

### Ecran(s) de reference
- Wireframe 04, Accueil Reservant (section Categories)
- Ecran #16 → Ecran #17

### Regles metier applicables
- Aucune

### Notes d'implementation
- Les categories affichent un compteur du nombre de sessions disponibles (optionnel)

---

## US-122 : Sessions a proximite (geolocalisation)
**En tant que** reservant
**Je veux** voir les sessions proches de ma position
**Afin de** trouver des services accessibles geographiquement

### Criteres d'acceptation
- [ ] CA1 : L'application demande la permission de geolocalisation
- [ ] CA2 : Les sessions sont triees par distance (plus proches en premier)
- [ ] CA3 : La distance approximative est affichee sur chaque carte
- [ ] CA4 : Si la geolocalisation est refusee, la section affiche un message invitant a l'activer
- [ ] CA5 : Les sessions sans adresse physique (en ligne uniquement) ne sont pas affichees dans cette section

### Ecran(s) de reference
- Wireframe 04, Accueil Reservant (section A proximite)

### Regles metier applicables
- Aucune

### Notes d'implementation
- Utiliser l'API de geolocalisation du device
- Rayon de recherche par defaut : 10 km (configurable)

---

## US-123 : Sessions en vedette
**En tant que** reservant
**Je veux** voir les sessions populaires ou mises en avant
**Afin de** decouvrir des services de qualite

### Criteres d'acceptation
- [ ] CA1 : Une section "En vedette" affiche les sessions les mieux notees ou les plus reservees
- [ ] CA2 : Les cartes affichent : image, nom, createur, note moyenne, nombre d'avis
- [ ] CA3 : Le clic sur une carte ouvre la page detail de la session
- [ ] CA4 : La section affiche entre 3 et 6 sessions

### Ecran(s) de reference
- Wireframe 04, Accueil Reservant (section En vedette)

### Regles metier applicables
- Aucune

### Notes d'implementation
- Algorithme de classement : combinaison note moyenne + nombre de reservations recentes
