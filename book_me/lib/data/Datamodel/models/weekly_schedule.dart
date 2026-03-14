import 'package:freezed_annotation/freezed_annotation.dart';
import '../enums/enums.dart';

part 'weekly_schedule.freezed.dart';
part 'weekly_schedule.g.dart';

@freezed
abstract class WeeklySchedule with _$WeeklySchedule {
  const factory WeeklySchedule({
    required String id,
    required String sessionId,
    required DayOfWeek dayOfWeek,
    required String startTime, // "HH:mm"
    required String endTime, // "HH:mm"
    @Default(true) bool isOpen,
  }) = _WeeklySchedule;

  factory WeeklySchedule.fromJson(Map<String, dynamic> json) =>
      _$WeeklyScheduleFromJson(json);
}
