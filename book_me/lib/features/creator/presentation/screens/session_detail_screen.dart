import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Ecran #10 — Detail Session + Partage
/// - Nom, description, image de couverture
/// - Liste des services
/// - Disponibilites/creneaux
/// - Bouton "Copier le lien" (avec toast)
/// - Bouton "Partager via WhatsApp"
/// - Bouton "Partager via SMS"
/// - QR code (telechargeable PNG)
/// - Lien unique affiche (bookme.app/s/{id})
class SessionDetailScreen extends ConsumerWidget {
  final String sessionId;

  const SessionDetailScreen({super.key, required this.sessionId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // TODO: Implementer
    return const Scaffold(
      body: Center(child: Text('Detail Session')),
    );
  }
}
