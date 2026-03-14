import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/shared_providers.dart';
import '../../../data/Datamodel/models/reservation.dart';
import '../../../data/Datamodel/enums/reservation_status.dart';
import '../../auth/providers/auth_provider.dart';

/// Toutes les reservations du createur
final creatorReservationsProvider = StreamProvider<List<Reservation>>((ref) {
  final firebaseUser = ref.watch(currentFirebaseUserProvider);
  if (firebaseUser == null) return Stream.value([]);
  return ref.watch(reservationFirestoreServiceProvider).watchByCreator(firebaseUser.uid);
});

/// Reservations filtrees par statut
final creatorReservationsByStatusProvider =
    StreamProvider.family<List<Reservation>, ReservationStatus>((ref, status) {
  final firebaseUser = ref.watch(currentFirebaseUserProvider);
  if (firebaseUser == null) return Stream.value([]);
  return ref
      .watch(reservationFirestoreServiceProvider)
      .watchByCreatorAndStatus(firebaseUser.uid, status);
});

/// Controller pour gerer les reservations (valider, refuser, annuler)
class ReservationActionController extends AsyncNotifier<void> {
  @override
  FutureOr<void> build() {}

  Future<void> confirm(String reservationId) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await ref.read(reservationFirestoreServiceProvider).update(reservationId, {
        'status': ReservationStatus.confirmed.name,
        'confirmedAt': DateTime.now().toIso8601String(),
      });
    });
  }

  Future<void> refuse(String reservationId, {String? reason}) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await ref.read(reservationFirestoreServiceProvider).update(reservationId, {
        'status': ReservationStatus.refused.name,
        'cancellationReason': reason,
      });
    });
  }

  Future<void> cancel(String reservationId, {String? reason}) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await ref.read(reservationFirestoreServiceProvider).update(reservationId, {
        'status': ReservationStatus.cancelled.name,
        'cancelledBy': 'creator',
        'cancellationReason': reason,
        'cancelledAt': DateTime.now().toIso8601String(),
      });
    });
  }
}

final reservationActionControllerProvider =
    AsyncNotifierProvider<ReservationActionController, void>(
  () => ReservationActionController(),
);
