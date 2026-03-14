# BookMe — Inventaire des Dependances

> **Date** : 15 mars 2026
> **Flutter SDK** : 3.38.7
> **Dart SDK** : 3.10.7

---

## 1. Dependances Principales (dependencies)

### State Management

| Package | Version | Role |
|---------|---------|------|
| **flutter_riverpod** | ^3.3.1 | Gestion d'etat reactive. Fournit les `Provider`, `StreamProvider`, `NotifierProvider`, `AsyncNotifierProvider` pour connecter la logique metier a l'UI. Utilise en syntaxe manuelle (sans codegen). |

### Routing

| Package | Version | Role |
|---------|---------|------|
| **go_router** | ^17.1.0 | Routing declaratif avec support du deep linking (Universal Links iOS / App Links Android). Gere la redirection automatique selon l'etat d'authentification et le role utilisateur (createur/reservant). |

### Firebase

| Package | Version | Role |
|---------|---------|------|
| **firebase_core** | ^4.5.0 | Initialisation de Firebase. Doit etre appele dans `main()` avant toute utilisation des autres services Firebase. |
| **cloud_firestore** | ^6.1.3 | Base de donnees NoSQL temps reel. Stocke toutes les donnees de l'application : utilisateurs, sessions, reservations, paiements, avis, favoris, notifications. Utilise `withConverter` pour le typage automatique des documents. |
| **firebase_auth** | ^6.2.0 | Authentification des utilisateurs. Supporte l'inscription/connexion par email+mot de passe, telephone+OTP, et Google Sign-In. Gere egalement la reinitialisation de mot de passe. |
| **firebase_storage** | ^13.1.0 | Stockage de fichiers dans le cloud. Utilise pour l'upload des images : photos de profil utilisateur, logos de business, images de couverture des sessions. |
| **firebase_messaging** | ^16.1.2 | Notifications push via Firebase Cloud Messaging (FCM). Envoie les notifications de nouvelle reservation, confirmation, rappel avant RDV, annulation, etc. Gere la demande de permission et le token FCM. |

### Modeles de Donnees

| Package | Version | Role |
|---------|---------|------|
| **freezed_annotation** | ^3.1.0 | Annotations pour la generation de classes immutables avec `freezed`. Fournit `@freezed`, `@Default()`, etc. Utilise dans les 16 modeles de donnees (User, Session, Reservation, Payment, etc.). |
| **json_annotation** | ^4.9.0 | Annotations pour la serialisation JSON avec `json_serializable`. Fournit `@JsonEnum`, `@JsonKey`, etc. Utilise dans les modeles et enums pour la conversion Firestore ↔ Dart. |

### Interface Utilisateur

| Package | Version | Role |
|---------|---------|------|
| **cached_network_image** | ^3.4.1 | Affichage et mise en cache des images reseau. Utilise pour les photos de profil, logos de business, images de couverture des sessions. Evite de re-telecharger les images a chaque affichage. |
| **image_picker** | ^1.2.1 | Selection d'images depuis la camera ou la galerie du telephone. Utilise pour l'upload de photos de profil, logos de business et images de couverture des sessions. |
| **qr_flutter** | ^4.1.0 | Generation de QR codes en Flutter. Utilise pour creer le QR code de partage de chaque session, telechargeable et imprimable par le createur. |
| **cupertino_icons** | ^1.0.8 | Pack d'icones iOS (Cupertino). Fournit les icones style iOS pour une experience native sur les appareils Apple. |

### Utilitaires

| Package | Version | Role |
|---------|---------|------|
| **url_launcher** | ^6.3.2 | Ouverture d'URLs externes depuis l'application. Utilise pour ouvrir WhatsApp (partage de session), envoyer des SMS, ouvrir des liens web, et lancer des appels telephoniques (contact reservant/createur). |
| **share_plus** | ^12.0.1 | Partage natif via le menu systeme (Android/iOS). Permet aux createurs de partager le lien de leur session sur Facebook, Twitter, et autres applications installees sur le telephone. |
| **geolocator** | ^14.0.2 | Geolocalisation GPS. Utilise pour la fonctionnalite "sessions a proximite" sur la page d'accueil reservant, et pour le filtre par distance dans les resultats de recherche. |
| **intl** | ^0.20.2 | Internationalisation et formatage. Utilise pour le formatage des dates en francais ("14 mars 2026"), des montants en FCFA ("5 000 FCFA"), et des durees ("1h30"). |

---

## 2. Dependances de Developpement (dev_dependencies)

### Generation de Code

| Package | Version | Role |
|---------|---------|------|
| **build_runner** | ^2.4.13 | Moteur de generation de code Dart. Execute les generateurs `freezed` et `json_serializable` pour produire les fichiers `.freezed.dart` et `.g.dart` a partir des annotations dans les modeles. Commande : `dart run build_runner build --delete-conflicting-outputs`. |
| **freezed** | >=3.0.0 <3.2.5 | Generateur de code pour les classes immutables. Produit les fichiers `.freezed.dart` contenant `copyWith()`, `==`, `hashCode`, et `toString()` pour chaque modele. Version contrainte par la compatibilite avec `analyzer <9` (limite du Flutter SDK 3.38.7). |
| **json_serializable** | >=6.8.0 <6.11.4 | Generateur de code pour la serialisation JSON. Produit les fichiers `.g.dart` contenant `_$ModelFromJson()` et `toJson()` pour chaque modele. Version contrainte par la compatibilite avec `analyzer <9`. |

### Qualite de Code

| Package | Version | Role |
|---------|---------|------|
| **flutter_lints** | ^6.0.0 | Ensemble de regles de lint recommandees pour les projets Flutter. Active dans `analysis_options.yaml` pour detecter les mauvaises pratiques et maintenir la qualite du code. |
| **flutter_test** | SDK | Framework de test unitaire et widget pour Flutter. Utilise pour ecrire les tests de l'application. |

### Desactivees Temporairement

| Package | Version | Raison de la desactivation |
|---------|---------|---------------------------|
| **riverpod_generator** | ^4.0.3 | Requiert `analyzer ^9.0.0`, incompatible avec `flutter_test` du SDK 3.38.7 qui pin `test_api 0.7.7`. Sera reactive apres mise a jour du Flutter SDK. En attendant, les providers Riverpod sont ecrits en syntaxe manuelle. |
| **riverpod_annotation** | ^4.0.2 | Dependance de `riverpod_generator` — desactivee pour la meme raison. |
| **custom_lint** | ^0.8.1 | Requiert `analyzer ^8.0.0`, incompatible avec `json_serializable` qui necessite `analyzer ^9.0.0`. Conflit d'analyzer bidirectionnel. |
| **riverpod_lint** | ^3.1.3 | Requiert `analyzer ^9.0.0` via `custom_lint`. Meme conflit de dependances. |

---

## 3. Dependances Transitives Notables

Ces packages sont installes automatiquement en tant que dependances indirectes :

| Package | Version | Installe par | Role |
|---------|---------|-------------|------|
| **riverpod** | 3.2.1 | flutter_riverpod | Coeur du moteur de state management Riverpod |
| **state_notifier** | 1.0.0 | riverpod | Pattern de gestion d'etat immutable |
| **flutter_cache_manager** | 3.4.1 | cached_network_image | Gestion du cache disque pour les images |
| **sqflite** | 2.4.2 | flutter_cache_manager | Base de donnees SQLite locale (cache images) |
| **rxdart** | 0.28.0 | flutter_cache_manager | Extensions reactives sur les Streams Dart |
| **collection** | 1.19.1 | flutter | Extensions sur les collections Dart |
| **meta** | 1.17.0 | flutter | Annotations de metadonnees Dart |
| **path** | 1.9.1 | multiple | Manipulation de chemins de fichiers |
| **path_provider** | 2.1.5 | flutter_cache_manager | Acces aux repertoires systeme (cache, documents) |
| **uuid** | 4.5.3 | geolocator_android | Generation d'identifiants uniques |
| **crypto** | 3.0.7 | multiple | Fonctions cryptographiques (hash, HMAC) |
| **analyzer** | 7.7.1 | freezed, json_serializable | Analyse statique du code Dart pour la generation |
| **source_gen** | 2.0.0 | freezed, json_serializable | Framework de generation de code source Dart |
| **dart_style** | 3.1.1 | source_gen | Formatage du code Dart genere |

---

## 4. Resume par Categorie Fonctionnelle

```
State Management ──────── flutter_riverpod
Routing ───────────────── go_router
Backend (Firebase) ────── firebase_core + cloud_firestore + firebase_auth
                          + firebase_storage + firebase_messaging
Modeles de Donnees ────── freezed_annotation + json_annotation
                          + freezed (dev) + json_serializable (dev)
                          + build_runner (dev)
UI Composants ─────────── cached_network_image + image_picker
                          + qr_flutter + cupertino_icons
Partage & Liens ───────── url_launcher + share_plus
Geolocalisation ───────── geolocator
Formatage ─────────────── intl
Qualite ───────────────── flutter_lints + flutter_test
```

---

## 5. Contraintes de Compatibilite

| Contrainte | Detail |
|-----------|--------|
| **Flutter SDK** | 3.38.7 (Dart 3.10.7) |
| **analyzer** | Resolu a 7.7.1 — les packages necessitant analyzer >=9.0.0 sont incompatibles avec `flutter_test` qui pin `test_api 0.7.7` |
| **freezed** | Contrainte a <3.2.5 pour rester sur analyzer <9 |
| **json_serializable** | Contrainte a <6.11.4 pour rester sur analyzer <9 |
| **Riverpod codegen** | Desactive — sera reactive apres mise a jour du Flutter SDK |
| **Plateformes cibles** | Android + iOS (avec support web pour la page de reservation responsive) |

---

*Document genere le 15 mars 2026 — BookMe Inventaire des Dependances*
