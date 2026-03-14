# Profil Reservant

## US-220 : Affichage du profil reservant
**En tant que** reservant
**Je veux** voir mon profil
**Afin de** consulter et gerer mes informations personnelles

### Criteres d'acceptation
- [ ] CA1 : Le profil est accessible depuis la navigation principale (tab "Profil")
- [ ] CA2 : Le profil affiche : nom complet, photo de profil, numero de telephone
- [ ] CA3 : Des liens rapides sont disponibles : Mes reservations, Mes favoris, Se deconnecter
- [ ] CA4 : Un bouton "Modifier" permet d'acceder a l'edition du profil

### Ecran(s) de reference
- Wireframe 04, Profil reservant
- Ecran #26 — Profil Reservant (specs section 6)

### Regles metier applicables
- Aucune

### Notes d'implementation
- Le profil reservant est minimal (nom, photo, telephone) — V3 ajoutera bio et liens

---

## US-221 : Edition du profil reservant
**En tant que** reservant
**Je veux** modifier mes informations personnelles
**Afin de** garder mon profil a jour

### Criteres d'acceptation
- [ ] CA1 : Le reservant peut modifier son nom complet
- [ ] CA2 : Le reservant peut ajouter ou modifier sa photo de profil
- [ ] CA3 : Le reservant peut modifier son numero de telephone (avec re-verification OTP)
- [ ] CA4 : Les modifications sont sauvegardees apres validation
- [ ] CA5 : Un message de confirmation s'affiche apres sauvegarde

### Ecran(s) de reference
- Ecran #26 — Profil Reservant (specs section 6)

### Regles metier applicables
- Aucune

### Notes d'implementation
- La modification du numero de telephone necessite une re-verification par code OTP

---

## US-222 : Upload de la photo de profil reservant
**En tant que** reservant
**Je veux** ajouter ou modifier ma photo de profil
**Afin de** personnaliser mon compte

### Criteres d'acceptation
- [ ] CA1 : Le reservant peut choisir une image depuis la galerie ou prendre une photo
- [ ] CA2 : L'image est redimensionnee automatiquement (max 2 Mo)
- [ ] CA3 : Un apercu est affiche avant validation
- [ ] CA4 : Les formats acceptes sont JPG, PNG et WEBP
- [ ] CA5 : Si aucune photo n'est definie, un avatar par defaut est affiche (initiales)

### Ecran(s) de reference
- Ecran #26 — Profil Reservant (specs section 6)

### Regles metier applicables
- Aucune

### Notes d'implementation
- La photo de profil est optionnelle pour les reservants
