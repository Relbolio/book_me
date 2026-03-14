import 'package:freezed_annotation/freezed_annotation.dart';
import '../enums/enums.dart';

part '../../../../Datamodel/models/reservation.freezed.dart';
part '../../../../Datamodel/models/reservation.g.dart';

@freezed
class Reservation with _$Reservation {
  const factory Reservation({
    required String id,
    required String reference, // "BM-YYYYMMDD-XXXXX"
    required String sessionId,
    required String reservantId,
    required String creatorId,
    required String slotId,
    required ReservationStatus status,
    required int totalAmount, // FCFA
    required int commissionAmount, // FCFA
    required int creatorNetAmount, // FCFA
    required ConfirmationMode confirmationMode,
    String? notes,
    DateTime? cancellationDeadline,
    CancelledBy? cancelledBy,
    String? cancellationReason,
    required DateTime createdAt,
    DateTime? confirmedAt,
    DateTime? cancelledAt,
    DateTime? completedAt,
  }) = _Reservation;

  factory Reservation.fromJson(Map<String, dynamic> json) =>
      _$ReservationFromJson(json);
}
