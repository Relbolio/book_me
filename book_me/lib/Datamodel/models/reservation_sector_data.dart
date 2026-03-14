import 'package:freezed_annotation/freezed_annotation.dart';

part '../../../../Datamodel/models/reservation_sector_data.freezed.dart';
part '../../../../Datamodel/models/reservation_sector_data.g.dart';

@freezed
class ReservationSectorData with _$ReservationSectorData {
  const factory ReservationSectorData({
    required String reservationId,
    // Medical
    String? medicalNotes,
    // Conseil
    String? consultationSubject,
    // Services Domicile
    String? interventionAddress,
    String? needDescription,
    // Restauration
    int? numberOfGuests,
    // Tourisme
    int? numberOfParticipants,
    // Hotellerie
    DateTime? arrivalDate,
    DateTime? departureDate,
  }) = _ReservationSectorData;

  factory ReservationSectorData.fromJson(Map<String, dynamic> json) =>
      _$ReservationSectorDataFromJson(json);
}
