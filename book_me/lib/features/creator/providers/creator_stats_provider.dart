import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/shared_providers.dart';
import '../../../data/Datamodel/models/payment.dart';
import '../../auth/providers/auth_provider.dart';

/// Paiements recus par le createur (pour calcul stats et revenus)
final creatorPaymentsProvider = StreamProvider<List<Payment>>((ref) {
  final firebaseUser = ref.watch(currentFirebaseUserProvider);
  if (firebaseUser == null) return Stream.value([]);
  return ref.watch(paymentFirestoreServiceProvider).watchPaymentsByCreator(firebaseUser.uid);
});

// TODO: Ajouter des providers derives pour :
// - Revenus par jour/semaine/mois
// - Taux de remplissage
// - Reservations par service
// - Tendances temporelles
