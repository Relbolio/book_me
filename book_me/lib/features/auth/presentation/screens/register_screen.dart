import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Ecran #3b — Inscription
/// - Prenom, Nom
/// - Email + mot de passe (8 chars, 1 majuscule, 1 chiffre)
/// - OU Telephone + OTP
/// - OU Google Sign-In
/// - Lien vers connexion
class RegisterScreen extends ConsumerWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // TODO: Implementer
    return const Scaffold(
      body: Center(child: Text('Inscription')),
    );
  }
}
