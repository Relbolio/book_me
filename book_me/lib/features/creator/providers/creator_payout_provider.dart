import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/shared_providers.dart';
import '../../../data/Datamodel/models/payout.dart';
import '../../auth/providers/auth_provider.dart';

/// Historique des payouts du createur
final creatorPayoutsProvider = StreamProvider<List<Payout>>((ref) {
  final firebaseUser = ref.watch(currentFirebaseUserProvider);
  if (firebaseUser == null) return Stream.value([]);
  return ref.watch(paymentFirestoreServiceProvider).watchPayoutsByCreator(firebaseUser.uid);
});

/// Controller pour demander un payout
class PayoutController extends AsyncNotifier<void> {
  @override
  FutureOr<void> build() {}

  Future<void> requestPayout(Payout payout) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await ref.read(paymentFirestoreServiceProvider).createPayout(payout);
    });
  }
}

final payoutControllerProvider = AsyncNotifierProvider<PayoutController, void>(
  () => PayoutController(),
);
