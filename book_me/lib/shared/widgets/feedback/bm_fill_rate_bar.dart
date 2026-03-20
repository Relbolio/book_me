import 'package:flutter/material.dart';
import '../../../config/theme/app_colors.dart';
import '../../../config/theme/app_dimensions.dart';
import '../../../config/theme/app_text_styles.dart';

/// Barre de taux de remplissage — libellé + compteur bleu + barre de progression.
/// Utilisation : BmFillRateBar(label: 'Places', current: 7, total: 10)
class BmFillRateBar extends StatelessWidget {
  const BmFillRateBar({
    super.key,
    required this.label,
    required this.current,
    required this.total,
  });

  final String label;
  final int current;
  final int total;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final ratio = (total > 0) ? (current / total).clamp(0.0, 1.0) : 0.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              label,
              style: AppTextStyles.bodySm(context).copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(width: AppDimensions.gap6),
            Text(
              '$current/$total',
              style: AppTextStyles.bodySm(context).copyWith(
                color: AppColors.blue,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppDimensions.gap8),
        ClipRRect(
          borderRadius: BorderRadius.circular(AppDimensions.radiusFull),
          child: SizedBox(
            height: 6,
            child: Stack(
              children: [
                Container(color: colors.surfaceElevated),
                FractionallySizedBox(
                  widthFactor: ratio,
                  child: Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [AppColors.blue, AppColors.indigo],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
