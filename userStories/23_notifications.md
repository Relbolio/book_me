# Notifications Push

## US-230 : Notification nouvelle reservation (createur)
**En tant que** createur
**Je veux** recevoir une notification quand un reservant effectue une reservation
**Afin de** etre informe en temps reel de l'activite de mon business

### Criteres d'acceptation
- [ ] CA1 : Une notification push est envoyee au createur a chaque nouvelle reservation
- [ ] CA2 : La notification contient : nom du reservant, service, date, heure
- [ ] CA3 : Le clic ouvre le detail de la reservation
- [ ] CA4 : Si mode "validation manuelle", la notification invite a valider ou refuser

### Ecran(s) de reference
- Aucun ecran specifique (notification systeme)

### Regles metier applicables
- Aucune

### Notes d'implementation
- Utiliser FCM (Android) et APNs (iOS)

---

## US-231 : Notification confirmation / refus (reservant)
**En tant que** reservant
**Je veux** recevoir une notification quand le createur valide ou refuse ma reservation
**Afin de** savoir si mon rendez-vous est confirme

### Criteres d'acceptation
- [ ] CA1 : Notification de confirmation : "Votre reservation chez [createur] est confirmee pour le [date] a [heure]"
- [ ] CA2 : Notification de refus : "Votre reservation chez [createur] a ete refusee" + motif si fourni
- [ ] CA3 : Le clic ouvre le detail de la reservation
- [ ] CA4 : La notification est envoyee uniquement pour les sessions en mode "validation manuelle"

### Ecran(s) de reference
- Aucun ecran specifique (notification systeme)

### Regles metier applicables
- Aucune

### Notes d'implementation
- En mode confirmation instantanee, seule la notification de confirmation est envoyee (US-181)

---

## US-232 : Notification rappel avant rendez-vous (reservant + createur)
**En tant que** reservant ou createur
**Je veux** recevoir un rappel avant le rendez-vous
**Afin de** me preparer a temps

### Criteres d'acceptation
- [ ] CA1 : Le reservant recoit un rappel X heures avant (defaut : 24h)
- [ ] CA2 : Le createur recoit un rappel pour ses rendez-vous du lendemain
- [ ] CA3 : Le rappel contient : service, date, heure, lieu ou lien visio
- [ ] CA4 : Le delai de rappel est configurable par le createur dans la session

### Ecran(s) de reference
- Aucun ecran specifique (notification systeme)

### Regles metier applicables
- Aucune

### Notes d'implementation
- Identique a US-182 mais documente ici pour exhaustivite du catalogue de notifications

---

## US-233 : Notification d'annulation (reservant + createur)
**En tant que** reservant ou createur
**Je veux** etre notifie quand une reservation est annulee
**Afin de** reorganiser mon planning

### Criteres d'acceptation
- [ ] CA1 : Si le createur annule : le reservant recoit "Votre reservation chez [createur] a ete annulee"
- [ ] CA2 : Si le reservant annule : le createur recoit "[Reservant] a annule sa reservation du [date] a [heure]"
- [ ] CA3 : Le motif d'annulation est inclus si fourni
- [ ] CA4 : Le clic ouvre le detail de la reservation annulee

### Ecran(s) de reference
- Aucun ecran specifique (notification systeme)

### Regles metier applicables
- R8 : L'annulation declenche les regles de remboursement selon la politique

### Notes d'implementation
- La notification d'annulation est envoyee simultanement a l'annulation

---

## US-234 : Notification de modification (reservant)
**En tant que** reservant
**Je veux** etre notifie quand le createur modifie ma reservation
**Afin de** accepter ou refuser la modification

### Criteres d'acceptation
- [ ] CA1 : Le reservant recoit une notification avec les nouvelles date/heure proposees
- [ ] CA2 : La notification contient un bouton "Accepter" et "Annuler"
- [ ] CA3 : L'acceptation confirme la modification
- [ ] CA4 : Le refus annule la reservation (avec remboursement si applicable)

### Ecran(s) de reference
- Aucun ecran specifique (notification systeme)

### Regles metier applicables
- R3 : Le createur ne peut modifier un creneau reserve sans notification au reservant

### Notes d'implementation
- Implementer des actions dans la notification (actionable notifications)

---

## US-235 : Gestion des permissions de notification
**En tant que** utilisateur
**Je veux** accepter ou refuser les notifications push
**Afin de** controler les alertes que je recois

### Criteres d'acceptation
- [ ] CA1 : L'application demande la permission de notification au premier lancement
- [ ] CA2 : Si refuse, un message explique l'importance des notifications et redirige vers les parametres systeme
- [ ] CA3 : Les notifications fonctionnent sur iOS (APNs) et Android (FCM)
- [ ] CA4 : Le token de notification est enregistre cote serveur

### Ecran(s) de reference
- Aucun ecran specifique (dialogue systeme)

### Regles metier applicables
- Aucune

### Notes d'implementation
- Demander la permission apres l'onboarding (pas au tout premier ecran)
