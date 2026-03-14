import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Etape 1 — Informations generales de la session
/// - Nom de la session (100 chars max, requis)
/// - Description detaillee (1000 chars max, requis)
/// - Image de couverture (JPG/PNG/WEBP, 5MB max)
/// - Categorie/secteur (pre-rempli depuis le profil, modifiable)
class StepInfoScreen extends ConsumerWidget {
  const StepInfoScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // TODO: Implementer
    return const SizedBox.shrink();
  }
}
