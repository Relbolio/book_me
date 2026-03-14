# Creation du Profil Business (Createur)

## US-040 : Saisie des informations du profil business
**En tant que** createur
**Je veux** renseigner les informations de mon business
**Afin de** presenter mon activite aux reservants

### Criteres d'acceptation
- [ ] CA1 : Un formulaire permet de saisir le nom du business (obligatoire)
- [ ] CA2 : Un champ permet d'ajouter une description courte de l'activite (obligatoire, max 300 caracteres)
- [ ] CA3 : Un selecteur permet de choisir le secteur d'activite parmi les 9 secteurs disponibles
- [ ] CA4 : Un champ adresse physique est disponible (optionnel)
- [ ] CA5 : Un champ lien de visioconference par defaut est disponible (optionnel)
- [ ] CA6 : Au moins l'adresse OU le lien visio doit etre renseigne
- [ ] CA7 : Le profil est valide et enregistre apres soumission

### Ecran(s) de reference
- Ecran #15 — Profil Createur (specs section 6)
- Wireframe 03, Screen 1 — Accueil createur (apres creation profil)

### Regles metier applicables
- Aucune

### Notes d'implementation
- Le secteur d'activite determine les champs specifiques lors de la creation de session (cf. US-060 a US-069)
- Les 9 secteurs : Hotellerie, Restauration, Medical/Sante, Beaute & Bien-etre, Sport & Fitness, Formation, Conseil & Juridique, Services a Domicile, Tourisme & Loisirs

---

## US-041 : Upload du logo / photo de profil
**En tant que** createur
**Je veux** ajouter un logo ou une photo de profil a mon business
**Afin de** rendre mon profil visuel et professionnel

### Criteres d'acceptation
- [ ] CA1 : Un bouton permet de choisir une image depuis la galerie ou de prendre une photo
- [ ] CA2 : L'image est redimensionnee automatiquement (taille max : 2 Mo)
- [ ] CA3 : Un apercu de l'image est affiche avant validation
- [ ] CA4 : Les formats acceptes sont JPG, PNG et WEBP
- [ ] CA5 : L'image est uploadee sur le serveur et associee au profil

### Ecran(s) de reference
- Ecran #15 — Profil Createur (specs section 6)

### Regles metier applicables
- Aucune

### Notes d'implementation
- Utiliser un service de stockage cloud (Firebase Storage ou S3)
- Generer un thumbnail pour les listes et resultats de recherche
