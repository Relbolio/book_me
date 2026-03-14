# Gestion des Favoris

## US-200 : Ajout d'une session aux favoris
**En tant que** reservant
**Je veux** ajouter une session a mes favoris
**Afin de** la retrouver facilement plus tard

### Criteres d'acceptation
- [ ] CA1 : Un bouton favori (icone coeur) est disponible sur chaque carte de session et sur la page detail
- [ ] CA2 : Le clic sur le coeur ajoute la session aux favoris (coeur rempli)
- [ ] CA3 : Un second clic retire la session des favoris (coeur vide)
- [ ] CA4 : Un feedback visuel confirme l'ajout (animation du coeur)
- [ ] CA5 : L'etat du favori est synchronise entre les differentes vues (liste, detail, favoris)

### Ecran(s) de reference
- Wireframe 04, Resultats de recherche (coeur sur cartes)
- Wireframe 04, Page Session (coeur en haut)

### Regles metier applicables
- Aucune

### Notes d'implementation
- L'ajout aux favoris necessite d'etre connecte (sinon invitation a se connecter)

---

## US-201 : Consultation de la liste des favoris
**En tant que** reservant
**Je veux** voir la liste de mes sessions favorites
**Afin de** acceder rapidement aux services que j'apprecie

### Criteres d'acceptation
- [ ] CA1 : La liste des favoris est accessible depuis la navigation principale ou le profil
- [ ] CA2 : Les sessions favorites sont affichees sous forme de cartes (image, nom, createur, note)
- [ ] CA3 : Le clic sur une carte ouvre la page detail de la session
- [ ] CA4 : Un message s'affiche si la liste est vide ("Aucun favori pour le moment")
- [ ] CA5 : Les sessions inactives ou supprimees sont marquees visuellement

### Ecran(s) de reference
- Wireframe 04, Mes Favoris
- Ecran #24 — Mes Favoris (specs section 6)

### Regles metier applicables
- Aucune

### Notes d'implementation
- Stocker les favoris cote serveur pour la synchronisation multi-device

---

## US-202 : Suppression d'un favori
**En tant que** reservant
**Je veux** retirer une session de mes favoris
**Afin de** garder ma liste de favoris pertinente

### Criteres d'acceptation
- [ ] CA1 : Le clic sur le coeur rempli retire la session des favoris
- [ ] CA2 : La session disparait de la liste des favoris
- [ ] CA3 : L'action est reversible (re-clic pour re-ajouter)
- [ ] CA4 : Aucune confirmation n'est demandee pour la suppression d'un favori

### Ecran(s) de reference
- Wireframe 04, Mes Favoris

### Regles metier applicables
- Aucune

### Notes d'implementation
- Mise a jour en temps reel de la liste apres suppression
