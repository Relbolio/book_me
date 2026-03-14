import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Ecran #18 — Page Session (Reservant)
/// - Nom session + nom createur
/// - Image de couverture (grand format)
/// - Logo/photo du createur
/// - Descriptions business + session
/// - Note moyenne + nombre d'avis
/// - Localisation : adresse ou "En ligne"
/// - Liste services : nom, duree, prix (ou "Gratuit")
/// - Creneaux disponibles (prochains 5-6, badges)
/// - "Voir tous les creneaux" → calendrier complet
/// - Derniers avis (3 affiches) + "Voir tous les avis"
/// - Bouton "Reserver" (CTA principal)
/// - Bouton favori (coeur)
class SessionPageScreen extends ConsumerWidget {
  final String sessionId;

  const SessionPageScreen({super.key, required this.sessionId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // TODO: Implementer
    return const Scaffold(
      body: Center(child: Text('Page Session')),
    );
  }
}
