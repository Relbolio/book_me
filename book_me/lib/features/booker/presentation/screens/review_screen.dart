import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Ecran #25 — Laisser un Avis
/// - Selecteur etoiles (1-5, requis)
/// - Champ commentaire (optionnel, 500 chars max)
/// - Preview de l'avis avant soumission
/// - Bouton "Publier"
/// - Message de confirmation : "Merci pour votre avis !"
class ReviewScreen extends ConsumerWidget {
  final String reservationId;

  const ReviewScreen({super.key, required this.reservationId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // TODO: Implementer
    return const Scaffold(
      body: Center(child: Text('Laisser un avis')),
    );
  }
}
