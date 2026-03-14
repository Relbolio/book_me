import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Ecran #22 — Confirmation de Reservation
/// - Message de succes : "Reservation confirmee !"
/// - Icone checkmark vert
/// - Recap complet : service(s), date, heure, duree, prix, nom createur
/// - Reference unique : BM-YYYYMMDD-XXXXX
/// - Statut (confirmee ou en attente de validation)
/// - Bouton "Voir mes reservations"
/// - Bouton "Retour a l'accueil"
/// - Pour en ligne/teleconsultation : lien visio affiche
class ConfirmationScreen extends ConsumerWidget {
  final String reservationId;

  const ConfirmationScreen({super.key, required this.reservationId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // TODO: Implementer
    return const Scaffold(
      body: Center(child: Text('Confirmation')),
    );
  }
}
