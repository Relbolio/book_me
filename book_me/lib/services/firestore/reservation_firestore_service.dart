import 'package:cloud_firestore/cloud_firestore.dart';

import '../../config/constants/firestore_paths.dart';
import '../../data/Datamodel/models/reservation.dart';
import '../../data/Datamodel/models/reservation_service.dart';
import '../../data/Datamodel/models/reservation_sector_data.dart';
import '../../data/Datamodel/enums/reservation_status.dart';
import 'base_firestore_service.dart';

class ReservationFirestoreService extends BaseFirestoreService<Reservation> {
  ReservationFirestoreService({required super.firestore});

  @override
  CollectionReference<Reservation> get collectionRef =>
      firestore.collection(FirestorePaths.reservations).withConverter<Reservation>(
            fromFirestore: (snap, _) => Reservation.fromJson({'id': snap.id, ...snap.data()!}),
            toFirestore: (res, _) => res.toJson()..remove('id'),
          );

  // ── Par createur ──

  Stream<List<Reservation>> watchByCreator(String creatorId) => watchAll(
        queryBuilder: (q) => q
            .where('creatorId', isEqualTo: creatorId)
            .orderBy('createdAt', descending: true),
      );

  Stream<List<Reservation>> watchByCreatorAndStatus(
    String creatorId,
    ReservationStatus status,
  ) =>
      watchAll(
        queryBuilder: (q) => q
            .where('creatorId', isEqualTo: creatorId)
            .where('status', isEqualTo: status.name)
            .orderBy('createdAt', descending: true),
      );

  // ── Par reservant ──

  Stream<List<Reservation>> watchByReservant(String reservantId) => watchAll(
        queryBuilder: (q) => q
            .where('reservantId', isEqualTo: reservantId)
            .orderBy('createdAt', descending: true),
      );

  // ── Par session ──

  Stream<List<Reservation>> watchBySession(String sessionId) => watchAll(
        queryBuilder: (q) => q
            .where('sessionId', isEqualTo: sessionId)
            .orderBy('createdAt', descending: true),
      );

  // ── Services de reservation (sous-collection) ──

  CollectionReference<ReservationService> _reservationServicesRef(String reservationId) =>
      firestore
          .collection(FirestorePaths.reservationServices(reservationId))
          .withConverter<ReservationService>(
            fromFirestore: (snap, _) => ReservationService.fromJson(snap.data()!),
            toFirestore: (rs, _) => rs.toJson(),
          );

  Future<void> addReservationService(
    String reservationId,
    ReservationService service,
  ) async =>
      _reservationServicesRef(reservationId).add(service);

  Future<List<ReservationService>> getReservationServices(String reservationId) async {
    final snap = await _reservationServicesRef(reservationId).get();
    return snap.docs.map((d) => d.data()).toList();
  }

  // ── Sector Data (sous-collection) ──

  Future<void> setSectorData(
    String reservationId,
    ReservationSectorData data,
  ) async {
    await firestore
        .collection(FirestorePaths.sectorData(reservationId))
        .doc('data')
        .set(data.toJson());
  }

  Future<ReservationSectorData?> getSectorData(String reservationId) async {
    final doc = await firestore
        .collection(FirestorePaths.sectorData(reservationId))
        .doc('data')
        .get();
    if (!doc.exists) return null;
    return ReservationSectorData.fromJson(doc.data()!);
  }
}
