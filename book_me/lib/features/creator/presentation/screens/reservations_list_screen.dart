import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Ecran #11 — Liste des Reservations (Createur)
/// - Vue liste avec : nom reservant, service, date, heure, statut
/// - Filtres par statut (tabs : en attente, confirmee, refusee, annulee, terminee)
/// - Indicateurs couleur par statut
/// - Tri par date (plus recente en premier)
/// - Pull-to-refresh + scroll infini
/// - Toggle vue calendrier
class ReservationsListScreen extends ConsumerWidget {
  const ReservationsListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // TODO: Implementer
    return const Scaffold(
      body: Center(child: Text('Reservations')),
    );
  }
}
