import 'package:cloud_firestore/cloud_firestore.dart';

import '../../config/constants/firestore_paths.dart';
import '../../data/Datamodel/models/session.dart';
import '../../data/Datamodel/models/service.dart';
import '../../data/Datamodel/models/time_slot.dart';
import '../../data/Datamodel/models/weekly_schedule.dart';
import '../../data/Datamodel/models/unavailability_period.dart';
import '../../data/Datamodel/enums/sector.dart';
import '../../data/Datamodel/enums/session_status.dart';
import '../../data/Datamodel/enums/session_visibility.dart';
import 'base_firestore_service.dart';

class SessionFirestoreService extends BaseFirestoreService<Session> {
  SessionFirestoreService({required super.firestore});

  @override
  CollectionReference<Session> get collectionRef =>
      firestore.collection(FirestorePaths.sessions).withConverter<Session>(
            fromFirestore: (snap, _) => Session.fromJson({'id': snap.id, ...snap.data()!}),
            toFirestore: (session, _) => session.toJson()..remove('id'),
          );

  // ── Sessions par createur ──

  Stream<List<Session>> watchByCreator(String creatorId) => watchAll(
        queryBuilder: (q) => q
            .where('creatorId', isEqualTo: creatorId)
            .orderBy('createdAt', descending: true),
      );

  // ── Sessions paginées par createur ──

  Future<List<Session>> getByCreatorPaginated({
    required String creatorId,
    required int limit,
    DocumentSnapshot? startAfter,
  }) async {
    Query<Session> query = collectionRef
        .where('creatorId', isEqualTo: creatorId)
        .orderBy('createdAt', descending: true)
        .limit(limit);
    if (startAfter != null) {
      query = query.startAfterDocument(startAfter);
    }
    final snapshot = await query.get();
    return snapshot.docs.map((d) => d.data()).toList();
  }

  /// Retourne le dernier DocumentSnapshot pour la pagination
  Future<QuerySnapshot<Session>?> getByCreatorPaginatedRaw({
    required String creatorId,
    required int limit,
    DocumentSnapshot? startAfter,
  }) async {
    Query<Session> query = collectionRef
        .where('creatorId', isEqualTo: creatorId)
        .orderBy('createdAt', descending: true)
        .limit(limit);
    if (startAfter != null) {
      query = query.startAfterDocument(startAfter);
    }
    final snapshot = await query.get();
    return snapshot.docs.isEmpty ? null : snapshot;
  }

  // ── Sessions publiques par secteur ──

  Stream<List<Session>> watchPublicBySector(Sector sector) => watchAll(
        queryBuilder: (q) => q
            .where('sector', isEqualTo: sector.value)
            .where('status', isEqualTo: SessionStatus.published.value)
            .where('visibility', isEqualTo: SessionVisibility.public_.value),
      );

  // ── Sessions publiques (toutes) ──

  Stream<List<Session>> watchPublicSessions() => watchAll(
        queryBuilder: (q) => q
            .where('status', isEqualTo: SessionStatus.published.value)
            .where('visibility', isEqualTo: SessionVisibility.public_.value),
      );

  // ── Sessions en vedette (mieux notees) ──

  Stream<List<Session>> watchFeaturedSessions({int limit = 6}) => watchAll(
        queryBuilder: (q) => q
            .where('status', isEqualTo: SessionStatus.published.value)
            .where('visibility', isEqualTo: SessionVisibility.public_.value)
            .orderBy('createdAt', descending: true)
            .limit(limit),
      );

  // ── Recherche paginee avec filtres combinables ──

  Future<List<Session>> searchPublicSessions({
    Sector? sector,
    int limit = 20,
    DocumentSnapshot? startAfter,
  }) async {
    Query<Session> query = collectionRef
        .where('status', isEqualTo: SessionStatus.published.value)
        .where('visibility', isEqualTo: SessionVisibility.public_.value);
    if (sector != null) {
      query = query.where('sector', isEqualTo: sector.value);
    }
    query = query.orderBy('createdAt', descending: true).limit(limit);
    if (startAfter != null) {
      query = query.startAfterDocument(startAfter);
    }
    final snapshot = await query.get();
    return snapshot.docs.map((d) => d.data()).toList();
  }

  /// Retourne le QuerySnapshot brut pour la pagination
  Future<QuerySnapshot<Session>?> searchPublicSessionsRaw({
    Sector? sector,
    int limit = 20,
    DocumentSnapshot? startAfter,
  }) async {
    Query<Session> query = collectionRef
        .where('status', isEqualTo: SessionStatus.published.value)
        .where('visibility', isEqualTo: SessionVisibility.public_.value);
    if (sector != null) {
      query = query.where('sector', isEqualTo: sector.value);
    }
    query = query.orderBy('createdAt', descending: true).limit(limit);
    if (startAfter != null) {
      query = query.startAfterDocument(startAfter);
    }
    final snapshot = await query.get();
    return snapshot.docs.isEmpty ? null : snapshot;
  }

  // ── Session par URL unique ──

  Future<Session?> getByUniqueUrl(String url) async {
    final results = await getAll(
      queryBuilder: (q) => q.where('uniqueUrl', isEqualTo: url).limit(1),
    );
    return results.isEmpty ? null : results.first;
  }

  // ── Services (sous-collection) ──

  CollectionReference<Service> _servicesRef(String sessionId) =>
      firestore.collection(FirestorePaths.services(sessionId)).withConverter<Service>(
            fromFirestore: (snap, _) => Service.fromJson({'id': snap.id, ...snap.data()!}),
            toFirestore: (service, _) => service.toJson()..remove('id'),
          );

  Stream<List<Service>> watchServices(String sessionId) =>
      _servicesRef(sessionId)
          .orderBy('displayOrder')
          .snapshots()
          .map((snap) => snap.docs.map((d) => d.data()).toList());

  Future<void> createService(String sessionId, Service service) async =>
      _servicesRef(sessionId).doc(service.id).set(service);

  Future<void> deleteService(String sessionId, String serviceId) async =>
      _servicesRef(sessionId).doc(serviceId).delete();

  // ── TimeSlots (sous-collection) ──

  CollectionReference<TimeSlot> _timeSlotsRef(String sessionId) =>
      firestore.collection(FirestorePaths.timeSlots(sessionId)).withConverter<TimeSlot>(
            fromFirestore: (snap, _) => TimeSlot.fromJson({'id': snap.id, ...snap.data()!}),
            toFirestore: (slot, _) => slot.toJson()..remove('id'),
          );

  Stream<List<TimeSlot>> watchAvailableSlots(String sessionId, DateTime date) {
    final startOfDay = DateTime(date.year, date.month, date.day);
    final endOfDay = startOfDay.add(const Duration(days: 1));

    return _timeSlotsRef(sessionId)
        .where('startDateTime', isGreaterThanOrEqualTo: startOfDay.toIso8601String())
        .where('startDateTime', isLessThan: endOfDay.toIso8601String())
        .snapshots()
        .map((snap) => snap.docs.map((d) => d.data()).toList());
  }

  Future<void> createTimeSlot(String sessionId, TimeSlot slot) async =>
      _timeSlotsRef(sessionId).doc(slot.id).set(slot);

  // ── WeeklySchedule (sous-collection) ──

  CollectionReference<WeeklySchedule> _weeklyScheduleRef(String sessionId) =>
      firestore
          .collection(FirestorePaths.weeklySchedules(sessionId))
          .withConverter<WeeklySchedule>(
            fromFirestore: (snap, _) =>
                WeeklySchedule.fromJson({'id': snap.id, ...snap.data()!}),
            toFirestore: (schedule, _) => schedule.toJson()..remove('id'),
          );

  Stream<List<WeeklySchedule>> watchWeeklySchedule(String sessionId) =>
      _weeklyScheduleRef(sessionId)
          .snapshots()
          .map((snap) => snap.docs.map((d) => d.data()).toList());

  Future<void> setWeeklySchedule(String sessionId, WeeklySchedule schedule) async =>
      _weeklyScheduleRef(sessionId).doc(schedule.id).set(schedule);

  // ── Unavailabilities (sous-collection) ──

  CollectionReference<UnavailabilityPeriod> _unavailabilitiesRef(String sessionId) =>
      firestore
          .collection(FirestorePaths.unavailabilities(sessionId))
          .withConverter<UnavailabilityPeriod>(
            fromFirestore: (snap, _) =>
                UnavailabilityPeriod.fromJson({'id': snap.id, ...snap.data()!}),
            toFirestore: (period, _) => period.toJson()..remove('id'),
          );

  Stream<List<UnavailabilityPeriod>> watchUnavailabilities(String sessionId) =>
      _unavailabilitiesRef(sessionId)
          .snapshots()
          .map((snap) => snap.docs.map((d) => d.data()).toList());

  Future<void> addUnavailability(String sessionId, UnavailabilityPeriod period) async =>
      _unavailabilitiesRef(sessionId).doc(period.id).set(period);
}
