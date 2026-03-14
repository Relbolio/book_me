import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Ecran #3 — Connexion
/// - Email + mot de passe
/// - Telephone + OTP
/// - Google Sign-In
/// - Lien "Mot de passe oublie"
/// - Lien vers inscription
class LoginScreen extends ConsumerWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // TODO: Implementer
    return const Scaffold(
      body: Center(child: Text('Connexion')),
    );
  }
}
