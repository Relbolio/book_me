import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/Datamodel/enums/sector.dart';
import '../../../core/providers/firebase_providers.dart';
import '../../../config/constants/firestore_paths.dart';
import '../../../data/Datamodel/models/creator_profile.dart';
import '../../auth/providers/auth_provider.dart';
import 'creator_profile_provider.dart';

/// Etat du formulaire de creation de profil business
class ProfileFormState {
  const ProfileFormState({
    this.selectedSector,
    this.selectedImage,
    this.isSubmitting = false,
  });

  final Sector? selectedSector;
  final File? selectedImage;
  final bool isSubmitting;

  ProfileFormState copyWith({
    Sector? selectedSector,
    File? selectedImage,
    bool? isSubmitting,
    bool clearImage = false,
  }) {
    return ProfileFormState(
      selectedSector: selectedSector ?? this.selectedSector,
      selectedImage: clearImage ? null : (selectedImage ?? this.selectedImage),
      isSubmitting: isSubmitting ?? this.isSubmitting,
    );
  }
}

class ProfileFormNotifier extends Notifier<ProfileFormState> {
  @override
  ProfileFormState build() => const ProfileFormState();

  void setSector(Sector sector) {
    state = state.copyWith(selectedSector: sector);
  }

  void setImage(File file) {
    state = state.copyWith(selectedImage: file);
  }

  void removeImage() {
    state = state.copyWith(clearImage: true);
  }

  /// Soumet le formulaire — retourne true si succes
  Future<bool> submit({
    required String businessName,
    required String businessDescription,
    String? physicalAddress,
    String? defaultVisioLink,
  }) async {
    if (state.isSubmitting) return false;
    state = state.copyWith(isSubmitting: true);

    try {
      final userId = ref.read(currentFirebaseUserProvider)!.uid;
      final firestore = ref.read(firestoreProvider);
      final docId = firestore.collection(FirestorePaths.creatorProfile(userId)).doc().id;
      final profile = CreatorProfile(
        id: docId,
        userId: userId,
        businessName: businessName,
        businessDescription: businessDescription,
        sector: state.selectedSector!,
        physicalAddress: physicalAddress,
        defaultVisioLink: defaultVisioLink,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      await ref
          .read(creatorProfileControllerProvider.notifier)
          .createProfileWithLogo(profile, state.selectedImage);

      // Verifier si le controller a eu une erreur
      final controllerState = ref.read(creatorProfileControllerProvider);
      if (controllerState.hasError) {
        state = state.copyWith(isSubmitting: false);
        return false;
      }

      state = state.copyWith(isSubmitting: false);
      return true;
    } catch (_) {
      state = state.copyWith(isSubmitting: false);
      return false;
    }
  }
}

final profileFormProvider =
    NotifierProvider<ProfileFormNotifier, ProfileFormState>(
  ProfileFormNotifier.new,
);
