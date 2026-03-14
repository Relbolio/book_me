import 'package:freezed_annotation/freezed_annotation.dart';
import '../enums/enums.dart';

part '../../../../Datamodel/models/payout.freezed.dart';
part '../../../../Datamodel/models/payout.g.dart';

@freezed
class Payout with _$Payout {
  const factory Payout({
    required String id,
    required String creatorId,
    required int amount, // FCFA
    required int feeAmount, // FCFA
    required int netAmount, // FCFA
    required PayoutMethod method,
    required String destination, // telephone ou IBAN
    required PayoutStatus status,
    required DateTime requestedAt,
    DateTime? completedAt,
    String? failureReason,
  }) = _Payout;

  factory Payout.fromJson(Map<String, dynamic> json) => _$PayoutFromJson(json);
}
