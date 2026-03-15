import 'package:flutter/material.dart';
import '../../../config/theme/app_colors.dart';
import '../../../config/theme/app_dimensions.dart';
import '../../../config/theme/app_text_styles.dart';

/// Chip sélectionnable pour les créneaux horaires — pill glass → bleu quand sélectionné.
/// Correspond à `.slot-chip` dans les wireframes.
class BmSlotChip extends StatelessWidget {
  const BmSlotChip({
    super.key,
    required this.label,
    required this.isSelected,
    required this.onTap,
    this.isDisabled = false,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  final bool isDisabled;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return GestureDetector(
      onTap: isDisabled ? null : onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? colors.blueDim : colors.surface,
          borderRadius: BorderRadius.circular(AppDimensions.radiusFull),
          border: Border.all(
            color: isSelected ? AppColors.blue : colors.glassBorder,
          ),
        ),
        child: Text(
          label,
          style: AppTextStyles.label(context).copyWith(
            color: isDisabled
                ? colors.textTertiary
                : isSelected
                    ? AppColors.blue
                    : colors.textSecondary,
          ),
        ),
      ),
    );
  }
}
