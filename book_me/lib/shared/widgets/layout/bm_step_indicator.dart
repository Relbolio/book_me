import 'package:flutter/material.dart';
import '../../../config/theme/app_colors.dart';
import '../../../config/theme/app_dimensions.dart';
import '../../../config/theme/app_text_styles.dart';

/// Indicateur d'étapes numérotées — cercles + lignes (done / active / inactive).
/// Les cercles et lignes de connexion occupent toute la largeur disponible.
/// Les labels sont centrés sous leur cercle respectif.
class BmStepIndicator extends StatelessWidget {
  const BmStepIndicator({
    super.key,
    required this.totalSteps,
    required this.currentStep,
    this.labels,
  });

  final int totalSteps;

  /// Index base 1 de l'étape active.
  final int currentStep;

  /// Labels optionnels sous chaque étape.
  final List<String>? labels;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Padding(
      padding: const EdgeInsets.only(bottom: AppDimensions.gap24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Rangée des cercles + lignes de connexion
          Row(
            children: [
              for (int i = 0; i < totalSteps; i++) ...[
                _StepCircle(
                  step: i + 1,
                  isDone: (i + 1) < currentStep,
                  isActive: (i + 1) == currentStep,
                  colors: colors,
                ),
                if (i < totalSteps - 1)
                  Expanded(
                    child: Container(
                      height: AppDimensions.stepLineHeight,
                      decoration: BoxDecoration(
                        color: (i + 1) < currentStep
                            ? AppColors.green
                            : colors.glassBorder,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
              ],
            ],
          ),
          // Rangée des labels, chacun centré sous son cercle
          if (labels != null && labels!.isNotEmpty) ...[
            const SizedBox(height: 4),
            Row(
              children: [
                for (int i = 0; i < totalSteps; i++) ...[
                  Expanded(
                    // Le premier et dernier labels s'alignent aux bords ;
                    // les intermédiaires sont centrés dans leur slot.
                    child: i == 0
                        ? _StepLabel(
                            index: i,
                            currentStep: currentStep,
                            labels: labels!,
                            colors: colors,
                            alignment: Alignment.centerLeft,
                          )
                        : i == totalSteps - 1
                            ? _StepLabel(
                                index: i,
                                currentStep: currentStep,
                                labels: labels!,
                                colors: colors,
                                alignment: Alignment.centerRight,
                              )
                            : _StepLabel(
                                index: i,
                                currentStep: currentStep,
                                labels: labels!,
                                colors: colors,
                                alignment: Alignment.center,
                              ),
                  ),
                ],
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _StepCircle extends StatelessWidget {
  const _StepCircle({
    required this.step,
    required this.isDone,
    required this.isActive,
    required this.colors,
  });

  final int step;
  final bool isDone;
  final bool isActive;
  final AppColorsScheme colors;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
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
    );
  }
}

class _StepLabel extends StatelessWidget {
  const _StepLabel({
    required this.index,
    required this.currentStep,
    required this.labels,
    required this.colors,
    required this.alignment,
  });

  final int index;
  final int currentStep;
  final List<String> labels;
  final AppColorsScheme colors;
  final Alignment alignment;

  @override
  Widget build(BuildContext context) {
    if (index >= labels.length) return const SizedBox.shrink();

    final isDone = (index + 1) < currentStep;
    final isActive = (index + 1) == currentStep;

    return Align(
      alignment: alignment,
      child: Text(
        labels[index],
        style: AppTextStyles.bodyXs(context).copyWith(
          color: isDone
              ? AppColors.green
              : isActive
                  ? AppColors.blue
                  : colors.textTertiary,
        ),
        overflow: TextOverflow.ellipsis,
      ),
    );
  }
}
