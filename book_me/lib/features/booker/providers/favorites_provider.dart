import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/shared_providers.dart';
import '../../../data/Datamodel/models/favorite.dart';
import '../../auth/providers/auth_provider.dart';

/// Favoris du reservant courant
final bookerFavoritesProvider = StreamProvider<List<Favorite>>((ref) {
  final firebaseUser = ref.watch(currentFirebaseUserProvider);
  if (firebaseUser == null) return Stream.value([]);
  return ref.watch(favoriteFirestoreServiceProvider).watchByReservant(firebaseUser.uid);
});

/// Controller pour ajouter/supprimer un favori
class FavoriteController extends AsyncNotifier<void> {
  @override
  FutureOr<void> build() {}

  Future<void> toggle(String sessionId) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final userId = ref.read(currentFirebaseUserProvider)!.uid;
      await ref.read(favoriteFirestoreServiceProvider).toggle(userId, sessionId);
    });
  }
}

final favoriteControllerProvider = AsyncNotifierProvider<FavoriteController, void>(
  () => FavoriteController(),
);
