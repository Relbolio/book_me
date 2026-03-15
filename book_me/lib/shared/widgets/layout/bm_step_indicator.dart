import 'package:flutter/material.dart';
import '../../../config/theme/app_colors.dart';
import '../../../config/theme/app_dimensions.dart';
import '../../../config/theme/app_text_styles.dart';

/// Indicateur d'étapes numérotées — cercles + lignes (done / active / inactive).
/// Correspond à `.steps` / `.step` dans les wireframes.
class BmStepIndicator extends StatelessWidget {
  const BmStepIndicator({
    super.key,
    required this.totalSteps,
    required this.currentStep,
    this.labels,
  });

  final int totalSteps;
  /// Index base 1 de l'étape active
  final int currentStep;
  /// Labels optionnels sous chaque étape
  final List<String>? labels;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Padding(
      padding: const EdgeInsets.only(bottom: AppDimensions.gap24),
      child: Row(
        children: List.generate(totalSteps, (i) {
          final step = i + 1;
          final isDone = step < currentStep;
          final isActive = step == currentStep;

          return Expanded(
            child: Row(
              children: [
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Cercle
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      width: AppDimensions.stepCircleSize,
                      height: AppDimensions.stepCircleSize,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: isDone
                            ? AppColors.green
                            : isActive
                                ? AppColors.blue
                                : colors.surfaceElevated,
                        border: Border.all(
                          color: isDone
                              ? AppColors.green
                              : isActive
                                  ? AppColors.blue
                                  : colors.glassBorder,
                          width: 2,
                        ),
                        boxShadow: isActive
                            ? [
                                BoxShadow(
                                  color: AppColors.blue.withValues(alpha: 0.30),
                                  blurRadius: 12,
                                )
                              ]
                            : null,
                      ),
                      child: Center(
                        child: isDone
                            ? const Icon(Icons.check, color: Colors.white, size: 14)
                            : Text(
                                '$step',
                                style: AppTextStyles.label(context).copyWith(
                                  color: isActive ? Colors.white : colors.textTertiary,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                      ),
                    ),
                    if (labels != null && i < labels!.length) ...[
                      const SizedBox(height: 4),
                      Text(
                        labels![i],
                        style: AppTextStyles.bodyXs(context).copyWith(
                          color: isDone
                              ? AppColors.green
                              : isActive
                                  ? AppColors.blue
                                  : colors.textTertiary,
                        ),
                      ),
                    ],
                  ],
                ),
                // Ligne de connexion (sauf dernier)
                if (i < totalSteps - 1)
                  Expanded(
                    child: Container(
                      height: AppDimensions.stepLineHeight,
                      margin: const EdgeInsets.only(bottom: 2),
                      decoration: BoxDecoration(
                        color: isDone ? AppColors.green : colors.glassBorder,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
              ],
            ),
          );
        }),
      ),
    );
  }
}
