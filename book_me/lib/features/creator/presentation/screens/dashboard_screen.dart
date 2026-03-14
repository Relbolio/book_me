import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Ecran #13 — Dashboard Statistiques (Createur)
/// - Taux de remplissage : jauge en pourcentage
/// - Revenus : montant total (FCFA) apres commissions
/// - Filtre par periode : jour/semaine/mois (tabs)
/// - Graphique d'evolution des revenus (courbe)
/// - Reservations par service : graphique camembert/barres
/// - Pourcentage par service
class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // TODO: Implementer
    return const Scaffold(
      body: Center(child: Text('Dashboard')),
    );
  }
}
