# Formulaire de Reservation

## US-160 : Saisie des informations du reservant
**En tant que** reservant
**Je veux** renseigner mes informations pour finaliser la reservation
**Afin que** le createur puisse me contacter et preparer la prestation

### Criteres d'acceptation
- [ ] CA1 : Champ "Nom complet" (obligatoire)
- [ ] CA2 : Champ "Numero de telephone" (obligatoire, avec indicatif pays)
- [ ] CA3 : Champ "Notes / Commentaires" (optionnel)
- [ ] CA4 : Si l'utilisateur est connecte, les champs sont pre-remplis avec ses informations
- [ ] CA5 : Validation des champs avant passage a l'etape suivante
- [ ] CA6 : Le numero de telephone est valide (format correct)

### Ecran(s) de reference
- Wireframe 04, Formulaire de reservation
- Ecran #20 — Formulaire de Reservation (specs section 6)

### Regles metier applicables
- Aucune

### Notes d'implementation
- Si le reservant accede via le web sans compte, il peut continuer en tant qu'invite

---

## US-161 : Champs specifiques par secteur dans le formulaire
**En tant que** reservant
**Je veux** remplir les champs specifiques a mon type de reservation
**Afin de** fournir les informations necessaires au createur

### Criteres d'acceptation
- [ ] CA1 : **Medical** : champ "Notes medicales" (confidentiel) affiche
- [ ] CA2 : **Conseil & Juridique** : champ "Objet de la consultation" (obligatoire) affiche
- [ ] CA3 : **Services a Domicile** : champ "Adresse d'intervention" (obligatoire) + "Description du besoin" (obligatoire)
- [ ] CA4 : **Restauration** : champ "Nombre de convives" affiche
- [ ] CA5 : **Tourisme** : champ "Nombre de participants" affiche
- [ ] CA6 : **Hotellerie** : les dates d'arrivee/depart sont recapitulees (deja selectionnees dans le calendrier)
- [ ] CA7 : Les champs specifiques ne s'affichent que pour le secteur concerne

### Ecran(s) de reference
- Wireframe 04, Formulaire de reservation (adapte par secteur)

### Regles metier applicables
- Aucune

### Notes d'implementation
- Le backend determine les champs requis en fonction du secteur de la session

---

## US-162 : Recapitulatif avant paiement
**En tant que** reservant
**Je veux** voir un recapitulatif complet avant de payer
**Afin de** verifier toutes les informations de ma reservation

### Criteres d'acceptation
- [ ] CA1 : Le recapitulatif affiche : service(s), date, heure, duree, prix
- [ ] CA2 : Les informations du reservant sont affichees (nom, telephone)
- [ ] CA3 : Les notes/commentaires sont affiches
- [ ] CA4 : Un bouton "Confirmer et payer" dirige vers le paiement
- [ ] CA5 : Si le service est gratuit, le bouton affiche "Confirmer la reservation"
- [ ] CA6 : Un bouton "Modifier" permet de revenir aux etapes precedentes

### Ecran(s) de reference
- Wireframe 04, Formulaire de reservation (section Recapitulatif)

### Regles metier applicables
- Aucune

### Notes d'implementation
- Ce recapitulatif est le dernier point de verification avant engagement financier
