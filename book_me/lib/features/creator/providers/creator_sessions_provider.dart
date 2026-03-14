import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/shared_providers.dart';
import '../../../data/Datamodel/models/session.dart';
import '../../../data/Datamodel/models/service.dart';
import '../../auth/providers/auth_provider.dart';

/// Liste des sessions du createur courant
final creatorSessionsProvider = StreamProvider<List<Session>>((ref) {
  final firebaseUser = ref.watch(currentFirebaseUserProvider);
  if (firebaseUser == null) return Stream.value([]);
  return ref.watch(sessionFirestoreServiceProvider).watchByCreator(firebaseUser.uid);
});

/// Detail d'une session par ID
final sessionDetailProvider = StreamProvider.family<Session?, String>((ref, sessionId) {
  return ref.watch(sessionFirestoreServiceProvider).watchById(sessionId);
});

/// Services d'une session
final sessionServicesProvider = StreamProvider.family<List<Service>, String>((ref, sessionId) {
  return ref.watch(sessionFirestoreServiceProvider).watchServices(sessionId);
});

/// Controller pour la creation/modification de sessions
class SessionController extends AsyncNotifier<void> {
  @override
  FutureOr<void> build() {}

  Future<void> createSession(Session session, List<Service> services) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final sessionService = ref.read(sessionFirestoreServiceProvider);
      await sessionService.create(session.id, session);
      for (final service in services) {
        await sessionService.createService(session.id, service);
      }
    });
  }

  Future<void> updateSession(String sessionId, Map<String, dynamic> data) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await ref.read(sessionFirestoreServiceProvider).update(sessionId, data);
    });
  }

  Future<void> deleteSession(String sessionId) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await ref.read(sessionFirestoreServiceProvider).delete(sessionId);
    });
  }
}

final sessionControllerProvider = AsyncNotifierProvider<SessionController, void>(
  () => SessionController(),
);
