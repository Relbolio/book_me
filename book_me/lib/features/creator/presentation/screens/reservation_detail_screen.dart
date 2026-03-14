import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Ecran #12 — Detail d'une Reservation (Createur)
/// - Nom et telephone du reservant
/// - Service(s), date, heure, statut
/// - Statut paiement (paye/en attente/rembourse)
/// - Notes du reservant
/// - Boutons d'action : Valider/Refuser, Modifier, Annuler (selon statut)
/// - Lien contact reservant (telephone)
/// - Historique des actions
class ReservationDetailScreen extends ConsumerWidget {
  final String reservationId;

  const ReservationDetailScreen({super.key, required this.reservationId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // TODO: Implementer
    return const Scaffold(
      body: Center(child: Text('Detail Reservation')),
    );
  }
}
