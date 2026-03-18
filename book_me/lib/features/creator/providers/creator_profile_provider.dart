import 'dart:async';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/shared_providers.dart';
import '../../../data/Datamodel/models/creator_profile.dart';
import '../../auth/providers/auth_provider.dart';

/// Profil createur de l'utilisateur courant
final creatorProfileProvider = StreamProvider<CreatorProfile?>((ref) {
  final firebaseUser = ref.watch(currentFirebaseUserProvider);
  if (firebaseUser == null) return Stream.value(null);
  return ref.watch(userFirestoreServiceProvider).watchCreatorProfile(firebaseUser.uid);
});

/// Controller pour creer/modifier le profil createur
class CreatorProfileController extends AsyncNotifier<void> {
  @override
  FutureOr<void> build() {}

  Future<void> createProfile(CreatorProfile profile) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final userId = ref.read(currentFirebaseUserProvider)!.uid;
      await ref.read(userFirestoreServiceProvider).createCreatorProfile(userId, profile);
    });
  }

  /// Cree le profil avec upload logo optionnel + marque onboardingCompleted
  Future<void> createProfileWithLogo(CreatorProfile profile, File? logoFile) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final userId = ref.read(currentFirebaseUserProvider)!.uid;

      String? logoUrl;
      if (logoFile != null) {
        logoUrl = await ref.read(storageServiceProvider).uploadBusinessLogo(userId, logoFile);
      }

      final finalProfile = logoUrl != null
          ? profile.copyWith(businessLogoUrl: logoUrl)
          : profile;

      await ref.read(userFirestoreServiceProvider).createCreatorProfile(userId, finalProfile);

      // Marquer onboarding comme termine
      await ref.read(userFirestoreServiceProvider).update(
        userId,
        {'onboardingCompleted': true},
      );
    });
  }

  Future<void> updateProfile(String profileId, Map<String, dynamic> data) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final userId = ref.read(currentFirebaseUserProvider)!.uid;
      await ref.read(userFirestoreServiceProvider).updateCreatorProfile(userId, profileId, data);
    });
  }
}

final creatorProfileControllerProvider =
    AsyncNotifierProvider<CreatorProfileController, void>(
  () => CreatorProfileController(),
);
