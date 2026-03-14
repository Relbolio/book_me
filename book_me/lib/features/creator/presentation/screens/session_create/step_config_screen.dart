import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Etape 4 — Configuration avancee
/// - Capacite par creneau (1-500, individuel/collectif)
/// - Type : presentiel / en ligne / hybride
/// - Lien visioconference (si en ligne/hybride)
/// - Politique d'annulation (24h, 48h, 72h, personnalise)
/// - Mode de confirmation : instantanee / validation manuelle
/// - Visibilite : publique / privee
/// - Resume complet de la session
/// - Bouton "Publier"
class StepConfigScreen extends ConsumerWidget {
  const StepConfigScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // TODO: Implementer
    return const SizedBox.shrink();
  }
}
