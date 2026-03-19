import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../config/theme/app_colors.dart';
import '../../../../../config/theme/app_dimensions.dart';
import '../../../../../config/theme/app_text_styles.dart';
import '../../../../../core/extensions/context_ext.dart';
import '../../../../../data/Datamodel/sector_config/sector_config.dart';
import '../../../providers/session_draft_provider.dart';
import 'widgets/continuous_schedule_form.dart';
import 'widgets/large_plages_form.dart';
import 'widgets/specific_dates_form.dart';
import 'widgets/weekly_schedule_form.dart';

/// Etape 3 — Créneaux & Horaires.
/// Délègue à un sous-formulaire selon SectorConfig.scheduleType.
/// Affiche optionnellement les options de récurrence et de pause entre RDV.
class StepScheduleScreen extends ConsumerWidget {
  const StepScheduleScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final draft = ref.watch(sessionDraftProvider);
    final sectorConfig = ref.watch(sectorConfigProvider);

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.screenPadding,
        vertical: AppDimensions.gap20,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Formulaire adapté au type de planning du secteur
          _scheduleForm(sectorConfig.scheduleType),

          // Section récurrence (optionnelle)
          if (sectorConfig.supportsRecurrence) ...[
            const SizedBox(height: AppDimensions.sectionMarginTop),
            _RecurrenceSection(
              isRecurrent: draft.isRecurrent,
              recurrenceWeeks: draft.recurrenceWeeks,
              controller: ref.read(sessionDraftProvider.notifier),
            ),
          ],

          // Section pause entre RDV (optionnelle)
          if (sectorConfig.supportsPauseBetween) ...[
            const SizedBox(height: AppDimensions.sectionMarginTop),
            _PauseBetweenSection(
              pauseMinutes: draft.pauseBetweenMinutes,
              controller: ref.read(sessionDraftProvider.notifier),
            ),
          ],

          const SizedBox(height: AppDimensions.gap24),
        ],
      ),
    );
  }

  Widget _scheduleForm(ScheduleType type) {
    return switch (type) {
      ScheduleType.weekly => const WeeklyScheduleForm(),
      ScheduleType.continuous => const ContinuousScheduleForm(),
      ScheduleType.largePlages => const LargePlagesForm(),
      ScheduleType.specificDates => const SpecificDatesForm(),
    };
  }
}

// ── Section récurrence ──────────────────────────────────────────────────────

class _RecurrenceSection extends StatelessWidget {
  const _RecurrenceSection({
    required this.isRecurrent,
    required this.recurrenceWeeks,
    required this.controller,
  });

  final bool isRecurrent;
  final int recurrenceWeeks;
  final SessionDraftController controller;

  static const _weekOptions = [4, 8, 12];

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _SectionToggleRow(
          title: context.l10n.scheduleRecurrence,
          value: isRecurrent,
          onChanged: (v) => controller.updateRecurrence(v),
        ),
        if (isRecurrent) ...[
          const SizedBox(height: AppDimensions.gap12),
          Text(
            context.l10n.scheduleRecurrenceWeeks,
            style: AppTextStyles.label(context),
          ),
          const SizedBox(height: AppDimensions.gap8),
          Row(
            children: _weekOptions.map((w) {
              final isActive = w == recurrenceWeeks;
              final label = switch (w) {
                4 => context.l10n.scheduleRecurrence4w,
                8 => context.l10n.scheduleRecurrence8w,
                _ => context.l10n.scheduleRecurrence12w,
              };
              return Expanded(
                child: GestureDetector(
                  onTap: () =>
                      controller.updateRecurrence(true, weeks: w),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    margin: EdgeInsets.only(
                      right: w != _weekOptions.last
                          ? AppDimensions.gap8
                          : 0,
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    decoration: BoxDecoration(
                      color: isActive ? colors.blueDim : colors.surface,
                      borderRadius:
                          BorderRadius.circular(AppDimensions.radiusSm),
                      border: Border.all(
                        color: isActive
                            ? AppColors.blue
                            : colors.glassBorder,
                      ),
                    ),
                    child: Text(
                      label,
                      textAlign: TextAlign.center,
                      style: AppTextStyles.label(context).copyWith(
                        color: isActive
                            ? AppColors.blue
                            : colors.textSecondary,
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ],
    );
  }
}

// ── Section pause entre RDV ─────────────────────────────────────────────────

class _PauseBetweenSection extends StatelessWidget {
  const _PauseBetweenSection({
    required this.pauseMinutes,
    required this.controller,
  });

  final int? pauseMinutes;
  final SessionDraftController controller;

  static const _options = [0, 5, 10, 15, 20, 30];

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.l10n.schedulePauseBetween,
          style: AppTextStyles.label(context),
        ),
        const SizedBox(height: AppDimensions.gap8),
        Wrap(
          spacing: AppDimensions.gap8,
          runSpacing: AppDimensions.gap8,
          children: _options.map((opt) {
            final isActive = (pauseMinutes ?? 0) == opt;
            return GestureDetector(
              onTap: () => controller.updatePauseBetween(opt == 0 ? null : opt),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(
                    horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  color: isActive ? colors.blueDim : colors.surface,
                  borderRadius:
                      BorderRadius.circular(AppDimensions.radiusFull),
                  border: Border.all(
                    color: isActive ? AppColors.blue : colors.glassBorder,
                  ),
                ),
                child: Text(
                  opt == 0 ? '—' : '${opt}min',
                  style: AppTextStyles.label(context).copyWith(
                    color: isActive ? AppColors.blue : colors.textSecondary,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}

// ── Utilitaire : ligne toggle ────────────────────────────────────────────────

class _SectionToggleRow extends StatelessWidget {
  const _SectionToggleRow({
    required this.title,
    required this.value,
    required this.onChanged,
  });

  final String title;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: AppTextStyles.bodySemibold(context)),
        Switch.adaptive(
          value: value,
          onChanged: onChanged,
          activeColor: AppColors.blue,
        ),
      ],
    );
  }
}
