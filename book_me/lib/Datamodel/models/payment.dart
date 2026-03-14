import 'package:freezed_annotation/freezed_annotation.dart';
import '../enums/enums.dart';

part '../../../../Datamodel/models/payment.freezed.dart';
part '../../../../Datamodel/models/payment.g.dart';

@freezed
class Payment with _$Payment {
  const factory Payment({
    required String id,
    required String reservationId,
    required String reservantId,
    required int amount, // FCFA
    required int commissionAmount, // FCFA
    required int creatorNetAmount, // FCFA
    @Default('FCFA') String currency,
    required PaymentMethod paymentMethod,
    MobileMoneyOperator? mobileMoneyOperator,
    required PaymentStatus status,
    String? pspReference,
    required DateTime createdAt,
    DateTime? completedAt,
    int? refundAmount,
    PaymentStatus? refundStatus,
    DateTime? refundedAt,
  }) = _Payment;

  factory Payment.fromJson(Map<String, dynamic> json) =>
      _$PaymentFromJson(json);
}
