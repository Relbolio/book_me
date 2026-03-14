import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Ecran #5 — Accueil Createur
/// - Liste de mes sessions (grille ou liste)
/// - Bouton "Creer une session" (CTA principal)
/// - Apercu des reservations du jour
/// - Stats rapides : reservations a venir, solde total
class CreatorHomeScreen extends ConsumerWidget {
  const CreatorHomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // TODO: Implementer
    return const Scaffold(
      body: Center(child: Text('Accueil Createur')),
    );
  }
}
