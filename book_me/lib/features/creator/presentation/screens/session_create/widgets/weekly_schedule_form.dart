import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../../config/theme/app_colors.dart';
import '../../../../../../config/theme/app_dimensions.dart';
import '../../../../../../config/theme/app_text_styles.dart';
import '../../../../../../core/extensions/context_ext.dart';
import '../../../../../../data/Datamodel/enums/enums.dart';
import '../../../../../../shared/widgets/layout/bm_section_header.dart';
import '../../../../../../shared/widgets/selection/bm_week_day_picker.dart';
import '../../../../../../shared/widgets/inputs/bm_time_range_input.dart';
import '../../../../providers/session_draft_provider.dart';

/// Formulaire planning hebdomadaire — sélection des jours actifs + plages horaires.
/// Utilisé pour ScheduleType.weekly (Médical, Beauté, Sport, Conseil, Formation, Restauration).
class WeeklyScheduleForm extends ConsumerStatefulWidget {
  const WeeklyScheduleForm({super.key});

  @override
  ConsumerState<WeeklyScheduleForm> createState() => _WeeklyScheduleFormState();
}

class _WeeklyScheduleFormState extends ConsumerState<WeeklyScheduleForm> {
  // Mapping indice 0-6 → DayOfWeek (Lundi=0 … Dimanche=6)
  static const _days = DayOfWeek.values; // lundi…dimanche

  /// Durée par défaut d'un créneau en minutes
  int _slotMinutes = 30;

  @override
  Widget build(BuildContext context) {
    final draft = ref.watch(sessionDraftProvider);
    final controller = ref.read(sessionDraftProvider.notifier);
    // Construire Set<int> à partir de weeklySchedules isOpen
    final activeDays = <int>{};
    for (int i = 0; i < _days.length; i++) {
      final match = draft.weeklySchedules
          .where((s) => s.dayOfWeek == _days[i])
          .firstOrNull;
      if (match != null && match.isOpen) activeDays.add(i);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        BmSectionHeader(title: context.l10n.scheduleDays),
        BmWeekDayPicker(
          selectedDays: activeDays,
          onChanged: (updated) => _onDaysChanged(controller, draft, updated),
        ),
        if (activeDays.isNotEmpty) ...[
          const SizedBox(height: AppDimensions.gap20),
          BmSectionHeader(title: context.l10n.scheduleSlotDuration),
          _SlotDurationSelector(
            value: _slotMinutes,
            onChanged: (v) => setState(() => _slotMinutes = v),
          ),
          const SizedBox(height: AppDimensions.gap20),
          BmSectionHeader(title: context.l10n.schedulePreview),
          ...(activeDays.toList()..sort()).map((i) {
            final schedule = draft.weeklySchedules
                .where((s) => s.dayOfWeek == _days[i])
                .firstOrNull;
            final start = _toTimeOfDay(schedule?.startTime ?? '09:00');
            final end = _toTimeOfDay(schedule?.endTime ?? '17:00');
            final slotCount = _computeSlotCount(start, end, _slotMinutes);

            return _DayTimeRow(
              label: _dayLabel(context, i),
              startTime: start,
              endTime: end,
              slotCount: slotCount,
              onStartChanged: (t) =>
                  _updateTime(controller, draft, i, start: t),
              onEndChanged: (t) =>
                  _updateTime(controller, draft, i, end: t),
            );
          }),
        ] else ...[
          const SizedBox(height: AppDimensions.gap16),
          Center(
            child: Text(
              context.l10n.scheduleNoDaysSelected,
              style: AppTextStyles.bodySm(context),
            ),
          ),
        ],
      ],
    );
  }

  void _onDaysChanged(
    SessionDraftController controller,
    SessionDraftState draft,
    Set<int> updated,
  ) {
    final schedules = <DraftWeeklySchedule>[];
    for (int i = 0; i < _days.length; i++) {
      if (updated.contains(i)) {
        final existing = draft.weeklySchedules
            .where((s) => s.dayOfWeek == _days[i])
            .firstOrNull;
        schedules.add(DraftWeeklySchedule(
          dayOfWeek: _days[i],
          startTime: existing?.startTime ?? '09:00',
          endTime: existing?.endTime ?? '17:00',
          isOpen: true,
        ));
      }
    }
    controller.updateWeeklySchedules(schedules);
  }

  void _updateTime(
    SessionDraftController controller,
    SessionDraftState draft,
    int dayIndex, {
    TimeOfDay? start,
    TimeOfDay? end,
  }) {
    final schedules = draft.weeklySchedules.map((s) {
      if (s.dayOfWeek == _days[dayIndex]) {
        return DraftWeeklySchedule(
          dayOfWeek: s.dayOfWeek,
          startTime: start != null ? _fromTimeOfDay(start) : s.startTime,
          endTime: end != null ? _fromTimeOfDay(end) : s.endTime,
          isOpen: s.isOpen,
        );
      }
      return s;
    }).toList();
    controller.updateWeeklySchedules(schedules);
  }

  TimeOfDay _toTimeOfDay(String hhmm) {
    final parts = hhmm.split(':');
    return TimeOfDay(hour: int.parse(parts[0]), minute: int.parse(parts[1]));
  }

  String _fromTimeOfDay(TimeOfDay t) =>
      '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}';

  int _computeSlotCount(TimeOfDay start, TimeOfDay end, int slotMin) {
    final startM = start.hour * 60 + start.minute;
    final endM = end.hour * 60 + end.minute;
    if (endM <= startM || slotMin <= 0) return 0;
    return (endM - startM) ~/ slotMin;
  }

  String _dayLabel(BuildContext context, int index) {
    final l = context.l10n;
    return [
      l.dayLundiFull,
      l.dayMardiFull,
      l.dayMercrediFull,
      l.dayJeudiFull,
      l.dayVendrediFull,
      l.daySamediFull,
      l.dayDimancheFull,
    ][index];
  }
}

// ── Sous-composants ──────────────────────────────────────────────────────────

class _DayTimeRow extends StatelessWidget {
  const _DayTimeRow({
    required this.label,
    required this.startTime,
    required this.endTime,
    required this.slotCount,
    required this.onStartChanged,
    required this.onEndChanged,
  });

  final String label;
  final TimeOfDay startTime;
  final TimeOfDay endTime;
  final int slotCount;
  final ValueChanged<TimeOfDay> onStartChanged;
  final ValueChanged<TimeOfDay> onEndChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppDimensions.gap12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: AppTextStyles.label(context)),
          const SizedBox(height: AppDimensions.gap6),
          BmTimeRangeInput(
            startTime: startTime,
            endTime: endTime,
            onStartChanged: onStartChanged,
            onEndChanged: onEndChanged,
            slotCount: slotCount > 0 ? slotCount : null,
          ),
        ],
      ),
    );
  }
}

class _SlotDurationSelector extends StatelessWidget {
  const _SlotDurationSelector({required this.value, required this.onChanged});

  final int value;
  final ValueChanged<int> onChanged;

  static const _options = [15, 20, 30, 45, 60, 90];

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Wrap(
      spacing: AppDimensions.gap8,
      runSpacing: AppDimensions.gap8,
      children: _options.map((opt) {
        final isActive = opt == value;
        return GestureDetector(
          onTap: () => onChanged(opt),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: isActive ? colors.blueDim : colors.surface,
              borderRadius: BorderRadius.circular(AppDimensions.radiusFull),
              border: Border.all(
                color: isActive ? AppColors.blue : colors.glassBorder,
              ),
            ),
            child: Text(
              '${opt}min',
              style: AppTextStyles.label(context).copyWith(
                color: isActive ? AppColors.blue : colors.textSecondary,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
