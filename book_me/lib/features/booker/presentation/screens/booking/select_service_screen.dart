import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Ecran #19 — Selection Service + Creneau
/// - Liste services avec checkboxes (multi-selection pour Beaute, single pour Medical/Conseil)
/// - Resume en direct : nombre services, duree totale, prix total
/// - Calendrier interactif (vue mois)
/// - Jours avec disponibilite mis en surbrillance
/// - Jours passes/indisponibles grise
/// - Clic date → creneaux horaires affiches
/// - Boutons creneaux : disponible, complet (grise), places restantes (collectif)
/// - Creneau selectionne en surbrillance
/// - Resume : services, date, heure, duree, prix final (TTC)
/// - Bouton "Continuer" vers formulaire
/// - Bouton "Modifier" pour revenir
class SelectServiceScreen extends ConsumerWidget {
  final String sessionId;

  const SelectServiceScreen({super.key, required this.sessionId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // TODO: Implementer
    return const Scaffold(
      body: Center(child: Text('Selection Service + Creneau')),
    );
  }
}
