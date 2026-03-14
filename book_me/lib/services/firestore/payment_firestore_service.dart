import 'package:cloud_firestore/cloud_firestore.dart';

import '../../config/constants/firestore_paths.dart';
import '../../data/Datamodel/models/payment.dart';
import '../../data/Datamodel/models/payout.dart';
import 'base_firestore_service.dart';

class PaymentFirestoreService extends BaseFirestoreService<Payment> {
  PaymentFirestoreService({required super.firestore});

  @override
  CollectionReference<Payment> get collectionRef =>
      firestore.collection(FirestorePaths.payments).withConverter<Payment>(
            fromFirestore: (snap, _) => Payment.fromJson({'id': snap.id, ...snap.data()!}),
            toFirestore: (payment, _) => payment.toJson()..remove('id'),
          );

  // ── Paiements par reservation ──

  Future<Payment?> getByReservation(String reservationId) async {
    final results = await getAll(
      queryBuilder: (q) =>
          q.where('reservationId', isEqualTo: reservationId).limit(1),
    );
    return results.isEmpty ? null : results.first;
  }

  // ── Payouts ──

  CollectionReference<Payout> get _payoutsRef =>
      firestore.collection(FirestorePaths.payouts).withConverter<Payout>(
            fromFirestore: (snap, _) => Payout.fromJson({'id': snap.id, ...snap.data()!}),
            toFirestore: (payout, _) => payout.toJson()..remove('id'),
          );

  Stream<List<Payout>> watchPayoutsByCreator(String creatorId) =>
      _payoutsRef
          .where('creatorId', isEqualTo: creatorId)
          .orderBy('requestedAt', descending: true)
          .snapshots()
          .map((snap) => snap.docs.map((d) => d.data()).toList());

  Future<void> createPayout(Payout payout) async =>
      _payoutsRef.doc(payout.id).set(payout);

  // ── Revenus par createur (paiements recus) ──

  Stream<List<Payment>> watchPaymentsByCreator(String creatorId) =>
      watchAll(
        queryBuilder: (q) => q
            .where('creatorId', isEqualTo: creatorId)
            .where('status', isEqualTo: 'completed')
            .orderBy('completedAt', descending: true),
      );
}
