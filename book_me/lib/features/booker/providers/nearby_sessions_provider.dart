import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../config/constants/app_constants.dart';
import '../../../core/providers/shared_providers.dart';
import '../../../data/Datamodel/enums/reservation_type.dart';
import '../../../data/Datamodel/models/session.dart';
import '../../../services/location/location_service.dart';
import 'location_provider.dart';

/// Session avec distance calculee
class NearbySession {
  final Session session;
  final double distanceKm;

  const NearbySession({required this.session, required this.distanceKm});
}

/// Sessions a proximite triees par distance
final nearbySessionsProvider =
    StreamProvider.autoDispose<List<NearbySession>>((ref) {
  final userLocation = ref.watch(userLocationProvider).value;
  if (userLocation == null) return Stream.value([]);

  return ref
      .watch(sessionFirestoreServiceProvider)
      .watchPublicSessions()
      .map((sessions) {
    final nearby = <NearbySession>[];

    for (final session in sessions) {
      if (session.latitude == null || session.longitude == null) continue;
      if (session.reservationType == ReservationType.enLigne) continue;

      final distance = LocationService.calculateDistanceKm(
        userLocation.latitude,
        userLocation.longitude,
        session.latitude!,
        session.longitude!,
      );

      if (distance <= AppConstants.defaultSearchRadiusKm) {
        nearby.add(NearbySession(session: session, distanceKm: distance));
      }
    }

    nearby.sort((a, b) => a.distanceKm.compareTo(b.distanceKm));
    return nearby.take(AppConstants.nearbySessionsLimit).toList();
  });
});
