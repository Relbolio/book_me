import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Ecran #26 — Profil Reservant
/// - Nom complet
/// - Photo de profil (ou avatar par defaut avec initiales)
/// - Numero de telephone
/// - Liens rapides :
///   * Mes reservations
///   * Mes favoris
///   * Modifier le profil (nom, photo, telephone avec re-verification OTP)
///   * Deconnexion
class BookerProfileScreen extends ConsumerWidget {
  const BookerProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // TODO: Implementer
    return const Scaffold(
      body: Center(child: Text('Profil Reservant')),
    );
  }
}
