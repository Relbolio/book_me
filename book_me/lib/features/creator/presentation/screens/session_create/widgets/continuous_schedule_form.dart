import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../../config/theme/app_colors.dart';
import '../../../../../../config/theme/app_dimensions.dart';
import '../../../../../../config/theme/app_text_styles.dart';
import '../../../../../../core/extensions/context_ext.dart';
import '../../../../../../shared/widgets/calendar/bm_date_range_picker.dart';
import '../../../../../../shared/widgets/layout/bm_section_header.dart';
import '../../../../providers/session_draft_provider.dart';

/// Formulaire calendrier continu — sélection d'une plage de dates (arrivée/départ).
/// Utilisé pour ScheduleType.continuous (Hôtellerie).
class ContinuousScheduleForm extends ConsumerWidget {
  const ContinuousScheduleForm({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final draft = ref.watch(sessionDraftProvider);
    final controller = ref.read(sessionDraftProvider.notifier);
    final hasRange =
        draft.dateRangeStart != null && draft.dateRangeEnd != null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        BmSectionHeader(title: context.l10n.scheduleDateRange),
        BmDateRangePicker(
          startDate: draft.dateRangeStart,
          endDate: draft.dateRangeEnd,
          onRangeChanged: (start, end) =>
              controller.updateDateRange(start, end),
        ),
        if (hasRange) ...[
          const SizedBox(height: AppDimensions.gap12),
          _NightsBadge(
            start: draft.dateRangeStart!,
            end: draft.dateRangeEnd!,
          ),
        ],
      ],
    );
  }
}

/// Badge indiquant le nombre de nuitées dans la plage sélectionnée.
class _NightsBadge extends StatelessWidget {
  const _NightsBadge({required this.start, required this.end});

  final DateTime start;
  final DateTime end;

  @override
  Widget build(BuildContext context) {
    final nights = end.difference(start).inDays;
    final colors = AppColors.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.gap12,
        vertical: AppDimensions.gap6,
      ),
      decoration: BoxDecoration(
        color: colors.blueDim,
        borderRadius: BorderRadius.circular(AppDimensions.radiusFull),
        border: Border.all(color: AppColors.blue.withValues(alpha: 0.40)),
      ),
      child: Text(
        context.l10n.scheduleContinuousNights(nights.toString()),
        style: AppTextStyles.label(context)
            .copyWith(color: AppColors.blue),
      ),
    );
  }
}
