import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../config/constants/app_constants.dart';
import '../../../core/providers/shared_providers.dart';
import '../../../data/Datamodel/enums/enums.dart';
import '../../../data/Datamodel/models/session.dart';
import '../../../data/Datamodel/models/service.dart';
import '../../../data/Datamodel/models/weekly_schedule.dart';
import '../../auth/providers/auth_provider.dart';
import 'session_draft_provider.dart';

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

  /// Creation complete d'une session depuis le draft
  Future<String?> createSessionComplete(SessionDraftState draft) async {
    state = const AsyncLoading();
    String? sessionId;
    state = await AsyncValue.guard(() async {
      final firebaseUser = ref.read(currentFirebaseUserProvider);
      if (firebaseUser == null) throw Exception('User not authenticated');

      final sessionService = ref.read(sessionFirestoreServiceProvider);
      final now = DateTime.now();
      sessionId = now.millisecondsSinceEpoch.toString();

      // Creer la session
      final session = Session(
        id: sessionId!,
        creatorId: firebaseUser.uid,
        name: draft.sessionName,
        description: draft.sessionDescription,
        coverImageUrl: draft.coverImagePath,
        sector: draft.sector,
        visibility: draft.visibility,
        status: SessionStatus.published,
        uniqueUrl: '${AppConstants.deepLinkBaseUrl}$sessionId',
        reservationType: draft.reservationType,
        capacityPerSlot: draft.capacityPerSlot,
        confirmationMode: draft.confirmationMode,
        cancellationPolicyHours: draft.cancellationPolicyHours,
        isRecurrent: draft.isRecurrent,
        createdAt: now,
        publishedAt: now,
        updatedAt: now,
      );
      await sessionService.create(session.id, session);

      // Creer les services
      for (var i = 0; i < draft.services.length; i++) {
        final ds = draft.services[i];
        final service = Service(
          id: '${sessionId}_service_$i',
          sessionId: sessionId!,
          name: ds.name,
          description: ds.description.isEmpty ? null : ds.description,
          displayOrder: i,
          sectorData: ds.sectorData,
          createdAt: now,
          updatedAt: now,
        );
        await sessionService.createService(sessionId!, service);
      }

      // Creer les weekly schedules
      for (var i = 0; i < draft.weeklySchedules.length; i++) {
        final dw = draft.weeklySchedules[i];
        if (!dw.isOpen) continue;
        final schedule = WeeklySchedule(
          id: '${sessionId}_schedule_$i',
          sessionId: sessionId!,
          dayOfWeek: dw.dayOfWeek,
          startTime: dw.startTime,
          endTime: dw.endTime,
          isOpen: dw.isOpen,
        );
        await sessionService.setWeeklySchedule(sessionId!, schedule);
      }
    });
    return sessionId;
  }

  /// Sauvegarde en brouillon Firestore
  Future<String?> saveDraftToFirestore(SessionDraftState draft) async {
    state = const AsyncLoading();
    String? sessionId;
    state = await AsyncValue.guard(() async {
      final firebaseUser = ref.read(currentFirebaseUserProvider);
      if (firebaseUser == null) throw Exception('User not authenticated');

      final sessionService = ref.read(sessionFirestoreServiceProvider);
      final now = DateTime.now();
      sessionId = now.millisecondsSinceEpoch.toString();

      final session = Session(
        id: sessionId!,
        creatorId: firebaseUser.uid,
        name: draft.sessionName,
        description: draft.sessionDescription,
        sector: draft.sector,
        visibility: draft.visibility,
        status: SessionStatus.draft,
        reservationType: draft.reservationType,
        capacityPerSlot: draft.capacityPerSlot,
        confirmationMode: draft.confirmationMode,
        cancellationPolicyHours: draft.cancellationPolicyHours,
        createdAt: now,
        updatedAt: now,
      );
      await sessionService.create(session.id, session);
    });
    return sessionId;
  }
}

final sessionControllerProvider = AsyncNotifierProvider<SessionController, void>(
  () => SessionController(),
);
