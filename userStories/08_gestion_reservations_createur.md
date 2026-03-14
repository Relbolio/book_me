# Gestion des Reservations (Createur)

## US-080 : Vue liste des reservations
**En tant que** createur
**Je veux** voir la liste de toutes mes reservations
**Afin de** suivre l'activite de mon business

### Criteres d'acceptation
- [ ] CA1 : La liste des reservations est accessible depuis l'accueil createur
- [ ] CA2 : Chaque reservation affiche : nom du reservant, service, date, heure, statut
- [ ] CA3 : Les statuts possibles sont : en attente, confirmee, refusee, annulee, terminee
- [ ] CA4 : Les reservations sont filtables par statut
- [ ] CA5 : Les reservations sont triees par date (plus recentes en premier)
- [ ] CA6 : Un code couleur distingue les statuts (vert = confirmee, orange = en attente, rouge = annulee)

### Ecran(s) de reference
- Wireframe 03, Screen 1 — Accueil createur (apercu reservations du jour)
- Ecran #11 — Liste des Reservations (specs section 6)

### Regles metier applicables
- Aucune

### Notes d'implementation
- Pagination ou scroll infini pour les listes longues
- Implementer un pull-to-refresh pour actualiser la liste

---

## US-081 : Vue calendrier des reservations
**En tant que** createur
**Je veux** visualiser mes reservations sur un calendrier
**Afin de** avoir une vue d'ensemble de mon planning

### Criteres d'acceptation
- [ ] CA1 : Une vue calendrier est disponible en alternative a la vue liste
- [ ] CA2 : Les jours avec des reservations sont marques visuellement
- [ ] CA3 : Le clic sur un jour affiche les reservations du jour
- [ ] CA4 : Les reservations sont affichees avec un code couleur par statut
- [ ] CA5 : Le calendrier se met a jour en temps reel

### Ecran(s) de reference
- Ecran #11 — Liste des Reservations, vue calendrier (specs section 6)

### Regles metier applicables
- R1 : Les creneaux reserves sont visibles sur le calendrier

### Notes d'implementation
- Utiliser une librairie calendrier compatible (table_calendar ou equivalent)

---

## US-082 : Validation / Refus d'une reservation
**En tant que** createur (mode confirmation manuelle)
**Je veux** valider ou refuser une reservation en attente
**Afin de** controler qui peut reserver mes services

### Criteres d'acceptation
- [ ] CA1 : Les reservations en mode "validation manuelle" arrivent avec le statut "en attente"
- [ ] CA2 : Un bouton "Valider" confirme la reservation
- [ ] CA3 : Un bouton "Refuser" refuse la reservation avec un motif optionnel
- [ ] CA4 : La validation declenche une notification push au reservant ("Reservation confirmee")
- [ ] CA5 : Le refus declenche une notification push au reservant ("Reservation refusee") avec le motif
- [ ] CA6 : En cas de refus d'une reservation payante, le remboursement est automatique

### Ecran(s) de reference
- Ecran #12 — Detail d'une Reservation (specs section 6)

### Regles metier applicables
- R8 : Le refus d'une reservation payante declenche un remboursement integrale

### Notes d'implementation
- Le creneau reste bloque pendant la phase "en attente" pour eviter le double booking

---

## US-083 : Modification d'une reservation
**En tant que** createur
**Je veux** modifier la date/heure d'une reservation existante
**Afin de** reorganiser mon planning si necessaire

### Criteres d'acceptation
- [ ] CA1 : Le createur peut modifier la date et/ou l'heure d'une reservation confirmee
- [ ] CA2 : Le reservant recoit une notification avec les nouvelles informations
- [ ] CA3 : Le reservant peut accepter la modification ou annuler la reservation
- [ ] CA4 : L'ancien creneau est libere, le nouveau est bloque
- [ ] CA5 : Le createur ne peut pas modifier un creneau si la nouvelle date est deja passee

### Ecran(s) de reference
- Ecran #12 — Detail d'une Reservation (specs section 6)

### Regles metier applicables
- R3 : Le createur ne peut pas modifier un creneau reserve sans notification au reservant

### Notes d'implementation
- Implementer un flux de confirmation bilaterale (createur modifie → notification → reservant accepte/refuse)

---

## US-084 : Annulation d'une reservation par le createur
**En tant que** createur
**Je veux** annuler une reservation existante
**Afin de** gerer les imprevu de mon planning

### Criteres d'acceptation
- [ ] CA1 : Le createur peut annuler une reservation confirmee
- [ ] CA2 : Une notification est envoyee au reservant
- [ ] CA3 : Le creneau est libere et redevient disponible
- [ ] CA4 : Si la reservation etait payante, un remboursement integrale est effectue
- [ ] CA5 : Un motif d'annulation peut etre saisi (optionnel)

### Ecran(s) de reference
- Ecran #12 — Detail d'une Reservation (specs section 6)

### Regles metier applicables
- R8 : L'annulation par le createur declenche toujours un remboursement integrale (independamment du delai)

### Notes d'implementation
- L'annulation createur est differente de l'annulation reservant (toujours remboursement total)

---

## US-085 : Detail d'une reservation
**En tant que** createur
**Je veux** voir le detail complet d'une reservation
**Afin de** preparer la prestation

### Criteres d'acceptation
- [ ] CA1 : Le detail affiche : nom du reservant, telephone, service(s), date, heure, statut, montant
- [ ] CA2 : Les notes/commentaires du reservant sont visibles
- [ ] CA3 : Le statut du paiement est affiche (paye, en attente, rembourse)
- [ ] CA4 : Les actions disponibles sont affichees selon le statut (valider, refuser, modifier, annuler)
- [ ] CA5 : Un lien permet de contacter le reservant par telephone

### Ecran(s) de reference
- Ecran #12 — Detail d'une Reservation (specs section 6)

### Regles metier applicables
- Aucune

### Notes d'implementation
- Afficher l'historique des actions sur la reservation (cree, confirme, modifie, etc.)
