import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/shared_providers.dart';
import '../../../data/Datamodel/models/app_notification.dart';
import '../../auth/providers/auth_provider.dart';

/// Toutes les notifications de l'utilisateur courant
final userNotificationsProvider = StreamProvider<List<AppNotification>>((ref) {
  final firebaseUser = ref.watch(currentFirebaseUserProvider);
  if (firebaseUser == null) return Stream.value([]);
  return ref.watch(notificationFirestoreServiceProvider).watchByUser(firebaseUser.uid);
});

/// Notifications non lues (pour le badge)
final unreadNotificationsProvider = StreamProvider<List<AppNotification>>((ref) {
  final firebaseUser = ref.watch(currentFirebaseUserProvider);
  if (firebaseUser == null) return Stream.value([]);
  return ref.watch(notificationFirestoreServiceProvider).watchUnreadByUser(firebaseUser.uid);
});

/// Controller pour marquer les notifications comme lues
class NotificationController extends AsyncNotifier<void> {
  @override
  FutureOr<void> build() {}

  Future<void> markAsRead(String notificationId) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await ref.read(notificationFirestoreServiceProvider).markAsRead(notificationId);
    });
  }

  Future<void> markAllAsRead() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final userId = ref.read(currentFirebaseUserProvider)!.uid;
      await ref.read(notificationFirestoreServiceProvider).markAllAsRead(userId);
    });
  }
}

final notificationControllerProvider =
    AsyncNotifierProvider<NotificationController, void>(
  () => NotificationController(),
);
