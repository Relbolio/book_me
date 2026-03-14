# Avis et Notations

## US-210 : Invitation a laisser un avis
**En tant que** reservant
**Je veux** recevoir une invitation a noter ma prestation apres le rendez-vous
**Afin de** partager mon experience

### Criteres d'acceptation
- [ ] CA1 : Une notification push est envoyee apres la date et l'heure de la prestation
- [ ] CA2 : La notification invite le reservant a laisser un avis
- [ ] CA3 : Le clic sur la notification ouvre le formulaire d'avis
- [ ] CA4 : La notification n'est envoyee que pour les reservations au statut "terminee"
- [ ] CA5 : La notification est envoyee 1h apres la fin prevue de la prestation

### Ecran(s) de reference
- Aucun ecran specifique (notification systeme)

### Regles metier applicables
- R6 : Un avis ne peut etre laisse qu'apres la date et l'heure de la prestation

### Notes d'implementation
- Planifier la notification cote serveur (date de fin de prestation + 1h)

---

## US-211 : Saisie d'un avis
**En tant que** reservant
**Je veux** noter et commenter la prestation
**Afin de** aider les futurs reservants dans leur choix

### Criteres d'acceptation
- [ ] CA1 : Un selecteur d'etoiles (1 a 5) permet de donner une note
- [ ] CA2 : Un champ texte libre permet d'ajouter un commentaire (optionnel, max 500 caracteres)
- [ ] CA3 : La note est obligatoire, le commentaire est optionnel
- [ ] CA4 : Un apercu de l'avis est affiche avant validation
- [ ] CA5 : Un bouton "Publier" soumet l'avis
- [ ] CA6 : Un message de confirmation s'affiche apres publication ("Merci pour votre avis !")

### Ecran(s) de reference
- Wireframe 04, Laisser un avis
- Ecran #25 — Laisser un Avis (specs section 6)

### Regles metier applicables
- R6 : Avis post-prestation uniquement
- R7 : Un seul avis par reservation (le bouton "Laisser un avis" n'apparait pas si deja note)

### Notes d'implementation
- Stocker l'avis avec : reservation_id, note, commentaire, date de publication

---

## US-212 : Affichage des avis sur la page session
**En tant que** reservant
**Je veux** lire les avis des autres clients sur une session
**Afin de** evaluer la qualite du service avant de reserver

### Criteres d'acceptation
- [ ] CA1 : Les avis sont affiches sur la page detail de la session
- [ ] CA2 : Chaque avis affiche : nom du reservant, note (etoiles), commentaire, date
- [ ] CA3 : La note moyenne est affichee en haut avec le nombre total d'avis
- [ ] CA4 : Les avis sont tries par date (plus recents en premier)
- [ ] CA5 : Un lien "Voir tous les avis" permet de consulter la liste complete

### Ecran(s) de reference
- Wireframe 04, Page Session (section Avis)

### Regles metier applicables
- R6 : Seuls les avis post-prestation sont affiches
- R7 : Un seul avis par reservation

### Notes d'implementation
- Afficher les 3 derniers avis sur la page session, le reste en page separee

---

## US-213 : Recalcul de la note moyenne
**En tant que** systeme
**Je veux** recalculer la note moyenne a chaque nouvel avis
**Afin de** afficher une note toujours a jour

### Criteres d'acceptation
- [ ] CA1 : La note moyenne est recalculee automatiquement apres chaque nouvel avis
- [ ] CA2 : La note est arrondie a 1 decimale (ex: 4.3)
- [ ] CA3 : La note moyenne est affichee sur : la page session, le profil createur, les cartes de resultats
- [ ] CA4 : Le nombre total d'avis est mis a jour simultanement

### Ecran(s) de reference
- Tous les ecrans affichant la note (Page Session, Profil Createur, Cartes)

### Regles metier applicables
- R6, R7

### Notes d'implementation
- Formule : somme des notes / nombre d'avis
- Mettre en cache la note moyenne pour eviter les recalculs couteux
