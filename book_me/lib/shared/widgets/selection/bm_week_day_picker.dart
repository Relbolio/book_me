import 'package:flutter/material.dart';
import '../../../config/theme/app_colors.dart';
import '../../../config/theme/app_text_styles.dart';
import '../../../core/extensions/context_ext.dart';

/// Sélecteur de jours de la semaine — 7 cercles 34×34px.
/// Indices : 0 = Lundi … 6 = Dimanche. Tapping bascule la sélection.
class BmWeekDayPicker extends StatelessWidget {
  const BmWeekDayPicker({
    super.key,
    required this.selectedDays,
    required this.onChanged,
  });

  final Set<int> selectedDays;
  final ValueChanged<Set<int>> onChanged;

  @override
  Widget build(BuildContext context) {
    final labels = _dayLabels(context);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(7, (index) {
        final isSelected = selectedDays.contains(index);
        return _DayCircle(
          label: labels[index],
          isSelected: isSelected,
          onTap: () {
            final updated = Set<int>.from(selectedDays);
            if (isSelected) {
              updated.remove(index);
            } else {
              updated.add(index);
            }
            onChanged(updated);
          },
        );
      }),
    );
  }

  /// Labels localisés L M M J V S D depuis les clés ARB existantes.
  List<String> _dayLabels(BuildContext context) {
    final l = context.l10n;
    return [
      l.dayLundi,
      l.dayMardi,
      l.dayMercredi,
      l.dayJeudi,
      l.dayVendredi,
      l.daySamedi,
      l.dayDimanche,
    ];
  }
}

class _DayCircle extends StatelessWidget {
  const _DayCircle({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 34,
        height: 34,
        decoration: BoxDecoration(
          color: isSelected ? AppColors.blue : colors.surface,
          shape: BoxShape.circle,
          border: Border.all(
            color: isSelected ? AppColors.blue : colors.glassBorder,
          ),
        ),
        child: Center(
          child: Text(
            label,
            style: AppTextStyles.label(context).copyWith(
              color: isSelected ? Colors.white : colors.textSecondary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}
