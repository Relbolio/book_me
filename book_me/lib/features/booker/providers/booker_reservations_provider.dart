import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/shared_providers.dart';
import '../../../data/Datamodel/models/reservation.dart';
import '../../auth/providers/auth_provider.dart';

/// Reservations du reservant courant
final bookerReservationsProvider = StreamProvider<List<Reservation>>((ref) {
  final firebaseUser = ref.watch(currentFirebaseUserProvider);
  if (firebaseUser == null) return Stream.value([]);
  return ref.watch(reservationFirestoreServiceProvider).watchByReservant(firebaseUser.uid);
});

/// Detail d'une reservation
final reservationDetailProvider =
    StreamProvider.family<Reservation?, String>((ref, reservationId) {
  return ref.watch(reservationFirestoreServiceProvider).watchById(reservationId);
});
