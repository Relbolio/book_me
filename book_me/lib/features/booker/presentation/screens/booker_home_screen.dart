import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Ecran #16 — Accueil Reservant (Exploration)
/// - Barre de recherche (en haut, prominente)
/// - Grille des 9 categories (icone + nom)
/// - Section "A proximite" (sessions par distance GPS)
/// - Section "En vedette" (sessions populaires/recentes, 3-6 items)
/// - Cartes session : image, nom, createur, note, prix a partir de
class BookerHomeScreen extends ConsumerWidget {
  const BookerHomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // TODO: Implementer
    return const Scaffold(
      body: Center(child: Text('Accueil Reservant')),
    );
  }
}
