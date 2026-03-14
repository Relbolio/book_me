# Historique des Reservations (Reservant)

## US-190 : Affichage de la liste des reservations
**En tant que** reservant
**Je veux** voir l'historique de toutes mes reservations
**Afin de** suivre mes rendez-vous passes et a venir

### Criteres d'acceptation
- [ ] CA1 : La liste est accessible depuis la navigation principale (tab "Reservations")
- [ ] CA2 : Les reservations sont separees en deux onglets : "A venir" et "Passees"
- [ ] CA3 : Chaque reservation affiche : nom du service, createur, date, heure, statut
- [ ] CA4 : Les statuts affiches : confirmee, en attente, annulee, terminee
- [ ] CA5 : Un code couleur distingue les statuts
- [ ] CA6 : Les reservations sont triees par date (prochaines en premier pour "A venir", recentes en premier pour "Passees")

### Ecran(s) de reference
- Wireframe 04, Mes Reservations
- Ecran #23 — Mes Reservations (specs section 6)

### Regles metier applicables
- Aucune

### Notes d'implementation
- Pagination ou scroll infini pour les listes longues

---

## US-191 : Detail d'une reservation (reservant)
**En tant que** reservant
**Je veux** voir le detail complet d'une reservation
**Afin de** retrouver toutes les informations de mon rendez-vous

### Criteres d'acceptation
- [ ] CA1 : Le detail affiche : service(s), createur, date, heure, lieu/lien visio, prix, reference
- [ ] CA2 : Le statut actuel est affiche
- [ ] CA3 : Les informations de contact du createur sont accessibles
- [ ] CA4 : Pour les reservations en ligne, le lien visio est affiche
- [ ] CA5 : Un bouton "Annuler" est disponible (si dans le delai d'annulation)

### Ecran(s) de reference
- Wireframe 04, Mes Reservations (detail au clic)

### Regles metier applicables
- R8 : L'annulation dans le delai configure declenche un remboursement

### Notes d'implementation
- Afficher un compte a rebours avant le rendez-vous pour les reservations a venir

---

## US-192 : Re-reservation d'un service
**En tant que** reservant
**Je veux** re-reserver un service que j'ai deja utilise
**Afin de** gagner du temps pour une reservation recurrente

### Criteres d'acceptation
- [ ] CA1 : Un bouton "Re-reserver" est disponible sur les reservations terminees
- [ ] CA2 : Le clic ouvre la page de selection de creneau avec le service pre-selectionne
- [ ] CA3 : Les informations du formulaire sont pre-remplies avec les donnees precedentes

### Ecran(s) de reference
- Wireframe 04, Mes Reservations (action sur reservation passee)

### Regles metier applicables
- Aucune

### Notes d'implementation
- Verifier que la session est toujours active avant de proposer la re-reservation
