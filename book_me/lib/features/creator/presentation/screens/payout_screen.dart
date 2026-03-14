import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Ecran #14 — Gestion des Fonds / Payout
/// - Solde disponible (FCFA)
/// - Montant en reservations en attente
/// - Historique des paiements recus : date, montant, service, reservant, commission
/// - Filtre par periode + total de la periode
/// - Bouton "Demander un retrait" → Modal payout :
///   - Montant (dans la limite du solde)
///   - Methode : Mobile Money (Orange, MTN, Wave) ou Compte bancaire
///   - Numero de telephone ou IBAN
///   - Commission payout (1-2%)
///   - Confirmation
/// - Historique des payouts : date, montant, methode, statut
class PayoutScreen extends ConsumerWidget {
  const PayoutScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // TODO: Implementer
    return const Scaffold(
      body: Center(child: Text('Payout')),
    );
  }
}
