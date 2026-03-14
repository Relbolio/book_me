import 'package:cloud_firestore/cloud_firestore.dart';

import '../../config/constants/firestore_paths.dart';
import '../../data/Datamodel/models/review.dart';
import 'base_firestore_service.dart';

class ReviewFirestoreService extends BaseFirestoreService<Review> {
  ReviewFirestoreService({required super.firestore});

  @override
  CollectionReference<Review> get collectionRef =>
      firestore.collection(FirestorePaths.reviews).withConverter<Review>(
            fromFirestore: (snap, _) => Review.fromJson({'id': snap.id, ...snap.data()!}),
            toFirestore: (review, _) => review.toJson()..remove('id'),
          );

  /// Avis pour une session (affiches sur la page session)
  Stream<List<Review>> watchBySession(String sessionId) => watchAll(
        queryBuilder: (q) => q
            .where('sessionId', isEqualTo: sessionId)
            .orderBy('createdAt', descending: true),
      );

  /// Avis pour un createur (affiche sur le profil)
  Stream<List<Review>> watchByCreator(String creatorId) => watchAll(
        queryBuilder: (q) => q
            .where('creatorId', isEqualTo: creatorId)
            .orderBy('createdAt', descending: true),
      );

  /// Verifie si un avis existe deja pour une reservation (unicite)
  Future<bool> existsForReservation(String reservationId) async {
    final results = await getAll(
      queryBuilder: (q) =>
          q.where('reservationId', isEqualTo: reservationId).limit(1),
    );
    return results.isNotEmpty;
  }
}
