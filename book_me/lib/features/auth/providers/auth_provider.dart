import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/firebase_providers.dart';
import '../../../core/providers/shared_providers.dart';
import '../../../data/Datamodel/models/user.dart' as app;

/// Stream de l'etat d'authentification Firebase
final authStateProvider = StreamProvider<User?>((ref) {
  return ref.watch(firebaseAuthProvider).authStateChanges();
});

/// Utilisateur Firebase courant
final currentFirebaseUserProvider = Provider<User?>((ref) {
  return ref.watch(authStateProvider).value;
});

/// Profil utilisateur BookMe (depuis Firestore)
final currentUserProfileProvider = StreamProvider<app.User?>((ref) {
  final firebaseUser = ref.watch(currentFirebaseUserProvider);
  if (firebaseUser == null) return Stream.value(null);
  return ref.watch(userFirestoreServiceProvider).watchById(firebaseUser.uid);
});
