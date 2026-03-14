# Authentification

## US-020 : Inscription par email et mot de passe
**En tant que** nouvel utilisateur
**Je veux** m'inscrire avec mon adresse email et un mot de passe
**Afin de** creer un compte BookMe

### Criteres d'acceptation
- [ ] CA1 : Un formulaire affiche les champs email et mot de passe
- [ ] CA2 : Le mot de passe doit respecter les criteres de securite (8 caracteres minimum, 1 majuscule, 1 chiffre)
- [ ] CA3 : Un email de confirmation est envoye avec un lien de validation
- [ ] CA4 : L'utilisateur ne peut pas acceder a l'application tant que l'email n'est pas verifie
- [ ] CA5 : Un message d'erreur s'affiche si l'email est deja utilise
- [ ] CA6 : Un token JWT est genere a la connexion reussie

### Ecran(s) de reference
- Ecran #3 — Inscription / Connexion (specs section 6)

### Regles metier applicables
- Aucune

### Notes d'implementation
- Utiliser Firebase Auth ou equivalent pour la gestion des comptes
- Le token JWT doit etre stocke de maniere securisee (Keychain iOS / Keystore Android)

---

## US-021 : Inscription par numero de telephone + OTP
**En tant que** nouvel utilisateur
**Je veux** m'inscrire avec mon numero de telephone
**Afin de** creer un compte sans avoir besoin d'un email

### Criteres d'acceptation
- [ ] CA1 : Un champ permet de saisir le numero de telephone avec indicatif pays
- [ ] CA2 : Un code OTP de 4 a 6 chiffres est envoye par SMS
- [ ] CA3 : L'utilisateur saisit le code OTP dans un ecran de verification
- [ ] CA4 : Le code expire apres 5 minutes
- [ ] CA5 : Un bouton "Renvoyer le code" est disponible apres 60 secondes
- [ ] CA6 : Apres verification, le compte est cree et un token JWT est genere

### Ecran(s) de reference
- Ecran #3 — Inscription / Connexion (specs section 6)

### Regles metier applicables
- Aucune

### Notes d'implementation
- Integrer un service SMS OTP (Twilio, Firebase Phone Auth)
- Gerer les formats de numeros africains (+221, +225, +237, etc.)

---

## US-022 : Inscription / Connexion via Google Sign-In
**En tant que** nouvel utilisateur
**Je veux** m'inscrire ou me connecter avec mon compte Google
**Afin de** gagner du temps en evitant de remplir un formulaire

### Criteres d'acceptation
- [ ] CA1 : Un bouton "Continuer avec Google" est affiche sur l'ecran de connexion
- [ ] CA2 : Le flux OAuth 2.0 Google est declenche au clic
- [ ] CA3 : Si c'est une premiere connexion, un compte est cree automatiquement
- [ ] CA4 : Si le compte existe deja, l'utilisateur est connecte directement
- [ ] CA5 : Le nom et l'email Google sont recuperes pour pre-remplir le profil

### Ecran(s) de reference
- Ecran #3 — Inscription / Connexion (specs section 6)

### Regles metier applicables
- Aucune

### Notes d'implementation
- Utiliser le SDK Google Sign-In natif (iOS + Android)

---

## US-023 : Connexion utilisateur existant
**En tant que** utilisateur existant
**Je veux** me connecter a mon compte
**Afin de** acceder a mon espace (createur ou reservant)

### Criteres d'acceptation
- [ ] CA1 : Un formulaire de connexion permet la saisie email/telephone + mot de passe
- [ ] CA2 : Un toggle permet de basculer entre connexion par email et par telephone
- [ ] CA3 : Un message d'erreur clair s'affiche si les identifiants sont incorrects
- [ ] CA4 : Apres connexion reussie, l'utilisateur est redirige vers son espace selon son role
- [ ] CA5 : Le token JWT est genere et stocke pour les sessions suivantes

### Ecran(s) de reference
- Ecran #3 — Inscription / Connexion (specs section 6)

### Regles metier applicables
- Aucune

### Notes d'implementation
- Implementer un mecanisme de refresh token pour eviter les deconnexions frequentes

---

## US-024 : Recuperation de mot de passe
**En tant que** utilisateur
**Je veux** reinitialiser mon mot de passe si je l'ai oublie
**Afin de** retrouver l'acces a mon compte

### Criteres d'acceptation
- [ ] CA1 : Un lien "Mot de passe oublie ?" est visible sur l'ecran de connexion
- [ ] CA2 : L'utilisateur peut saisir son email ou son numero de telephone
- [ ] CA3 : Si email : un lien de reinitialisation est envoye par email
- [ ] CA4 : Si telephone : un code OTP est envoye par SMS
- [ ] CA5 : L'utilisateur peut definir un nouveau mot de passe
- [ ] CA6 : Le nouveau mot de passe respecte les memes criteres de securite que l'inscription
- [ ] CA7 : Un message de confirmation s'affiche apres reinitialisation reussie

### Ecran(s) de reference
- Ecran #4 — Mot de passe oublie (specs section 6)

### Regles metier applicables
- Aucune

### Notes d'implementation
- Le lien de reinitialisation par email doit expirer apres 1 heure

---

## US-025 : Deconnexion
**En tant que** utilisateur connecte
**Je veux** me deconnecter de l'application
**Afin de** securiser mon compte

### Criteres d'acceptation
- [ ] CA1 : Un bouton "Se deconnecter" est accessible depuis le profil
- [ ] CA2 : Le token JWT est invalide cote serveur
- [ ] CA3 : Les donnees locales sensibles sont supprimees
- [ ] CA4 : L'utilisateur est redirige vers l'ecran de connexion
- [ ] CA5 : Une confirmation est demandee avant la deconnexion

### Ecran(s) de reference
- Ecran #15 (Profil Createur) / Ecran #26 (Profil Reservant)

### Regles metier applicables
- Aucune

### Notes d'implementation
- Supprimer le token JWT du stockage securise local
