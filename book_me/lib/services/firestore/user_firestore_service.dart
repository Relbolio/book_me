import 'package:cloud_firestore/cloud_firestore.dart';

import '../../config/constants/firestore_paths.dart';
import '../../data/Datamodel/models/user.dart';
import '../../data/Datamodel/models/creator_profile.dart';
import 'base_firestore_service.dart';

class UserFirestoreService extends BaseFirestoreService<User> {
  UserFirestoreService({required super.firestore});

  @override
  CollectionReference<User> get collectionRef =>
      firestore.collection(FirestorePaths.users).withConverter<User>(
            fromFirestore: (snap, _) => User.fromJson({'id': snap.id, ...snap.data()!}),
            toFirestore: (user, _) => user.toJson()..remove('id'),
          );

  // ── Creator Profile ──

  CollectionReference<CreatorProfile> _creatorProfileRef(String userId) =>
      firestore
          .collection(FirestorePaths.creatorProfile(userId))
          .withConverter<CreatorProfile>(
            fromFirestore: (snap, _) =>
                CreatorProfile.fromJson({'id': snap.id, ...snap.data()!}),
            toFirestore: (profile, _) => profile.toJson()..remove('id'),
          );

  Future<CreatorProfile?> getCreatorProfile(String userId) async {
    final snapshot = await _creatorProfileRef(userId).limit(1).get();
    return snapshot.docs.isEmpty ? null : snapshot.docs.first.data();
  }

  Stream<CreatorProfile?> watchCreatorProfile(String userId) {
    return _creatorProfileRef(userId).limit(1).snapshots().map(
          (snap) => snap.docs.isEmpty ? null : snap.docs.first.data(),
        );
  }

  Future<void> createCreatorProfile(String userId, CreatorProfile profile) async {
    await _creatorProfileRef(userId).doc(profile.id).set(profile);
  }

  Future<void> updateCreatorProfile(
    String userId,
    String profileId,
    Map<String, dynamic> data,
  ) async {
    await firestore
        .collection(FirestorePaths.creatorProfile(userId))
        .doc(profileId)
        .update(data);
  }
}
