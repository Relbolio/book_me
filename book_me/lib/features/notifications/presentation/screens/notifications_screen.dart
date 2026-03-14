import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Ecran — Notifications
/// - Liste chronologique des notifications
/// - Types : nouvelle reservation, confirmation, refus, rappel,
///   annulation, modification, invitation avis, statut payout
/// - Indicateur lu/non-lu
/// - Bouton "Tout marquer comme lu"
/// - Clic notification → navigation vers l'entite liee
class NotificationsScreen extends ConsumerWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // TODO: Implementer
    return const Scaffold(
      body: Center(child: Text('Notifications')),
    );
  }
}
