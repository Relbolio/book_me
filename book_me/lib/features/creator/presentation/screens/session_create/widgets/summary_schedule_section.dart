import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../../../config/theme/app_colors.dart';
import '../../../../../../config/theme/app_dimensions.dart';
import '../../../../../../config/theme/app_text_styles.dart';
import '../../../../../../core/extensions/context_ext.dart';
import '../../../../../../data/Datamodel/sector_config/sector_config.dart';
import '../../../../../../shared/widgets/buttons/bm_ghost_button.dart';
import '../../../../../../shared/widgets/cards/bm_card.dart';
import '../../../../../creator/providers/session_draft_provider.dart';

/// Section 3 du récapitulatif — Créneaux & Horaires
class SummaryScheduleSection extends StatelessWidget {
  const SummaryScheduleSection({
    super.key,
    required this.draft,
    required this.sectorConfig,
    required this.onEdit,
  });

  final SessionDraftState draft;
  final SectorConfig sectorConfig;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final dateFmt = DateFormat('dd/MM/yyyy', locale);

    final typeLabel = _resolveScheduleTypeLabel(context);
    final detail = _buildDetail(context, dateFmt);

    return BmCard(
      borderLeft: AppColors.blue,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(l.summaryScheduleSection, style: AppTextStyles.h3(context)),
              BmGhostButton(label: l.summaryModify, onPressed: onEdit, isSmall: true),
            ],
          ),
          const SizedBox(height: AppDimensions.gap12),
          _InfoRow(label: l.scheduleTitle, value: typeLabel),
          if (detail != null) ...[
            const SizedBox(height: AppDimensions.gap8),
            Text(detail, style: AppTextStyles.bodyMedium(context)),
          ],
          if (draft.isRecurrent) ...[
            const SizedBox(height: AppDimensions.gap8),
            Text(
              l.summaryRecurrenceInfo(draft.recurrenceWeeks.toString()),
              style: AppTextStyles.bodySm(context),
            ),
          ],
          if (draft.pauseBetweenMinutes != null) ...[
            const SizedBox(height: AppDimensions.gap8),
            Text(
              l.summaryPauseBetween(draft.pauseBetweenMinutes.toString()),
              style: AppTextStyles.bodySm(context),
            ),
          ],
        ],
      ),
    );
  }

  String _resolveScheduleTypeLabel(BuildContext context) {
    final l = context.l10n;
    switch (sectorConfig.scheduleType) {
      case ScheduleType.weekly: return l.summaryScheduleWeekly;
      case ScheduleType.continuous: return l.summaryScheduleContinuous;
      case ScheduleType.largePlages: return l.summaryScheduleLargePlages;
      case ScheduleType.specificDates: return l.summaryScheduleSpecificDates;
    }
  }

  String? _buildDetail(BuildContext context, DateFormat dateFmt) {
    final l = context.l10n;
    switch (sectorConfig.scheduleType) {
      case ScheduleType.weekly:
        final open = draft.weeklySchedules.where((s) => s.isOpen).length;
        return l.summaryOpenDays(open.toString());
      case ScheduleType.continuous:
        if (draft.dateRangeStart != null && draft.dateRangeEnd != null) {
          return l.summaryDateFrom(
            dateFmt.format(draft.dateRangeStart!),
            dateFmt.format(draft.dateRangeEnd!),
          );
        }
        return null;
      case ScheduleType.largePlages:
        if (draft.largePlageType != null) return draft.largePlageType;
        return null;
      case ScheduleType.specificDates:
        if (draft.specificDates.isNotEmpty) {
          return l.summarySpecificDatesCount(draft.specificDates.length.toString());
        }
        return null;
    }
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppTextStyles.bodySm(context)),
        const SizedBox(width: AppDimensions.gap8),
        Expanded(
          child: Text(
            value,
            style: AppTextStyles.bodyMedium(context),
            textAlign: TextAlign.end,
          ),
        ),
      ],
    );
  }
}
