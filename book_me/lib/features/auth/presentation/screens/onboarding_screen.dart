import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Ecran #2 — Onboarding (3-4 slides)
/// Slide 1: "Creez vos sessions"
/// Slide 2: "Partagez en un clic"
/// Slide 3: "Recevez des reservations"
/// Slide 4: "Soyez paye facilement"
/// Navigation: dots, boutons suivant/precedent, skip, bouton "Commencer"
class OnboardingScreen extends ConsumerWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // TODO: Implementer avec PageView
    return const Scaffold(
      body: Center(child: Text('Onboarding')),
    );
  }
}
