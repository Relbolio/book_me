import '../../data/Datamodel/enums/payment_method.dart';
import '../../data/Datamodel/enums/mobile_money_operator.dart';

/// Service d'integration avec le PSP (prestataire de paiement)
///
/// TODO: Integrer le SDK du PSP choisi (ex: PayDunya, CinetPay, Flutterwave)
class PaymentGatewayService {
  /// Initie un paiement Mobile Money
  Future<PaymentResult> initiateMobileMoneyPayment({
    required int amountFCFA,
    required String phoneNumber,
    required MobileMoneyOperator operator_,
    required String reservationReference,
  }) async {
    // TODO: Appeler l'API du PSP
    throw UnimplementedError('Integration PSP Mobile Money a implementer');
  }

  /// Initie un paiement par carte bancaire
  Future<PaymentResult> initiateCardPayment({
    required int amountFCFA,
    required String reservationReference,
  }) async {
    // TODO: Appeler l'API du PSP
    throw UnimplementedError('Integration PSP Carte bancaire a implementer');
  }

  /// Verifie le statut d'un paiement
  Future<PaymentResult> checkPaymentStatus(String pspReference) async {
    // TODO: Appeler l'API du PSP
    throw UnimplementedError('Verification statut a implementer');
  }

  /// Initie un remboursement
  Future<PaymentResult> initiateRefund({
    required String pspReference,
    required int amountFCFA,
  }) async {
    // TODO: Appeler l'API du PSP
    throw UnimplementedError('Remboursement a implementer');
  }
}

/// Resultat d'une operation de paiement
class PaymentResult {
  final bool success;
  final String? pspReference;
  final String? errorMessage;

  const PaymentResult({
    required this.success,
    this.pspReference,
    this.errorMessage,
  });
}
