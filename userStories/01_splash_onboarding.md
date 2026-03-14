# Splash Screen & Onboarding

## US-010 : Affichage du Splash Screen
**En tant que** utilisateur
**Je veux** voir le logo BookMe au lancement de l'application
**Afin de** savoir que l'application est en cours de chargement

### Criteres d'acceptation
- [ ] CA1 : Le logo BookMe s'affiche au centre de l'ecran
- [ ] CA2 : Le splash screen dure entre 2 et 3 secondes
- [ ] CA3 : Une animation de chargement est visible (spinner ou barre de progression)
- [ ] CA4 : Apres le splash, l'utilisateur est redirige vers l'onboarding (premiere ouverture) ou la page d'accueil (si deja connecte)

### Ecran(s) de reference
- Ecran #1 — Splash Screen (specs section 6)

### Regles metier applicables
- Aucune

### Notes d'implementation
- Verifier si l'utilisateur a un token JWT valide pour determiner la redirection
- Precharger les donnees essentielles pendant le splash screen

---

## US-011 : Parcours Onboarding (premiere ouverture)
**En tant que** nouvel utilisateur
**Je veux** decouvrir les fonctionnalites cles de BookMe via des ecrans de presentation
**Afin de** comprendre la valeur de l'application avant de m'inscrire

### Criteres d'acceptation
- [ ] CA1 : 3 a 4 ecrans d'onboarding sont affiches sequentiellement
- [ ] CA2 : Chaque ecran presente un benefice cle de l'application (creation de sessions, partage, reservation, paiement)
- [ ] CA3 : L'utilisateur peut naviguer entre les ecrans par swipe ou boutons suivant/precedent
- [ ] CA4 : Un indicateur de progression (dots) montre la position actuelle
- [ ] CA5 : Un bouton "Passer" permet de sauter l'onboarding a tout moment
- [ ] CA6 : Le dernier ecran affiche un bouton "Commencer" qui redirige vers l'inscription
- [ ] CA7 : L'onboarding ne s'affiche qu'a la premiere ouverture de l'application

### Ecran(s) de reference
- Ecran #2 — Onboarding (specs section 6)

### Regles metier applicables
- Aucune

### Notes d'implementation
- Stocker un flag `onboarding_completed` en local storage
- Les ecrans doivent presenter : (1) Creez vos sessions, (2) Partagez en un clic, (3) Recevez des reservations, (4) Soyez paye facilement
