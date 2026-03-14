import 'package:cloud_firestore/cloud_firestore.dart';

import '../../config/constants/firestore_paths.dart';
import '../../data/Datamodel/models/app_notification.dart';
import 'base_firestore_service.dart';

class NotificationFirestoreService extends BaseFirestoreService<AppNotification> {
  NotificationFirestoreService({required super.firestore});

  @override
  CollectionReference<AppNotification> get collectionRef =>
      firestore
          .collection(FirestorePaths.notifications)
          .withConverter<AppNotification>(
            fromFirestore: (snap, _) =>
                AppNotification.fromJson({'id': snap.id, ...snap.data()!}),
            toFirestore: (notif, _) => notif.toJson()..remove('id'),
          );

  /// Notifications d'un utilisateur (triees par date)
  Stream<List<AppNotification>> watchByUser(String userId) => watchAll(
        queryBuilder: (q) => q
            .where('userId', isEqualTo: userId)
            .orderBy('sentAt', descending: true),
      );

  /// Notifications non lues d'un utilisateur
  Stream<List<AppNotification>> watchUnreadByUser(String userId) => watchAll(
        queryBuilder: (q) => q
            .where('userId', isEqualTo: userId)
            .where('isRead', isEqualTo: false)
            .orderBy('sentAt', descending: true),
      );

  /// Marquer une notification comme lue
  Future<void> markAsRead(String notificationId) async {
    await update(notificationId, {
      'isRead': true,
      'readAt': DateTime.now().toIso8601String(),
    });
  }

  /// Marquer toutes les notifications d'un user comme lues
  Future<void> markAllAsRead(String userId) async {
    final unread = await getAll(
      queryBuilder: (q) => q
          .where('userId', isEqualTo: userId)
          .where('isRead', isEqualTo: false),
    );

    final batch = firestore.batch();
    for (final notif in unread) {
      batch.update(
        firestore.collection(FirestorePaths.notifications).doc(notif.id),
        {'isRead': true, 'readAt': DateTime.now().toIso8601String()},
      );
    }
    await batch.commit();
  }
}
