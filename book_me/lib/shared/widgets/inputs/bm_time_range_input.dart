import 'package:flutter/material.dart';
import '../../../config/theme/app_colors.dart';
import '../../../config/theme/app_dimensions.dart';
import '../../../config/theme/app_text_styles.dart';
import '../../../core/extensions/context_ext.dart';
import '../feedback/bm_badge.dart';

/// Saisie d'une plage horaire — heure de début → heure de fin.
/// Tapping chaque zone ouvre le time-picker natif.
/// Affiche en option un BmBadge indiquant le nombre de créneaux générés.
class BmTimeRangeInput extends StatelessWidget {
  const BmTimeRangeInput({
    super.key,
    this.startTime,
    this.endTime,
    required this.onStartChanged,
    required this.onEndChanged,
    this.slotCount,
  });

  final TimeOfDay? startTime;
  final TimeOfDay? endTime;
  final ValueChanged<TimeOfDay> onStartChanged;
  final ValueChanged<TimeOfDay> onEndChanged;
  /// Nombre de créneaux générés à afficher dans un badge (optionnel)
  final int? slotCount;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Row(
      children: [
        Expanded(
          child: _TimeTile(
            time: startTime,
            placeholder: context.l10n.scheduleStartTime,
            onTap: () => _pickTime(context, startTime, onStartChanged),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppDimensions.gap8),
          child: Icon(
            Icons.arrow_forward,
            size: AppDimensions.iconSm,
            color: colors.textTertiary,
          ),
        ),
        Expanded(
          child: _TimeTile(
            time: endTime,
            placeholder: context.l10n.scheduleEndTime,
            onTap: () => _pickTime(context, endTime, onEndChanged),
          ),
        ),
        if (slotCount != null) ...[
          const SizedBox(width: AppDimensions.gap8),
          BmBadge(
            label: context.l10n.scheduleSlotsCount(slotCount.toString()),
            variant: BmBadgeVariant.blue,
          ),
        ],
      ],
    );
  }

  Future<void> _pickTime(
    BuildContext context,
    TimeOfDay? initial,
    ValueChanged<TimeOfDay> onChanged,
  ) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: initial ?? TimeOfDay.now(),
    );
    if (picked != null) onChanged(picked);
  }
}

class _TimeTile extends StatelessWidget {
  const _TimeTile({
    required this.time,
    required this.placeholder,
    required this.onTap,
  });

  final TimeOfDay? time;
  final String placeholder;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final hasValue = time != null;
    final label = hasValue ? time!.format(context) : placeholder;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppDimensions.gap12,
          vertical: AppDimensions.gap10,
        ),
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(AppDimensions.radiusXs),
          border: Border.all(
            color: hasValue ? AppColors.blue.withValues(alpha: 0.40) : colors.glassBorder,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.access_time_outlined,
              size: AppDimensions.iconSm,
              color: hasValue ? AppColors.blue : colors.textTertiary,
            ),
            const SizedBox(width: AppDimensions.gap6),
            Flexible(
              child: Text(
                label,
                style: AppTextStyles.bodyMedium(context).copyWith(
                  color: hasValue ? colors.textPrimary : colors.textTertiary,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
