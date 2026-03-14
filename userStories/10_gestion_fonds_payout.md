# Gestion des Fonds et Payout

## US-100 : Affichage du solde disponible
**En tant que** createur
**Je veux** voir mon solde disponible
**Afin de** savoir combien d'argent je peux retirer

### Criteres d'acceptation
- [ ] CA1 : Le solde disponible est affiche en FCFA sur la page de gestion des fonds
- [ ] CA2 : Le solde est calcule : total des paiements recus - commissions BookMe - payouts effectues
- [ ] CA3 : Le solde est mis a jour en temps reel apres chaque transaction
- [ ] CA4 : Le montant en attente (reservations non encore confirmees) est affiche separement

### Ecran(s) de reference
- Wireframe 03, Screen 5 — Gestion fonds / Payout
- Ecran #14 — Gestion des Fonds / Payout (specs section 6)

### Regles metier applicables
- R4 : Les commissions BookMe (5-10%) sont prelevees automatiquement

### Notes d'implementation
- Afficher clairement la distinction entre solde disponible et solde en attente

---

## US-101 : Historique des paiements recus
**En tant que** createur
**Je veux** voir l'historique de tous les paiements recus
**Afin de** suivre mes transactions

### Criteres d'acceptation
- [ ] CA1 : La liste des transactions est affichee avec : date, montant, service, nom du reservant
- [ ] CA2 : Chaque transaction affiche le montant brut et la commission prelevee
- [ ] CA3 : Les transactions sont triees par date (plus recentes en premier)
- [ ] CA4 : Les transactions sont filtrables par periode
- [ ] CA5 : Le total de la periode filtree est affiche

### Ecran(s) de reference
- Wireframe 03, Screen 5 — Gestion fonds / Payout
- Ecran #14 — Gestion des Fonds / Payout (specs section 6)

### Regles metier applicables
- R4 : La commission prelevee est visible sur chaque transaction

### Notes d'implementation
- Pagination ou scroll infini pour les listes longues

---

## US-102 : Demande de payout
**En tant que** createur
**Je veux** demander un retrait de mes fonds
**Afin de** transferer l'argent vers mon compte Mobile Money ou bancaire

### Criteres d'acceptation
- [ ] CA1 : Un bouton "Demander un retrait" est disponible sur la page des fonds
- [ ] CA2 : Le createur peut choisir : Mobile Money (Orange Money, MTN MoMo, Wave) ou compte bancaire
- [ ] CA3 : Pour Mobile Money : saisie du numero de telephone du compte
- [ ] CA4 : Pour le compte bancaire : saisie des coordonnees bancaires (IBAN ou RIB)
- [ ] CA5 : Le montant du retrait est saisi par le createur (dans la limite du solde disponible)
- [ ] CA6 : Un solde minimum est requis pour effectuer un payout
- [ ] CA7 : Une commission de payout (1-2%) est prelevee et affichee clairement avant confirmation
- [ ] CA8 : Un ecran de confirmation recapitule les details avant validation

### Ecran(s) de reference
- Wireframe 03, Screen 5 — Gestion fonds / Payout
- Ecran #14 — Gestion des Fonds / Payout (specs section 6)

### Regles metier applicables
- R5 : Le payout est soumis a un solde minimum configurable par la plateforme

### Notes d'implementation
- Integrer le PSP (prestataire de paiement) pour les virements Mobile Money et bancaires
- Definir le solde minimum (ex: 5 000 FCFA) dans la configuration serveur

---

## US-103 : Suivi du statut des payouts
**En tant que** createur
**Je veux** suivre le statut de mes demandes de retrait
**Afin de** savoir quand l'argent sera recu

### Criteres d'acceptation
- [ ] CA1 : L'historique des payouts est affiche avec : date, montant, mode, statut
- [ ] CA2 : Les statuts possibles sont : en cours, effectue, echoue
- [ ] CA3 : Un code couleur distingue les statuts (orange = en cours, vert = effectue, rouge = echoue)
- [ ] CA4 : En cas d'echec, un message explicatif est affiche avec possibilite de reessayer

### Ecran(s) de reference
- Wireframe 03, Screen 5 — Gestion fonds / Payout
- Ecran #14 — Gestion des Fonds / Payout (specs section 6)

### Regles metier applicables
- Aucune

### Notes d'implementation
- Mettre en place un webhook cote serveur pour recevoir les mises a jour du PSP
- Notifier le createur par push quand le payout est effectue ou echoue
