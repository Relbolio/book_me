import 'package:flutter/material.dart';
import '../../../config/theme/app_colors.dart';
import '../../../config/theme/app_dimensions.dart';
import '../../../config/theme/app_text_styles.dart';

/// Item avec case à cocher — fond blue-dim + bordure bleue quand coché.
/// Correspond à `.chk-item` / `.checkbox-item` dans les wireframes.
class BmCheckboxItem extends StatelessWidget {
  const BmCheckboxItem({
    super.key,
    required this.title,
    this.subtitle,
    this.price,
    required this.isChecked,
    required this.onTap,
  });

  final String title;
  final String? subtitle;
  final String? price;
  final bool isChecked;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(14),
        margin: const EdgeInsets.only(bottom: AppDimensions.itemGap),
        decoration: BoxDecoration(
          color: isChecked ? colors.blueDim : colors.surface,
          borderRadius: BorderRadius.circular(AppDimensions.radiusSm),
          border: Border.all(
            color: isChecked ? AppColors.blue : colors.glassBorder,
          ),
        ),
        child: Row(
          children: [
            // Checkbox
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                color: isChecked ? AppColors.blue : Colors.transparent,
                borderRadius: BorderRadius.circular(6),
                border: Border.all(
                  color: isChecked ? AppColors.blue : colors.textTertiary,
                  width: 2,
                ),
              ),
              child: isChecked
                  ? const Icon(Icons.check, color: Colors.white, size: 14)
                  : null,
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(title, style: AppTextStyles.bodySemibold(context)),
                  if (subtitle != null) ...[
                    const SizedBox(height: 2),
                    Text(subtitle!, style: AppTextStyles.bodyXs(context)),
                  ],
                ],
              ),
            ),
            if (price != null) Text(price!, style: AppTextStyles.price(context)),
          ],
        ),
      ),
    );
  }
}
