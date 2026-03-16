import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../auth/providers/auth_controller.dart';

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
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Accueil Createur'),
            const SizedBox(height: 24),
            // Bouton provisoire de deconnexion
            ElevatedButton.icon(
              onPressed: () => ref.read(authControllerProvider.notifier).signOut(),
              icon: const Icon(Icons.logout),
              label: const Text('Se deconnecter'),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            ),
          ],
        ),
      ),
    );
  }
}
