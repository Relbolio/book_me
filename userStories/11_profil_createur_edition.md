# Edition du Profil Createur

## US-110 : Modification des informations du profil business
**En tant que** createur
**Je veux** modifier les informations de mon profil business
**Afin de** maintenir mes informations a jour

### Criteres d'acceptation
- [ ] CA1 : Le createur peut modifier le nom du business
- [ ] CA2 : Le createur peut modifier la description de l'activite
- [ ] CA3 : Le createur peut changer le secteur d'activite
- [ ] CA4 : Le createur peut mettre a jour l'adresse physique
- [ ] CA5 : Le createur peut mettre a jour le lien de visioconference par defaut
- [ ] CA6 : Les modifications sont sauvegardees immediatement
- [ ] CA7 : Un message de confirmation s'affiche apres sauvegarde

### Ecran(s) de reference
- Ecran #15 — Profil Createur (specs section 6)

### Regles metier applicables
- Aucune

### Notes d'implementation
- Le changement de secteur d'activite n'affecte pas les sessions deja creees

---

## US-111 : Modification du logo / photo de profil
**En tant que** createur
**Je veux** changer mon logo ou photo de profil
**Afin de** mettre a jour mon image de marque

### Criteres d'acceptation
- [ ] CA1 : Le createur peut cliquer sur son logo/photo pour la modifier
- [ ] CA2 : Il peut choisir une image depuis la galerie ou prendre une nouvelle photo
- [ ] CA3 : L'ancienne image est remplacee par la nouvelle
- [ ] CA4 : La nouvelle image est mise a jour sur toutes les sessions existantes

### Ecran(s) de reference
- Ecran #15 — Profil Createur (specs section 6)

### Regles metier applicables
- Aucune

### Notes d'implementation
- Supprimer l'ancienne image du stockage cloud pour eviter l'accumulation

---

## US-112 : Visualisation de la note moyenne
**En tant que** createur
**Je veux** voir ma note moyenne sur mon profil
**Afin de** connaitre la satisfaction de mes clients

### Criteres d'acceptation
- [ ] CA1 : La note moyenne (1 a 5 etoiles) est affichee sur le profil
- [ ] CA2 : Le nombre total d'avis est indique
- [ ] CA3 : La note est calculee automatiquement a partir de tous les avis recus
- [ ] CA4 : La note est mise a jour en temps reel apres chaque nouvel avis

### Ecran(s) de reference
- Ecran #15 — Profil Createur (specs section 6)

### Regles metier applicables
- R6 : Seuls les avis post-prestation sont comptabilises
- R7 : Un seul avis par reservation

### Notes d'implementation
- Formule : somme des notes / nombre d'avis, arrondi a 1 decimale
