# Tableau de Bord Createur (Statistiques)

## US-090 : Taux de remplissage
**En tant que** createur
**Je veux** voir le taux de remplissage de mes creneaux
**Afin de** mesurer l'attractivite de mes sessions

### Criteres d'acceptation
- [ ] CA1 : Le taux de remplissage est affiche en pourcentage (creneaux reserves / creneaux disponibles)
- [ ] CA2 : Le taux est calculable par session ou globalement (toutes sessions confondues)
- [ ] CA3 : Un indicateur visuel (jauge ou graphique) illustre le taux
- [ ] CA4 : Le taux est mis a jour en temps reel

### Ecran(s) de reference
- Wireframe 03, Screen 4 — Dashboard statistiques
- Ecran #13 — Dashboard Statistiques (specs section 6)

### Regles metier applicables
- Aucune

### Notes d'implementation
- Formule : (nombre de creneaux reserves / nombre total de creneaux disponibles) x 100

---

## US-091 : Revenus generes
**En tant que** createur
**Je veux** voir le montant de mes revenus generes
**Afin de** suivre la performance financiere de mon activite

### Criteres d'acceptation
- [ ] CA1 : Le montant total des revenus est affiche (apres deduction des commissions BookMe)
- [ ] CA2 : Les revenus sont filtrables par periode : jour, semaine, mois
- [ ] CA3 : Un graphique d'evolution des revenus est affiche
- [ ] CA4 : Le montant est affiche en FCFA

### Ecran(s) de reference
- Wireframe 03, Screen 4 — Dashboard statistiques
- Ecran #13 — Dashboard Statistiques (specs section 6)

### Regles metier applicables
- R4 : Les commissions sont automatiquement deduites du montant affiche

### Notes d'implementation
- Afficher le montant brut et le montant net (apres commissions) pour la transparence

---

## US-092 : Reservations par service
**En tant que** createur
**Je veux** voir la repartition des reservations par service
**Afin de** identifier mes services les plus demandes

### Criteres d'acceptation
- [ ] CA1 : Un graphique (camembert ou barres) affiche la repartition par service
- [ ] CA2 : Le nombre de reservations par service est indique
- [ ] CA3 : Le pourcentage par service est calcule
- [ ] CA4 : Le graphique est interactif (clic pour detail)

### Ecran(s) de reference
- Wireframe 03, Screen 4 — Dashboard statistiques
- Ecran #13 — Dashboard Statistiques (specs section 6)

### Regles metier applicables
- Aucune

### Notes d'implementation
- Utiliser une librairie de graphiques (fl_chart ou equivalent)

---

## US-093 : Tendances temporelles
**En tant que** createur
**Je veux** voir l'evolution de mes reservations dans le temps
**Afin de** identifier les tendances et optimiser mes disponibilites

### Criteres d'acceptation
- [ ] CA1 : Un graphique lineaire affiche l'evolution des reservations sur la periode selectionnee
- [ ] CA2 : Les periodes disponibles sont : 7 jours, 30 jours, 3 mois
- [ ] CA3 : Le graphique est interactif (survol pour detail par point)
- [ ] CA4 : Les tendances a la hausse ou a la baisse sont mises en evidence

### Ecran(s) de reference
- Wireframe 03, Screen 4 — Dashboard statistiques
- Ecran #13 — Dashboard Statistiques (specs section 6)

### Regles metier applicables
- Aucune

### Notes d'implementation
- Precharger les donnees pour eviter les temps de chargement lors du changement de periode
