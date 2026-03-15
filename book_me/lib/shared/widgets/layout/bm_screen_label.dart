import 'package:flutter/material.dart';
import '../../../config/theme/app_colors.dart';
import '../../../config/theme/app_dimensions.dart';
import '../../../config/theme/app_text_styles.dart';

/// Étiquette d'écran bleue — pill uppercase, indicateur de position dans le flux.
/// Correspond à `.screen-label` dans les wireframes.
class BmScreenLabel extends StatelessWidget {
  const BmScreenLabel({super.key, required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Container(
      margin: const EdgeInsets.only(top: AppDimensions.sectionMarginTop, bottom: 6),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: colors.blueDim,
        borderRadius: BorderRadius.circular(AppDimensions.radiusFull),
      ),
      child: Text(
        label.toUpperCase(),
        style: AppTextStyles.tag(context),
      ),
    );
  }
}
