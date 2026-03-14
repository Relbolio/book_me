import 'package:freezed_annotation/freezed_annotation.dart';

part '../../../../Datamodel/models/reservation_service.freezed.dart';
part '../../../../Datamodel/models/reservation_service.g.dart';

@freezed
class ReservationService with _$ReservationService {
  const factory ReservationService({
    required String reservationId,
    required String serviceId,
  }) = _ReservationService;

  factory ReservationService.fromJson(Map<String, dynamic> json) =>
      _$ReservationServiceFromJson(json);
}
