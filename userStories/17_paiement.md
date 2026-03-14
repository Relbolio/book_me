# Paiement

## US-170 : Choix du moyen de paiement
**En tant que** reservant
**Je veux** choisir mon moyen de paiement
**Afin de** payer ma reservation avec le mode qui me convient

### Criteres d'acceptation
- [ ] CA1 : Deux options de paiement sont proposees : Mobile Money et Carte bancaire
- [ ] CA2 : Les options Mobile Money affichent les operateurs disponibles (Orange Money, MTN MoMo, Wave)
- [ ] CA3 : L'option Carte bancaire affiche les logos Visa et Mastercard
- [ ] CA4 : Le reservant selectionne une option avant de continuer
- [ ] CA5 : Le montant total a payer est affiche clairement

### Ecran(s) de reference
- Wireframe 04, Paiement
- Ecran #21 — Page Paiement (specs section 6)

### Regles metier applicables
- R2 : Le creneau est bloque temporairement pendant le processus de paiement

### Notes d'implementation
- Integrer un PSP (prestataire de paiement) supportant Mobile Money et carte bancaire
- Le PSP gere la tokenisation des donnees sensibles

---

## US-171 : Paiement par Mobile Money
**En tant que** reservant
**Je veux** payer par Mobile Money (Orange Money, MTN MoMo, Wave)
**Afin de** utiliser mon moyen de paiement habituel

### Criteres d'acceptation
- [ ] CA1 : Le reservant saisit son numero de telephone Mobile Money
- [ ] CA2 : Une demande de paiement est envoyee sur le telephone du reservant (USSD push)
- [ ] CA3 : Le reservant valide le paiement sur son telephone (PIN Mobile Money)
- [ ] CA4 : Un ecran d'attente affiche "En attente de validation..." avec un spinner
- [ ] CA5 : En cas de succes, la reservation est confirmee
- [ ] CA6 : En cas d'echec ou timeout (5 minutes), le creneau est libere et un message d'erreur s'affiche
- [ ] CA7 : Le reservant peut reessayer en cas d'echec

### Ecran(s) de reference
- Wireframe 04, Paiement (mode Mobile Money)

### Regles metier applicables
- R2 : Le creneau est bloque pendant le paiement (timeout configurable, defaut 5 min)
- R4 : La commission BookMe est prelevee automatiquement sur le montant recu

### Notes d'implementation
- Gerer les webhooks du PSP pour recevoir la confirmation de paiement en temps reel
- Implementer un mecanisme de retry en cas d'echec reseau

---

## US-172 : Paiement par carte bancaire
**En tant que** reservant
**Je veux** payer par carte bancaire (Visa / Mastercard)
**Afin de** utiliser ma carte pour la reservation

### Criteres d'acceptation
- [ ] CA1 : Un formulaire securise affiche les champs : numero de carte, date d'expiration, CVV
- [ ] CA2 : Le formulaire est fourni par le PSP (iframe ou SDK) — BookMe ne stocke jamais les donnees de carte
- [ ] CA3 : La validation 3D Secure est declenchee si necessaire
- [ ] CA4 : En cas de succes, la reservation est confirmee
- [ ] CA5 : En cas d'echec, un message d'erreur clair s'affiche (carte refusee, fonds insuffisants, etc.)
- [ ] CA6 : Le creneau est libere en cas d'echec apres timeout

### Ecran(s) de reference
- Wireframe 04, Paiement (mode Carte bancaire)

### Regles metier applicables
- R2 : Blocage temporaire du creneau pendant le paiement
- R4 : Commission automatique prelevee

### Notes d'implementation
- Utiliser le SDK du PSP pour le formulaire de carte (conformite PCI)
- Chiffrement TLS/SSL obligatoire

---

## US-173 : Reservation gratuite (sans paiement)
**En tant que** reservant
**Je veux** confirmer une reservation pour un service gratuit sans passer par le paiement
**Afin de** reserver rapidement

### Criteres d'acceptation
- [ ] CA1 : Si tous les services selectionnes sont gratuits (prix = 0), l'etape de paiement est sautee
- [ ] CA2 : Le bouton affiche "Confirmer la reservation" au lieu de "Payer"
- [ ] CA3 : La reservation est confirmee immediatement (ou mise en attente si confirmation manuelle)
- [ ] CA4 : Le reservant est redirige vers l'ecran de confirmation

### Ecran(s) de reference
- Wireframe 04, Formulaire de reservation → Confirmation (pas de page paiement)

### Regles metier applicables
- Aucune

### Notes d'implementation
- Le flux gratuit est courant pour le secteur "Services a Domicile" (paiement sur place)
