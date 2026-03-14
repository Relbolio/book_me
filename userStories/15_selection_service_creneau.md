# Selection Service + Creneau

## US-150 : Selection d'un ou plusieurs services
**En tant que** reservant
**Je veux** selectionner le(s) service(s) que je souhaite reserver
**Afin de** personnaliser ma reservation

### Criteres d'acceptation
- [ ] CA1 : La liste des services est affichee avec cases a cocher ou selecteurs
- [ ] CA2 : Le reservant peut selectionner un ou plusieurs services (si le secteur le permet, ex: Beaute)
- [ ] CA3 : Pour les secteurs a service unique (Medical, Conseil), un seul service est selectionnable
- [ ] CA4 : Le recapitulatif dynamique affiche : nombre de services, duree totale, prix total
- [ ] CA5 : Le recapitulatif se met a jour en temps reel a chaque selection/deselection

### Ecran(s) de reference
- Wireframe 04, Selection service + creneau
- Ecran #19 — Selection Service + Creneau (specs section 6)

### Regles metier applicables
- Aucune

### Notes d'implementation
- Pour le secteur Beaute, activer le mode multi-selection avec calcul de duree cumulee
- Pour les autres secteurs, mode selection simple par defaut

---

## US-151 : Selection de la date via calendrier interactif
**En tant que** reservant
**Je veux** choisir une date sur un calendrier interactif
**Afin de** reserver a la date qui me convient

### Criteres d'acceptation
- [ ] CA1 : Un calendrier interactif affiche le mois en cours
- [ ] CA2 : Les jours avec des creneaux disponibles sont mis en evidence (couleur ou badge)
- [ ] CA3 : Les jours passes sont desactives (non cliquables)
- [ ] CA4 : Les jours sans disponibilite sont grises
- [ ] CA5 : Le clic sur un jour affiche les creneaux horaires disponibles pour cette date
- [ ] CA6 : Le calendrier permet de naviguer entre les mois (fleches precedent/suivant)

### Ecran(s) de reference
- Wireframe 04, Selection service + creneau (calendrier)

### Regles metier applicables
- R1 : Seuls les creneaux non reserves (ou avec places restantes) sont affiches

### Notes d'implementation
- Pour le secteur Hotellerie, utiliser un range picker (arrivee/depart) au lieu d'un date picker simple
- Charger les disponibilites depuis le serveur a chaque changement de mois

---

## US-152 : Selection du creneau horaire
**En tant que** reservant
**Je veux** choisir un creneau horaire pour la date selectionnee
**Afin de** finaliser le moment de ma reservation

### Criteres d'acceptation
- [ ] CA1 : Les creneaux disponibles pour la date sont affiches sous forme de boutons/tags
- [ ] CA2 : Les creneaux complets ne sont pas cliquables (grises)
- [ ] CA3 : Pour les cours collectifs, le nombre de places restantes est affiche (ex: "3/15")
- [ ] CA4 : Le creneau selectionne est mis en evidence visuellement
- [ ] CA5 : Un seul creneau peut etre selectionne a la fois

### Ecran(s) de reference
- Wireframe 04, Selection service + creneau (creneaux horaires)

### Regles metier applicables
- R1 : Le compteur de places est affiche en temps reel pour les sessions collectives

### Notes d'implementation
- Pour le secteur Beaute avec multi-services, seuls les creneaux avec une plage continue suffisante sont affiches

---

## US-153 : Recapitulatif avant reservation
**En tant que** reservant
**Je veux** voir un recapitulatif de ma selection avant de continuer
**Afin de** verifier que tout est correct

### Criteres d'acceptation
- [ ] CA1 : Le recapitulatif affiche : service(s) selectionne(s), date, heure, duree totale, prix total
- [ ] CA2 : Un bouton "Continuer" permet de passer au formulaire de reservation
- [ ] CA3 : Un bouton "Modifier" permet de revenir en arriere pour changer la selection
- [ ] CA4 : Le prix affiche est le prix final (TTC)

### Ecran(s) de reference
- Wireframe 04, Selection service + creneau (section Recapitulatif)

### Regles metier applicables
- Aucune

### Notes d'implementation
- Pour le secteur Tourisme, afficher aussi le nombre de participants et le prix par personne
