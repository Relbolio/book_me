// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'time_slot.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TimeSlotImpl _$$TimeSlotImplFromJson(Map<String, dynamic> json) =>
    _$TimeSlotImpl(
      id: json['id'] as String,
      sessionId: json['sessionId'] as String,
      serviceId: json['serviceId'] as String?,
      startDateTime: DateTime.parse(json['startDateTime'] as String),
      endDateTime: DateTime.parse(json['endDateTime'] as String),
      capacityTotal: (json['capacityTotal'] as num).toInt(),
      capacityBooked: (json['capacityBooked'] as num?)?.toInt() ?? 0,
      status: $enumDecode(_$SlotStatusEnumMap, json['status']),
    );

Map<String, dynamic> _$$TimeSlotImplToJson(_$TimeSlotImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'sessionId': instance.sessionId,
      'serviceId': instance.serviceId,
      'startDateTime': instance.startDateTime.toIso8601String(),
      'endDateTime': instance.endDateTime.toIso8601String(),
      'capacityTotal': instance.capacityTotal,
      'capacityBooked': instance.capacityBooked,
      'status': _$SlotStatusEnumMap[instance.status]!,
    };

const _$SlotStatusEnumMap = {
  SlotStatus.available: 'available',
  SlotStatus.full: 'full',
  SlotStatus.blocked: 'blocked',
  SlotStatus.passed: 'passed',
};
