import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../config/theme/app_colors.dart';
import '../../../config/theme/app_dimensions.dart';
import '../../../config/theme/app_text_styles.dart';

/// Calendrier mensuel — en-tête mois/année, grille 7 colonnes, états dis/av/sel.
/// Correspond à `.cal-grid` / `.calendar-grid` dans les wireframes.
/// Les noms de mois et jours sont localisés via le package intl.
class BmCalendar extends StatelessWidget {
  const BmCalendar({
    super.key,
    required this.focusedMonth,
    this.selectedDate,
    this.availableDates,
    this.onDateSelected,
    this.onMonthChanged,
  });

  final DateTime focusedMonth;
  final DateTime? selectedDate;
  /// Si null, tous les jours futurs sont considérés disponibles
  final Set<DateTime>? availableDates;
  final ValueChanged<DateTime>? onDateSelected;
  final ValueChanged<DateTime>? onMonthChanged;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final locale = Localizations.localeOf(context).toString();
    final firstDayOfMonth = DateTime(focusedMonth.year, focusedMonth.month, 1);
    final daysInMonth = DateTime(focusedMonth.year, focusedMonth.month + 1, 0).day;
    // Offset pour aligner le lundi = 0
    final startOffset = (firstDayOfMonth.weekday - 1) % 7;
    final today = DateTime.now();
    final dayLabels = _buildDayLabels(locale);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // En-tête mois
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            IconButton(
              icon: Icon(Icons.chevron_left, color: colors.textSecondary),
              onPressed: () => onMonthChanged?.call(
                DateTime(focusedMonth.year, focusedMonth.month - 1),
              ),
            ),
            Text(
              _monthLabel(focusedMonth, locale),
              style: AppTextStyles.bodySemibold(context),
            ),
            IconButton(
              icon: Icon(Icons.chevron_right, color: colors.textSecondary),
              onPressed: () => onMonthChanged?.call(
                DateTime(focusedMonth.year, focusedMonth.month + 1),
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        // Labels jours
        GridView.count(
          crossAxisCount: 7,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          children: dayLabels
              .map((d) => Center(
                    child: Text(d, style: AppTextStyles.label(context)),
                  ))
              .toList(),
        ),
        // Grille des jours
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 7,
            childAspectRatio: 1,
          ),
          itemCount: startOffset + daysInMonth,
          itemBuilder: (context, index) {
            if (index < startOffset) return const SizedBox.shrink();
            final day = index - startOffset + 1;
            final date = DateTime(focusedMonth.year, focusedMonth.month, day);
            final isSelected = selectedDate != null &&
                selectedDate!.year == date.year &&
                selectedDate!.month == date.month &&
                selectedDate!.day == date.day;
            final isPast = date.isBefore(DateTime(today.year, today.month, today.day));
            final isAvailable = availableDates == null
                ? !isPast
                : availableDates!.any((d) =>
                    d.year == date.year && d.month == date.month && d.day == date.day);

            return _DayCell(
              day: day,
              isSelected: isSelected,
              isAvailable: isAvailable,
              isDisabled: isPast || !isAvailable,
              onTap: (!isPast && isAvailable) ? () => onDateSelected?.call(date) : null,
            );
          },
        ),
      ],
    );
  }

  /// Génère le label "Mois Année" localisé (ex: "Mars 2026" ou "March 2026")
  String _monthLabel(DateTime date, String locale) {
    return DateFormat.yMMMM(locale).format(date);
  }

  /// Génère les initiales des jours de la semaine localisées (L, M, M... ou M, T, W...)
  List<String> _buildDayLabels(String locale) {
    final formatter = DateFormat.E(locale);
    // Lundi = 1 dans DateTime.weekday, on génère lundi→dimanche
    return List.generate(7, (i) {
      // 2024-01-01 est un lundi
      final day = DateTime(2024, 1, 1 + i);
      return formatter.format(day)[0].toUpperCase();
    });
  }
}

class _DayCell extends StatelessWidget {
  const _DayCell({
    required this.day,
    required this.isSelected,
    required this.isAvailable,
    required this.isDisabled,
    this.onTap,
  });

  final int day;
  final bool isSelected;
  final bool isAvailable;
  final bool isDisabled;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    Color textColor;
    Color bgColor;

    if (isSelected) {
      bgColor = AppColors.blue;
      textColor = Colors.white;
    } else if (isDisabled) {
      bgColor = Colors.transparent;
      textColor = colors.surfaceElevated;
    } else {
      bgColor = Colors.transparent;
      textColor = isAvailable ? colors.textPrimary : colors.textTertiary;
    }

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        margin: const EdgeInsets.all(2),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(AppDimensions.calDayRadius),
          boxShadow: isSelected
              ? [BoxShadow(color: AppColors.blue.withValues(alpha: 0.30), blurRadius: 10)]
              : null,
        ),
        child: Center(
          child: Text(
            '$day',
            style: AppTextStyles.bodySm(context).copyWith(
              color: textColor,
              fontWeight: isSelected || isAvailable ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
        ),
      ),
    );
  }
}
