import 'package:freezed_annotation/freezed_annotation.dart';
import '../enums/enums.dart';

part '../../../../Datamodel/models/time_slot.freezed.dart';
part '../../../../Datamodel/models/time_slot.g.dart';

@freezed
class TimeSlot with _$TimeSlot {
  const factory TimeSlot({
    required String id,
    required String sessionId,
    String? serviceId,
    required DateTime startDateTime,
    required DateTime endDateTime,
    required int capacityTotal,
    @Default(0) int capacityBooked,
    required SlotStatus status,
  }) = _TimeSlot;

  factory TimeSlot.fromJson(Map<String, dynamic> json) =>
      _$TimeSlotFromJson(json);
}
