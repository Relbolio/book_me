# Parcours Reservant Web Responsive

> Ce parcours couvre les 5 ecrans de la page web responsive accessible sans installation de l'application.
> Il est active lorsqu'un reservant clique sur un lien partage et que l'app BookMe n'est pas installee.

---

## US-250 : Page session web
**En tant que** reservant sans l'application
**Je veux** voir les details d'une session sur une page web responsive
**Afin de** decouvrir le service et decider de reserver

### Criteres d'acceptation
- [ ] CA1 : La page web affiche les memes informations que l'app : nom, description, image, createur, services, horaires, prix, avis, localisation
- [ ] CA2 : La page est responsive (optimisee mobile-first, mais lisible sur desktop et tablette)
- [ ] CA3 : Le temps de chargement est inferieur a 3 secondes sur une connexion 3G
- [ ] CA4 : Un bouton "Reserver" est visible et bien positionne
- [ ] CA5 : La note moyenne et les avis sont affiches
- [ ] CA6 : Un bandeau invite a telecharger l'application (lien vers les stores)
- [ ] CA7 : La page fonctionne sans JavaScript critique (contenu rendu cote serveur ou SSR)

### Ecran(s) de reference
- Wireframe 05, Page Session Web
- Ecran #27 — Page Session Web (specs section 6)

### Regles metier applicables
- R10 : Deep linking — si l'app est installee, redirection vers l'app ; sinon page web

### Notes d'implementation
- Utiliser le rendu cote serveur (SSR) ou la generation statique pour le SEO et la performance
- Ajouter les meta tags Open Graph pour les previsualisations dans les messageries (WhatsApp, Facebook)
- La page doit fonctionner sans compte utilisateur

---

## US-251 : Selection creneau web
**En tant que** reservant sur la page web
**Je veux** selectionner un service et un creneau depuis le navigateur
**Afin de** reserver sans installer l'application

### Criteres d'acceptation
- [ ] CA1 : Un calendrier interactif web affiche les dates avec disponibilites
- [ ] CA2 : Le reservant peut selectionner un ou plusieurs services
- [ ] CA3 : Les creneaux disponibles pour la date selectionnee sont affiches
- [ ] CA4 : Le recapitulatif (services, date, heure, duree, prix) est affiche en temps reel
- [ ] CA5 : Un bouton "Continuer" passe au formulaire
- [ ] CA6 : L'experience est identique a l'app mobile (memes donnees, memes regles)

### Ecran(s) de reference
- Wireframe 05, Selection Creneau Web
- Ecran #28 — Selection Creneau Web (specs section 6)

### Regles metier applicables
- R1 : Les creneaux reserves sont indisponibles (meme logique que l'app)
- R2 : Le blocage temporaire pendant le paiement s'applique aussi sur le web

### Notes d'implementation
- Utiliser la meme API que l'app mobile pour les disponibilites
- Adapter le calendrier au format web (responsive, touch-friendly)

---

## US-252 : Formulaire reservation web
**En tant que** reservant sur la page web
**Je veux** remplir mes informations pour finaliser la reservation
**Afin de** completer le processus de reservation depuis le navigateur

### Criteres d'acceptation
- [ ] CA1 : Le formulaire affiche : nom complet, numero de telephone, notes/commentaires
- [ ] CA2 : Les champs specifiques par secteur sont affiches (meme logique que l'app)
- [ ] CA3 : Le reservant peut continuer en tant qu'invite (pas de creation de compte obligatoire)
- [ ] CA4 : Un lien "Creer un compte" est propose (optionnel) pour sauvegarder la reservation dans l'historique
- [ ] CA5 : Le recapitulatif complet est affiche avant passage au paiement
- [ ] CA6 : Validation des champs avant soumission

### Ecran(s) de reference
- Wireframe 05, Formulaire Reservation Web
- Ecran #29 — Formulaire Reservation Web (specs section 6)

### Regles metier applicables
- Aucune

### Notes d'implementation
- La reservation en mode invite ne cree pas de compte — les informations sont liees a la reservation uniquement
- Si le reservant cree un compte, associer la reservation au compte

---

## US-253 : Paiement web
**En tant que** reservant sur la page web
**Je veux** payer ma reservation depuis le navigateur
**Afin de** finaliser ma reservation sans l'application

### Criteres d'acceptation
- [ ] CA1 : Les memes modes de paiement sont disponibles : Mobile Money et Carte bancaire
- [ ] CA2 : Mobile Money : saisie du numero, envoi de la demande USSD, ecran d'attente
- [ ] CA3 : Carte bancaire : formulaire securise du PSP (iframe), validation 3D Secure
- [ ] CA4 : Le creneau est bloque temporairement pendant le paiement
- [ ] CA5 : En cas de succes : redirection vers la page de confirmation
- [ ] CA6 : En cas d'echec : message d'erreur avec possibilite de reessayer
- [ ] CA7 : La page de paiement est securisee (HTTPS obligatoire, badge de securite visible)

### Ecran(s) de reference
- Wireframe 05, Paiement Web
- Ecran #30 — Paiement Web (specs section 6)

### Regles metier applicables
- R2 : Blocage temporaire du creneau pendant le paiement (timeout identique a l'app)
- R4 : Commission automatique prelevee

### Notes d'implementation
- Utiliser le meme PSP et les memes APIs que l'app mobile
- Assurer la compatibilite avec les navigateurs mobiles courants (Chrome, Safari, Samsung Internet)

---

## US-254 : Confirmation reservation web
**En tant que** reservant sur la page web
**Je veux** voir la confirmation de ma reservation sur la page web
**Afin de** savoir que ma reservation est enregistree

### Criteres d'acceptation
- [ ] CA1 : Un ecran de confirmation affiche : "Reservation confirmee !" avec un visuel de succes
- [ ] CA2 : Le recapitulatif complet est affiche : service, date, heure, prix, reference
- [ ] CA3 : La reference de reservation est affichee (meme format que l'app : BM-YYYYMMDD-XXXXX)
- [ ] CA4 : Un bouton "Telecharger l'application" invite le reservant a installer BookMe
- [ ] CA5 : Un lien permet de sauvegarder les details (copier ou partager)
- [ ] CA6 : Pour les sessions en ligne, le lien visio est affiche ou un message indique qu'il sera envoye

### Ecran(s) de reference
- Wireframe 05, Confirmation Web
- Ecran #31 — Confirmation Web (specs section 6)

### Regles metier applicables
- Aucune

### Notes d'implementation
- Ajouter un call-to-action prominent pour telecharger l'app (deeplink vers les stores)
- Si le reservant a cree un compte, l'inviter a se connecter dans l'app pour retrouver sa reservation
