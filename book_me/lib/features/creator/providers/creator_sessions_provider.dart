import 'dart:async';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../config/constants/app_constants.dart';
import '../../../core/providers/shared_providers.dart';
import '../../../data/Datamodel/enums/enums.dart';
import '../../../data/Datamodel/models/reservation.dart';
import '../../../data/Datamodel/models/session.dart';
import '../../../data/Datamodel/models/service.dart';
import '../../../data/Datamodel/models/time_slot.dart';
import '../../../data/Datamodel/models/weekly_schedule.dart';
import '../../../data/Datamodel/sector_config/sector_config.dart';
import '../../../data/Datamodel/sector_config/sector_config_registry.dart';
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

/// Reservations recentes d'une session (limite a 5)
final sessionReservationsProvider = StreamProvider.family<List<Reservation>, String>((ref, sessionId) {
  return ref.watch(reservationFirestoreServiceProvider)
      .watchBySession(sessionId)
      .map((list) => list.take(5).toList());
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

      // Upload image de couverture si presente
      String? coverImageUrl;
      if (draft.coverImagePath != null) {
        final storageService = ref.read(storageServiceProvider);
        final file = File(draft.coverImagePath!);
        if (file.existsSync()) {
          coverImageUrl = await storageService.uploadSessionCover(
            sessionId!,
            file,
          );
        }
      }

      // Calculer le recurrencePattern
      String? recurrencePattern;
      if (draft.isRecurrent) {
        recurrencePattern = 'weekly_${draft.recurrenceWeeks}w';
      }

      // Creer la session
      final session = Session(
        id: sessionId!,
        creatorId: firebaseUser.uid,
        name: draft.sessionName,
        description: draft.sessionDescription,
        coverImageUrl: coverImageUrl,
        sector: draft.sector,
        visibility: draft.visibility,
        status: SessionStatus.published,
        // DEV: lien GitHub Pages pour tests deep link
        // PROD: remplacer par AppConstants.deepLinkBaseUrl → https://bookme.app/s/{id}
        uniqueUrl: '${AppConstants.deepLinkDevBaseUrl}$sessionId',
        reservationType: draft.reservationType,
        capacityPerSlot: draft.capacityPerSlot,
        confirmationMode: draft.confirmationMode,
        cancellationPolicyHours: draft.cancellationPolicyHours,
        isRecurrent: draft.isRecurrent,
        recurrencePattern: recurrencePattern,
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

      // Generer et creer les TimeSlots
      final sectorConfig = SectorConfigRegistry.getConfig(draft.sector);
      final timeSlots = _generateTimeSlots(
        sessionId: sessionId!,
        draft: draft,
        sectorConfig: sectorConfig,
        baseDate: now,
      );
      for (final slot in timeSlots) {
        await sessionService.createTimeSlot(sessionId!, slot);
      }
    });
    return sessionId;
  }

  /// Genere les TimeSlots selon le type de planning
  List<TimeSlot> _generateTimeSlots({
    required String sessionId,
    required SessionDraftState draft,
    required SectorConfig sectorConfig,
    required DateTime baseDate,
  }) {
    final slots = <TimeSlot>[];
    final scheduleType = sectorConfig.scheduleType;

    switch (scheduleType) {
      case ScheduleType.weekly:
        _generateWeeklySlots(slots, sessionId, draft, baseDate);
      case ScheduleType.continuous:
        _generateContinuousSlots(slots, sessionId, draft);
      case ScheduleType.specificDates:
        _generateSpecificDateSlots(slots, sessionId, draft);
      case ScheduleType.largePlages:
        _generateLargePlagesSlots(slots, sessionId, draft, baseDate);
    }

    return slots;
  }

  void _generateWeeklySlots(
    List<TimeSlot> slots,
    String sessionId,
    SessionDraftState draft,
    DateTime baseDate,
  ) {
    // Calculer la duree de creneau depuis les services
    final slotDuration = _computeSlotDuration(draft);
    final pause = draft.pauseBetweenMinutes ?? 0;
    final weeks = draft.isRecurrent ? draft.recurrenceWeeks : 1;

    for (var week = 0; week < weeks; week++) {
      final weekStart = baseDate.add(Duration(days: week * 7));
      for (final dw in draft.weeklySchedules) {
        if (!dw.isOpen) continue;
        final dayOffset = _dayOfWeekOffset(dw.dayOfWeek, weekStart);
        final date = weekStart.add(Duration(days: dayOffset));

        final startParts = dw.startTime.split(':');
        final endParts = dw.endTime.split(':');
        var cursor = DateTime(
          date.year, date.month, date.day,
          int.parse(startParts[0]), int.parse(startParts[1]),
        );
        final dayEnd = DateTime(
          date.year, date.month, date.day,
          int.parse(endParts[0]), int.parse(endParts[1]),
        );

        while (cursor.add(Duration(minutes: slotDuration)).compareTo(dayEnd) <= 0) {
          final slotEnd = cursor.add(Duration(minutes: slotDuration));
          slots.add(TimeSlot(
            id: '${sessionId}_slot_${slots.length}',
            sessionId: sessionId,
            startDateTime: cursor,
            endDateTime: slotEnd,
            capacityTotal: draft.capacityPerSlot,
            status: SlotStatus.available,
          ));
          cursor = slotEnd.add(Duration(minutes: pause));
        }
      }
    }
  }

  void _generateContinuousSlots(
    List<TimeSlot> slots,
    String sessionId,
    SessionDraftState draft,
  ) {
    if (draft.dateRangeStart == null || draft.dateRangeEnd == null) return;
    var date = draft.dateRangeStart!;
    while (date.isBefore(draft.dateRangeEnd!)) {
      final checkIn = DateTime(date.year, date.month, date.day, 14);
      final checkOut = DateTime(date.year, date.month, date.day + 1, 11);
      slots.add(TimeSlot(
        id: '${sessionId}_slot_${slots.length}',
        sessionId: sessionId,
        startDateTime: checkIn,
        endDateTime: checkOut,
        capacityTotal: draft.capacityPerSlot,
        status: SlotStatus.available,
      ));
      date = date.add(const Duration(days: 1));
    }
  }

  void _generateSpecificDateSlots(
    List<TimeSlot> slots,
    String sessionId,
    SessionDraftState draft,
  ) {
    for (final date in draft.specificDates) {
      final start = DateTime(date.year, date.month, date.day, 9);
      final end = DateTime(date.year, date.month, date.day, 17);
      slots.add(TimeSlot(
        id: '${sessionId}_slot_${slots.length}',
        sessionId: sessionId,
        startDateTime: start,
        endDateTime: end,
        capacityTotal: draft.capacityPerSlot,
        status: SlotStatus.available,
      ));
    }
  }

  void _generateLargePlagesSlots(
    List<TimeSlot> slots,
    String sessionId,
    SessionDraftState draft,
    DateTime baseDate,
  ) {
    final (startHour, endHour) = switch (draft.largePlageType) {
      'matin' => (8, 12),
      'apres-midi' => (13, 18),
      _ => (8, 18), // journee
    };
    // Generer pour les 4 prochaines semaines par defaut
    for (var day = 0; day < 28; day++) {
      final date = baseDate.add(Duration(days: day));
      // Sauter weekends
      if (date.weekday == DateTime.saturday ||
          date.weekday == DateTime.sunday) continue;
      final start = DateTime(date.year, date.month, date.day, startHour);
      final end = DateTime(date.year, date.month, date.day, endHour);
      slots.add(TimeSlot(
        id: '${sessionId}_slot_${slots.length}',
        sessionId: sessionId,
        startDateTime: start,
        endDateTime: end,
        capacityTotal: draft.capacityPerSlot,
        status: SlotStatus.available,
      ));
    }
  }

  /// Calcule la duree de creneau depuis les services (prend le max)
  int _computeSlotDuration(SessionDraftState draft) {
    var maxDuration = 30; // defaut 30 min
    for (final service in draft.services) {
      final duration = service.sectorData['durationMinutes'];
      if (duration is int && duration > maxDuration) {
        maxDuration = duration;
      }
      final durationStr = service.sectorData['durationMinutes'];
      if (durationStr is String) {
        final parsed = int.tryParse(durationStr);
        if (parsed != null && parsed > maxDuration) maxDuration = parsed;
      }
    }
    return maxDuration;
  }

  /// Offset en jours entre le debut de semaine et un DayOfWeek
  int _dayOfWeekOffset(DayOfWeek day, DateTime weekStart) {
    final targetIndex = DayOfWeek.values.indexOf(day);
    // weekStart.weekday : 1=Monday ... 7=Sunday
    final currentIndex = weekStart.weekday - 1;
    var offset = targetIndex - currentIndex;
    if (offset < 0) offset += 7;
    return offset;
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
