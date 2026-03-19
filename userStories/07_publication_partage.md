# Publication & Partage

## US-070 : Generation du lien unique de session
**En tant que** createur
**Je veux** qu'un lien unique soit genere automatiquement a la publication de ma session
**Afin de** pouvoir partager ma session facilement

### Criteres d'acceptation
- [ ] CA1 : Un lien unique est genere automatiquement a la publication de la session
- [ ] CA2 : Le lien est permanent : la modification de la session ne change pas l'URL
- [ ] CA3 : Le lien est affiche sur l'ecran de detail de la session
- [ ] CA4 : Le lien est au format court et lisible (ex: bookme.app/s/abc123)

### Ecran(s) de reference
- Wireframe 03, Screen 3 — Detail session + Partage
- Ecran #10 (specs section 6)

### Regles metier applicables
- R9 : Unicite du lien de session — chaque session possede un lien unique et permanent

### Notes d'implementation
- Utiliser un identifiant court (6-8 caracteres alphanumeriques) pour l'URL

---

## US-071 : Copier le lien dans le presse-papier
**En tant que** createur
**Je veux** copier le lien de ma session en un clic
**Afin de** le coller ou le partager facilement

### Criteres d'acceptation
- [ ] CA1 : Un bouton "Copier le lien" est disponible sur la page detail session
- [ ] CA2 : Au clic, le lien est copie dans le presse-papier
- [ ] CA3 : Un feedback visuel confirme la copie (toast "Lien copie !")

### Ecran(s) de reference
- Wireframe 03, Screen 3 — Detail session + Partage

### Regles metier applicables
- R9 : Le lien copie est le lien unique permanent

### Notes d'implementation
- Utiliser l'API Clipboard du systeme

---

## US-072 : Partage via WhatsApp
**En tant que** createur
**Je veux** partager ma session directement sur WhatsApp
**Afin de** atteindre mes clients via le canal le plus utilise

### Criteres d'acceptation
- [ ] CA1 : Un bouton "WhatsApp" est disponible sur la page detail session
- [ ] CA2 : Au clic, WhatsApp s'ouvre avec un message pre-formate contenant le lien et une description courte
- [ ] CA3 : Le message inclut : nom de la session, description courte, lien

### Ecran(s) de reference
- Wireframe 03, Screen 3 — Detail session + Partage

### Regles metier applicables
- Aucune

### Notes d'implementation
- Utiliser le schema URL `whatsapp://send?text=...` ou l'API de partage native

---

## US-073 : Partage via SMS
**En tant que** createur
**Je veux** partager ma session par SMS
**Afin de** atteindre les clients qui n'utilisent pas WhatsApp

### Criteres d'acceptation
- [ ] CA1 : Un bouton "SMS" est disponible sur la page detail session
- [ ] CA2 : Au clic, l'application SMS native s'ouvre avec un message pre-rempli contenant le lien
- [ ] CA3 : Le createur peut choisir le(s) destinataire(s)

### Ecran(s) de reference
- Wireframe 03, Screen 3 — Detail session + Partage

### Regles metier applicables
- R10 : Le lien dans le SMS active le deep linking

### Notes d'implementation
- Utiliser le schema URL `sms:?body=...`

---

## US-074 : Generation et affichage du QR code
**En tant que** createur
**Je veux** generer un QR code pour ma session
**Afin de** le partager physiquement (flyers, vitrine, carte de visite)

### Criteres d'acceptation
- [ ] CA1 : Un QR code est genere automatiquement a la publication de la session
- [ ] CA2 : Le QR code est affiche sur l'ecran de detail session
- [ ] CA3 : Le QR code peut etre telecharge en format image (PNG)
- [ ] CA4 : Le QR code pointe vers le lien unique de la session
- [ ] CA5 : Le QR code inclut le logo BookMe au centre (branding)

### Ecran(s) de reference
- Wireframe 03, Screen 3 — Detail session + Partage

### Regles metier applicables
- R9 : Le QR code pointe vers le meme lien unique permanent
- R10 : Le scan du QR code active le deep linking

### Notes d'implementation
- Generer le QR code cote client ou serveur (librairie qr_flutter ou equivalent)

---

## US-075 : Deep linking (ouverture app ou web)
**En tant que** reservant
**Je veux** que le lien partage ouvre l'app si elle est installee, sinon la page web
**Afin de** acceder a la session de la maniere la plus fluide possible

### Criteres d'acceptation
- [ ] CA1 : Sur iOS, les Universal Links sont configures pour ouvrir l'app BookMe
- [ ] CA2 : Sur Android, les App Links sont configures pour ouvrir l'app BookMe
- [ ] CA3 : Si l'app est installee, le lien ouvre directement la page de la session dans l'app
- [ ] CA4 : Si l'app n'est pas installee, le lien redirige vers la page web responsive
- [ ] CA5 : La page web responsive affiche les memes informations que l'app
- [ ] CA6 : Si l'utilisateur n'est pas connecte, il est redirige vers l'ecran de connexion puis ramene vers la session apres authentification
- [ ] CA7 : Si l'utilisateur connecte est le createur proprietaire de la session, le lien ouvre la vue createur (gestion/partage) et non la vue reservant
- [ ] CA8 : Si l'utilisateur connecte est un createur sans role reservant et qu'il clique sur la session d'un autre createur, la session s'affiche en lecture seule avec une proposition de passer en mode reservant (role dual)
- [ ] CA9 : Si l'utilisateur accepte de passer en mode reservant, son role est mis a jour en "dual" et les fonctionnalites de reservation deviennent actives

### Ecran(s) de reference
- Ecran #18 (Page Session app) / Ecran #27 (Page Session web)
- Ecran #10 (Detail session createur) pour le routage proprietaire

### Regles metier applicables
- R10 : Deep linking — iOS Universal Links + Android App Links
- R11 : Routage contextuel des deep links — le comportement varie selon le role et la relation de l'utilisateur avec la session

### Notes d'implementation
- Configurer le fichier `apple-app-site-association` pour iOS
- Configurer le fichier `assetlinks.json` pour Android
- Le serveur web doit servir la page responsive comme fallback
- Implementer un guard/redirect dans GoRouter qui compare `session.creatorId` avec `currentUser.uid` pour determiner la vue appropriee
- Le passage en role dual met a jour le champ `UserRole` de l'utilisateur en Firestore
