import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/shared_providers.dart';
import '../../../data/Datamodel/models/time_slot.dart';

/// Creneaux disponibles pour une session a une date
final availableSlotsProvider =
    StreamProvider.family<List<TimeSlot>, ({String sessionId, DateTime date})>((ref, params) {
  return ref
      .watch(sessionFirestoreServiceProvider)
      .watchAvailableSlots(params.sessionId, params.date);
});

/// Controller du processus de reservation
class BookingController extends AsyncNotifier<void> {
  @override
  FutureOr<void> build() {}

  Future<void> createReservation({
    required String sessionId,
    required String creatorId,
    required String reservantId,
    required String slotId,
    required List<String> serviceIds,
    required int totalAmount,
    required int commissionAmount,
    required String? notes,
  }) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      // TODO: Implementer la logique complete de creation de reservation
      final reservationService = ref.read(reservationFirestoreServiceProvider);
      // ...
    });
  }
}

final bookingControllerProvider = AsyncNotifierProvider<BookingController, void>(
  () => BookingController(),
);
