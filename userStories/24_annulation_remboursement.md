# Annulation et Politique de Remboursement

## US-240 : Annulation par le reservant dans le delai
**En tant que** reservant
**Je veux** annuler ma reservation dans le delai autorise
**Afin de** obtenir un remboursement integral

### Criteres d'acceptation
- [ ] CA1 : Un bouton "Annuler" est disponible sur le detail de la reservation
- [ ] CA2 : Le bouton n'est actif que si le delai d'annulation n'est pas depasse
- [ ] CA3 : Le delai d'annulation est affiche clairement (ex: "Annulation gratuite jusqu'a 24h avant")
- [ ] CA4 : Une confirmation est demandee avant annulation ("Etes-vous sur ?")
- [ ] CA5 : Si dans le delai : le remboursement est automatique et integrale
- [ ] CA6 : Le creneau est libere et redevient disponible
- [ ] CA7 : Le createur est notifie de l'annulation
- [ ] CA8 : Le statut de la reservation passe a "annulee"

### Ecran(s) de reference
- Wireframe 04, Mes Reservations (action annuler)

### Regles metier applicables
- R8 : Annulation dans le delai → remboursement automatique integrale

### Notes d'implementation
- Le remboursement est effectue sur le meme moyen de paiement utilise lors de la reservation
- Declencher le remboursement via l'API du PSP

---

## US-241 : Annulation par le reservant hors delai
**En tant que** reservant
**Je veux** etre informe si j'annule apres le delai autorise
**Afin de** comprendre les consequences financieres

### Criteres d'acceptation
- [ ] CA1 : Si le delai est depasse, un avertissement s'affiche : "Le delai d'annulation est depasse. Aucun remboursement ne sera effectue."
- [ ] CA2 : Le reservant peut quand meme annuler apres confirmation
- [ ] CA3 : Aucun remboursement n'est effectue (ou remboursement partiel selon la politique du createur)
- [ ] CA4 : Le creneau est libere
- [ ] CA5 : Le createur est notifie

### Ecran(s) de reference
- Wireframe 04, Mes Reservations (action annuler, hors delai)

### Regles metier applicables
- R8 : Annulation hors delai → pas de remboursement (ou partiel selon politique)

### Notes d'implementation
- La politique est definie par le createur lors de la creation de session (US-054)

---

## US-242 : Affichage de la politique d'annulation
**En tant que** reservant
**Je veux** voir la politique d'annulation avant de reserver
**Afin de** connaitre les conditions en cas d'annulation

### Criteres d'acceptation
- [ ] CA1 : La politique d'annulation est affichee sur la page detail de la session
- [ ] CA2 : Le delai est clairement indique (ex: "Annulation gratuite jusqu'a 24h avant")
- [ ] CA3 : La politique est rappellee dans le recapitulatif avant paiement
- [ ] CA4 : Si pas de politique definie, un texte par defaut s'affiche ("Annulation gratuite jusqu'a 24h avant le rendez-vous")

### Ecran(s) de reference
- Wireframe 04, Page Session (section politique)
- Wireframe 04, Formulaire (recapitulatif)

### Regles metier applicables
- R8 : La politique est configurable par le createur

### Notes d'implementation
- Stocker la politique au niveau de la session (pas au niveau global)

---

## US-243 : Remboursement automatique
**En tant que** systeme
**Je veux** effectuer les remboursements automatiquement
**Afin de** garantir le respect de la politique d'annulation

### Criteres d'acceptation
- [ ] CA1 : Le remboursement est declenche automatiquement en cas d'annulation dans le delai
- [ ] CA2 : Le remboursement est effectue sur le meme moyen de paiement initial
- [ ] CA3 : Le montant rembourse est le montant total paye par le reservant
- [ ] CA4 : Le createur voit le remboursement dans son historique de transactions
- [ ] CA5 : Le solde du createur est ajuste en consequence
- [ ] CA6 : Le reservant recoit une notification de remboursement avec le montant

### Ecran(s) de reference
- Aucun ecran specifique (processus automatique)

### Regles metier applicables
- R4 : Les commissions BookMe sont egalement remboursees (pas de commission sur transaction annulee)
- R8 : Remboursement integral si dans le delai

### Notes d'implementation
- Utiliser l'API de remboursement du PSP
- Gerer les cas d'echec de remboursement (notification admin + retry)
