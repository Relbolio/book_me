import 'package:flutter/material.dart';
import '../../../config/theme/app_colors.dart';
import '../../../config/theme/app_dimensions.dart';
import '../../../config/theme/app_text_styles.dart';
import '../../../core/extensions/context_ext.dart';

/// Barre de force du mot de passe — 3 segments colorés + libellé.
/// Évalue en temps réel : longueur >= 8, majuscule, chiffre.
class BmPasswordStrengthBar extends StatelessWidget {
  const BmPasswordStrengthBar({super.key, required this.password});

  final String password;

  int _score() {
    int score = 0;
    if (password.length >= 8) score++;
    if (password.contains(RegExp(r'[A-Z]'))) score++;
    if (password.contains(RegExp(r'[0-9]'))) score++;
    return score;
  }

  @override
  Widget build(BuildContext context) {
    final score = _score();
    final isEmpty = password.isEmpty;

    final Color activeColor;
    final String label;

    if (score <= 1) {
      activeColor = AppColors.red;
      label = context.l10n.passwordWeak;
    } else if (score == 2) {
      activeColor = AppColors.amber;
      label = context.l10n.passwordMedium;
    } else {
      activeColor = AppColors.green;
      label = context.l10n.passwordStrong;
    }

    final colors = AppColors.of(context);
    final inactive = colors.surfaceElevated;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            _Segment(color: inactive, active: score >= 1, activeColor: AppColors.red),
            const SizedBox(width: AppDimensions.gap4),
            _Segment(color: inactive, active: score >= 2, activeColor: AppColors.amber),
            const SizedBox(width: AppDimensions.gap4),
            _Segment(color: inactive, active: score >= 3, activeColor: AppColors.green),
          ],
        ),
        if (!isEmpty) ...[
          const SizedBox(height: AppDimensions.gap6),
          Text(
            label,
            style: AppTextStyles.label(context).copyWith(color: activeColor),
          ),
        ],
      ],
    );
  }
}

class _Segment extends StatelessWidget {
  const _Segment({
    required this.color,
    required this.active,
    this.activeColor,
  });

  final Color color;
  final bool active;
  final Color? activeColor;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        height: 4,
        decoration: BoxDecoration(
          color: active ? (activeColor ?? color) : color,
          borderRadius: BorderRadius.circular(AppDimensions.radiusFull),
        ),
      ),
    );
  }
}
