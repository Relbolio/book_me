import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/shared_providers.dart';
import '../../../data/Datamodel/enums/auth_provider.dart' as app;
import '../../../data/Datamodel/enums/user_role.dart';
import '../../../data/Datamodel/models/user.dart' as app;

class AuthController extends AsyncNotifier<void> {
  @override
  FutureOr<void> build() {}

  /// Inscription par email
  Future<void> signUpWithEmail({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
  }) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final authService = ref.read(authServiceProvider);
      final userService = ref.read(userFirestoreServiceProvider);

      final credential = await authService.signUpWithEmail(
        email: email,
        password: password,
      );

      final now = DateTime.now();
      final user = app.User(
        id: credential.user!.uid,
        email: email,
        firstName: firstName,
        lastName: lastName,
        role: UserRole.booker,
        authProvider: app.AuthProvider.email,
        createdAt: now,
        updatedAt: now,
      );

      await userService.create(user.id, user);
    });
  }

  /// Connexion par email
  Future<void> signInWithEmail({
    required String email,
    required String password,
  }) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await ref.read(authServiceProvider).signInWithEmail(
        email: email,
        password: password,
      );
    });
  }

  /// Mise a jour du role utilisateur
  Future<void> updateRole(String userId, UserRole role) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await ref.read(userFirestoreServiceProvider).update(userId, {
        'role': role.name,
        'roleSelected': true,
        'updatedAt': DateTime.now().toIso8601String(),
      });
    });
  }

  /// Connexion par Google
  Future<void> signInWithGoogle() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final authService = ref.read(authServiceProvider);
      final userService = ref.read(userFirestoreServiceProvider);

      final credential = await authService.signInWithGoogle();
      final uid = credential.user!.uid;

      // Verifier si l'utilisateur existe deja dans Firestore
      final existing = await userService.getById(uid);
      if (existing == null) {
        final googleUser = credential.user!;
        final now = DateTime.now();
        final names = (googleUser.displayName ?? '').split(' ');
        final user = app.User(
          id: uid,
          email: googleUser.email ?? '',
          firstName: names.isNotEmpty ? names.first : '',
          lastName: names.length > 1 ? names.sublist(1).join(' ') : '',
          role: UserRole.booker,
          authProvider: app.AuthProvider.google,
          emailVerified: true,
          profilePhotoUrl: googleUser.photoURL,
          createdAt: now,
          updatedAt: now,
        );
        await userService.create(uid, user);
      }
    });
  }

  /// Envoi d'un email de verification
  Future<void> sendEmailVerification() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await ref.read(authServiceProvider).sendEmailVerification();
    });
  }

  /// Verifie si l'email est verifie et met a jour Firestore si oui
  Future<bool> checkEmailVerified() async {
    final verified = await ref.read(authServiceProvider).checkEmailVerified();
    if (verified) {
      final uid = ref.read(authServiceProvider).currentUser?.uid;
      if (uid != null) {
        await ref.read(userFirestoreServiceProvider).update(uid, {
          'emailVerified': true,
          'updatedAt': DateTime.now().toIso8601String(),
        });
      }
    }
    return verified;
  }

  /// Reinitialisation du mot de passe
  Future<void> resetPassword(String email) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await ref.read(authServiceProvider).resetPassword(email);
    });
  }

  /// Deconnexion
  Future<void> signOut() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await ref.read(authServiceProvider).signOut();
    });
  }
}

final authControllerProvider = AsyncNotifierProvider<AuthController, void>(
  () => AuthController(),
);
