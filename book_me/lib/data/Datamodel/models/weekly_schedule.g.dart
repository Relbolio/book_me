// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'weekly_schedule.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WeeklySchedule _$WeeklyScheduleFromJson(Map<String, dynamic> json) =>
    _WeeklySchedule(
      id: json['id'] as String,
      sessionId: json['sessionId'] as String,
      dayOfWeek: $enumDecode(_$DayOfWeekEnumMap, json['dayOfWeek']),
      startTime: json['startTime'] as String,
      endTime: json['endTime'] as String,
      isOpen: json['isOpen'] as bool? ?? true,
    );

Map<String, dynamic> _$WeeklyScheduleToJson(_WeeklySchedule instance) =>
    <String, dynamic>{
      'id': instance.id,
      'sessionId': instance.sessionId,
      'dayOfWeek': _$DayOfWeekEnumMap[instance.dayOfWeek]!,
      'startTime': instance.startTime,
      'endTime': instance.endTime,
      'isOpen': instance.isOpen,
    };

const _$DayOfWeekEnumMap = {
  DayOfWeek.lundi: 'lundi',
  DayOfWeek.mardi: 'mardi',
  DayOfWeek.mercredi: 'mercredi',
  DayOfWeek.jeudi: 'jeudi',
  DayOfWeek.vendredi: 'vendredi',
  DayOfWeek.samedi: 'samedi',
  DayOfWeek.dimanche: 'dimanche',
};
