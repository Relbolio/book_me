import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Ecran #23 — Mes Reservations (Reservant)
/// - Tabs : "A venir" / "Passees"
/// - Cartes reservation : nom service, createur, date, heure, statut
/// - Couleurs par statut
/// - Tri : a venir par date (plus proche en premier), passees par date (recente en premier)
/// - Scroll infini / pagination
/// - Clic → detail reservation :
///   * Service(s), createur, date, heure
///   * Localisation ou lien visio
///   * Prix et reference
///   * Contact createur
///   * Compte a rebours avant RDV (si a venir)
///   * Bouton "Annuler" (si dans le delai)
///   * Bouton "Re-reserver" (si terminee)
class MyReservationsScreen extends ConsumerWidget {
  const MyReservationsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // TODO: Implementer
    return const Scaffold(
      body: Center(child: Text('Mes Reservations')),
    );
  }
}
