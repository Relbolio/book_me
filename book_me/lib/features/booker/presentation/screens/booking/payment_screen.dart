import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Ecran #21 — Paiement
/// - Montant total a payer (affiche clairement)
/// - Choix methode de paiement :
///   * Mobile Money : Orange Money, MTN MoMo, Wave (logos)
///   * Carte bancaire : Visa, Mastercard (logos)
/// - Selection radio/cards
///
/// Sous-ecran Mobile Money :
/// - Champ numero de telephone
/// - Bouton "Payer maintenant"
/// - Ecran d'attente : "Validation en cours..." + spinner
/// - Timeout 5 minutes
/// - Messages succes/erreur + retry
///
/// Sous-ecran Carte bancaire :
/// - Formulaire securise (iframe PSP) : numero, expiration, CVV
/// - 3D Secure si requis
/// - Spinner de traitement
/// - Messages succes/erreur + retry
class PaymentScreen extends ConsumerWidget {
  const PaymentScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // TODO: Implementer
    return const Scaffold(
      body: Center(child: Text('Paiement')),
    );
  }
}
