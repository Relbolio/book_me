import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Ecran #24 — Mes Favoris
/// - Liste des sessions favories
/// - Cartes session : image, nom, createur, note
/// - Etat vide si aucun favori
/// - Sessions inactives/supprimees marquees visuellement
/// - Bouton coeur pour retirer des favoris
/// - Clic carte → page session
class FavoritesScreen extends ConsumerWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // TODO: Implementer
    return const Scaffold(
      body: Center(child: Text('Mes Favoris')),
    );
  }
}
