import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Ecran #15 — Profil Createur (creation + edition)
/// - Nom du business (requis)
/// - Description (300 chars max, requis)
/// - Selecteur de secteur (9 options)
/// - Adresse physique (optionnel)
/// - Lien visioconference par defaut (optionnel)
/// - Upload logo/photo
/// - Note moyenne + nombre d'avis (lecture seule)
class CreatorProfileScreen extends ConsumerWidget {
  const CreatorProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // TODO: Implementer
    return const Scaffold(
      body: Center(child: Text('Profil Createur')),
    );
  }
}
