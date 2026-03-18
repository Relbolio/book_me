import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../config/theme/app_colors.dart';
import '../../../config/theme/app_dimensions.dart';
import '../../../config/theme/app_text_styles.dart';
import '../../../core/extensions/context_ext.dart';

/// Sélecteur de plage de dates inline — deux zones date reliées par une flèche.
/// Tapping chaque zone ouvre le date-picker natif.
/// La zone centrale affiche une teinte blueDim entre les deux dates sélectionnées.
class BmDateRangePicker extends StatelessWidget {
  const BmDateRangePicker({
    super.key,
    this.startDate,
    this.endDate,
    required this.onRangeChanged,
  });

  final DateTime? startDate;
  final DateTime? endDate;
  final void Function(DateTime?, DateTime?) onRangeChanged;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final locale = Localizations.localeOf(context).toString();
    final fmt = DateFormat.MMMd(locale);

    final startLabel = startDate != null
        ? fmt.format(startDate!)
        : context.l10n.scheduleDateRangeStart;
    final endLabel = endDate != null
        ? fmt.format(endDate!)
        : context.l10n.scheduleDateRangeEnd;

    final hasRange = startDate != null && endDate != null;

    return Container(
      decoration: BoxDecoration(
        color: hasRange ? colors.blueDim : colors.surface,
        borderRadius: BorderRadius.circular(AppDimensions.radiusSm),
        border: Border.all(
          color: hasRange ? AppColors.blue.withValues(alpha: 0.40) : colors.glassBorder,
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: _DateTile(
              label: startLabel,
              icon: Icons.calendar_today_outlined,
              isPlaceholder: startDate == null,
              isFirst: true,
              onTap: () => _pickStart(context),
            ),
          ),
          Icon(
            Icons.arrow_forward,
            size: AppDimensions.iconSm,
            color: colors.textTertiary,
          ),
          Expanded(
            child: _DateTile(
              label: endLabel,
              icon: Icons.event_outlined,
              isPlaceholder: endDate == null,
              isFirst: false,
              onTap: () => _pickEnd(context),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _pickStart(BuildContext context) async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: startDate ?? now,
      firstDate: now,
      lastDate: DateTime(now.year + 5),
    );
    if (picked != null) {
      // Si la date de fin est antérieure à la nouvelle date de début, on la réinitialise
      final newEnd = (endDate != null && endDate!.isBefore(picked)) ? null : endDate;
      onRangeChanged(picked, newEnd);
    }
  }

  Future<void> _pickEnd(BuildContext context) async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: endDate ?? startDate ?? now,
      firstDate: startDate ?? now,
      lastDate: DateTime(now.year + 5),
    );
    if (picked != null) {
      onRangeChanged(startDate, picked);
    }
  }
}

class _DateTile extends StatelessWidget {
  const _DateTile({
    required this.label,
    required this.icon,
    required this.isPlaceholder,
    required this.isFirst,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool isPlaceholder;
  final bool isFirst;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.only(
          left: isFirst ? AppDimensions.gap12 : AppDimensions.gap8,
          right: isFirst ? AppDimensions.gap8 : AppDimensions.gap12,
          top: AppDimensions.gap10,
          bottom: AppDimensions.gap10,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: AppDimensions.iconSm,
              color: isPlaceholder ? colors.textTertiary : AppColors.blue,
            ),
            const SizedBox(width: AppDimensions.gap6),
            Flexible(
              child: Text(
                label,
                style: AppTextStyles.bodySm(context).copyWith(
                  color: isPlaceholder ? colors.textTertiary : colors.textPrimary,
                  fontWeight: isPlaceholder ? FontWeight.w400 : FontWeight.w500,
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
