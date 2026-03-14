import 'package:cloud_firestore/cloud_firestore.dart';

import '../../config/constants/firestore_paths.dart';
import '../../data/Datamodel/models/favorite.dart';
import 'base_firestore_service.dart';

class FavoriteFirestoreService extends BaseFirestoreService<Favorite> {
  FavoriteFirestoreService({required super.firestore});

  @override
  CollectionReference<Favorite> get collectionRef =>
      firestore.collection(FirestorePaths.favorites).withConverter<Favorite>(
            fromFirestore: (snap, _) => Favorite.fromJson({'id': snap.id, ...snap.data()!}),
            toFirestore: (fav, _) => fav.toJson()..remove('id'),
          );

  /// Favoris d'un reservant
  Stream<List<Favorite>> watchByReservant(String reservantId) => watchAll(
        queryBuilder: (q) => q
            .where('reservantId', isEqualTo: reservantId)
            .orderBy('createdAt', descending: true),
      );

  /// Verifie si une session est en favori
  Future<bool> isFavorite(String reservantId, String sessionId) async {
    final results = await getAll(
      queryBuilder: (q) => q
          .where('reservantId', isEqualTo: reservantId)
          .where('sessionId', isEqualTo: sessionId)
          .limit(1),
    );
    return results.isNotEmpty;
  }

  /// Toggle favori (ajoute ou supprime)
  Future<void> toggle(String reservantId, String sessionId) async {
    final existing = await getAll(
      queryBuilder: (q) => q
          .where('reservantId', isEqualTo: reservantId)
          .where('sessionId', isEqualTo: sessionId)
          .limit(1),
    );

    if (existing.isNotEmpty) {
      // Retrouver le doc ID pour supprimer
      final snap = await firestore
          .collection(FirestorePaths.favorites)
          .where('reservantId', isEqualTo: reservantId)
          .where('sessionId', isEqualTo: sessionId)
          .limit(1)
          .get();
      if (snap.docs.isNotEmpty) {
        await snap.docs.first.reference.delete();
      }
    } else {
      final fav = Favorite(
        id: firestore.collection(FirestorePaths.favorites).doc().id,
        reservantId: reservantId,
        sessionId: sessionId,
        createdAt: DateTime.now(),
      );
      await create(fav.id, fav);
    }
  }
}
