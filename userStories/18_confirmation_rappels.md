# Confirmation & Rappels Automatiques

## US-180 : Ecran de confirmation de reservation
**En tant que** reservant
**Je veux** voir un ecran de confirmation apres ma reservation
**Afin de** savoir que ma reservation est bien enregistree

### Criteres d'acceptation
- [ ] CA1 : Un ecran de confirmation affiche un message de succes ("Reservation confirmee !")
- [ ] CA2 : Le recapitulatif complet est affiche : service(s), date, heure, prix, nom du createur
- [ ] CA3 : Une reference unique de reservation est generee et affichee
- [ ] CA4 : Le statut de la reservation est affiche (confirmee ou en attente de validation)
- [ ] CA5 : Un bouton "Voir mes reservations" redirige vers l'historique
- [ ] CA6 : Un bouton "Retour a l'accueil" est disponible
- [ ] CA7 : Pour les sessions en ligne/teleconsultation, le lien visio est affiche (ou sera envoye avant le RDV)

### Ecran(s) de reference
- Wireframe 04, Confirmation (avec checkmark vert)
- Ecran #22 — Confirmation Reservation (specs section 6)

### Regles metier applicables
- Aucune

### Notes d'implementation
- La reference est au format : BM-YYYYMMDD-XXXXX (ex: BM-20260314-A3K7F)

---

## US-181 : Notification push de confirmation
**En tant que** reservant
**Je veux** recevoir une notification push de confirmation
**Afin de** avoir une trace de ma reservation meme si je ferme l'application

### Criteres d'acceptation
- [ ] CA1 : Une notification push est envoyee au reservant apres confirmation du paiement
- [ ] CA2 : La notification contient : nom du service, date, heure
- [ ] CA3 : Le clic sur la notification ouvre le detail de la reservation dans l'app
- [ ] CA4 : Si le mode est "validation manuelle", la notification est envoyee apres validation par le createur

### Ecran(s) de reference
- Aucun ecran specifique (notification systeme)

### Regles metier applicables
- Aucune

### Notes d'implementation
- Utiliser FCM (Firebase Cloud Messaging) pour Android et APNs pour iOS

---

## US-182 : Rappel automatique avant le rendez-vous
**En tant que** reservant
**Je veux** recevoir un rappel automatique avant mon rendez-vous
**Afin de** ne pas oublier mon reservation

### Criteres d'acceptation
- [ ] CA1 : Une notification push de rappel est envoyee X heures avant le rendez-vous
- [ ] CA2 : Le delai de rappel est configurable par le createur (defaut : 24h avant)
- [ ] CA3 : Le rappel contient : nom du service, date, heure, lieu ou lien visio
- [ ] CA4 : Le createur recoit egalement un rappel pour ses reservations du jour
- [ ] CA5 : Le clic sur la notification ouvre le detail de la reservation

### Ecran(s) de reference
- Aucun ecran specifique (notification systeme)

### Regles metier applicables
- Aucune

### Notes d'implementation
- Planifier les notifications cote serveur (cron job ou cloud functions)
- Pour les teleconsultations (Medical, Formation, Conseil), le rappel inclut le lien visio
