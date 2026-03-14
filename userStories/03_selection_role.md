# Selection du Role

## US-030 : Choix du role apres inscription
**En tant que** nouvel utilisateur inscrit
**Je veux** choisir mon role (Createur ou Reservant)
**Afin de** acceder a l'espace adapte a mon besoin

### Criteres d'acceptation
- [ ] CA1 : Apres l'inscription, un ecran propose deux options : "Je suis un createur" et "Je cherche un service"
- [ ] CA2 : Chaque option est presentee avec une icone et une description courte
- [ ] CA3 : L'utilisateur peut selectionner une seule option
- [ ] CA4 : Apres selection, l'utilisateur est redirige vers l'espace correspondant (createur → profil business, reservant → accueil)
- [ ] CA5 : Le role est enregistre dans le profil utilisateur

### Ecran(s) de reference
- Ecran #3 — Inscription / Connexion (specs section 3.A.1, etape 4)

### Regles metier applicables
- Aucune

### Notes d'implementation
- Le role est stocke dans le profil utilisateur cote serveur
- Un createur peut egalement reserver des services (acces aux deux espaces)
- Le choix du role determine la navigation principale (bottom tab bar)

---

## US-031 : Basculement entre les espaces
**En tant que** utilisateur avec un role createur
**Je veux** pouvoir acceder a l'espace reservant
**Afin de** reserver des services proposes par d'autres createurs

### Criteres d'acceptation
- [ ] CA1 : Un mecanisme de bascule est disponible (menu ou switch dans le profil)
- [ ] CA2 : La bascule ne necessite pas de re-connexion
- [ ] CA3 : La navigation principale s'adapte au mode actif
- [ ] CA4 : Les donnees de chaque espace sont preservees lors du basculement

### Ecran(s) de reference
- Ecran #15 (Profil Createur) / Ecran #26 (Profil Reservant)

### Regles metier applicables
- Aucune

### Notes d'implementation
- Un reservant pur qui souhaite devenir createur doit completer le profil business (US-040)
