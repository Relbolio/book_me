import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Ecran — Selection du role
/// - "Je suis un createur" (icone + description)
/// - "Je cherche un service" (icone + description)
/// Redirige vers l'espace correspondant
class RoleSelectionScreen extends ConsumerWidget {
  const RoleSelectionScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // TODO: Implementer
    return const Scaffold(
      body: Center(child: Text('Selection du role')),
    );
  }
}
