// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'unavailability_period.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UnavailabilityPeriod _$UnavailabilityPeriodFromJson(
  Map<String, dynamic> json,
) => _UnavailabilityPeriod(
  id: json['id'] as String,
  sessionId: json['sessionId'] as String,
  startDate: DateTime.parse(json['startDate'] as String),
  endDate: DateTime.parse(json['endDate'] as String),
  reason: json['reason'] as String?,
);

Map<String, dynamic> _$UnavailabilityPeriodToJson(
  _UnavailabilityPeriod instance,
) => <String, dynamic>{
  'id': instance.id,
  'sessionId': instance.sessionId,
  'startDate': instance.startDate.toIso8601String(),
  'endDate': instance.endDate.toIso8601String(),
  'reason': instance.reason,
};
