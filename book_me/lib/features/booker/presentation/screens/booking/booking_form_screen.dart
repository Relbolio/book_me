import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Ecran #20 — Formulaire de Reservation
/// - Nom complet (requis)
/// - Telephone avec indicatif pays (requis)
/// - Notes/commentaires (optionnel)
/// - Champs specifiques par secteur :
///   * Medical : notes medicales (confidentiel)
///   * Conseil : objet de la consultation (requis)
///   * Services Domicile : adresse d'intervention (requis) + description besoin (requis)
///   * Restauration : nombre de couverts
///   * Tourisme : nombre de participants
/// - Pre-rempli si connecte
/// - Resume recapitulatif avant paiement
/// - Bouton "Confirmer & Payer" (ou "Confirmer" si gratuit)
/// - Bouton "Modifier"
class BookingFormScreen extends ConsumerWidget {
  const BookingFormScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // TODO: Implementer
    return const Scaffold(
      body: Center(child: Text('Formulaire de reservation')),
    );
  }
}
