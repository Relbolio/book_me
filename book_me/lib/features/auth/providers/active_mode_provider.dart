import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/Datamodel/enums/user_role.dart';
import 'auth_provider.dart';

/// Mode actif de l'utilisateur — createur ou reservant.
/// Distinct du role en base : permet de basculer sans modifier Firestore.
enum ActiveMode { creator, booker }

class ActiveModeNotifier extends Notifier<ActiveMode> {
  @override
  ActiveMode build() {
    final profile = ref.watch(currentUserProfileProvider).value;
    if (profile == null) return ActiveMode.booker;
    return switch (profile.role) {
      UserRole.creator || UserRole.dual => ActiveMode.creator,
      UserRole.booker => ActiveMode.booker,
    };
  }

  void switchMode() {
    state = state == ActiveMode.creator
        ? ActiveMode.booker
        : ActiveMode.creator;
  }
}

final activeModeProvider = NotifierProvider<ActiveModeNotifier, ActiveMode>(
  () => ActiveModeNotifier(),
);
