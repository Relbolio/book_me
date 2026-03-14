import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Ecran #4 — Mot de passe oublie
/// - Saisie email ou telephone
/// - Envoi lien de reinitialisation (email) ou code OTP (SMS)
/// - Formulaire nouveau mot de passe
class ForgotPasswordScreen extends ConsumerWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // TODO: Implementer
    return const Scaffold(
      body: Center(child: Text('Mot de passe oublie')),
    );
  }
}
