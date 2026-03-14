import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Ecran #1 — Splash Screen
/// Affiche le logo BookMe pendant 2-3 secondes puis redirige
/// vers onboarding (premier lancement) ou home (deja connecte)
class SplashScreen extends ConsumerWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // TODO: Implementer
    return const Scaffold(
      body: Center(child: Text('BookMe')),
    );
  }
}
