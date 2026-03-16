import 'package:flutter/material.dart';
import '../../../config/theme/app_colors.dart';
import '../../../config/theme/app_dimensions.dart';
import '../../../config/theme/app_text_styles.dart';
import '../feedback/bm_badge.dart';

/// Bannière de changement de mode — badge mode actuel + bouton switch.
/// Affiche l'espace courant (créateur / réservant) avec action de bascule.
class BmRoleSwitcher extends StatelessWidget {
  const BmRoleSwitcher({
    super.key,
    required this.currentMode,
    required this.currentModeLabel,
    required this.switchLabel,
    required this.onSwitch,
  });

  /// Libellé affiché dans le badge (ex: "Créateur")
  final String currentMode;

  /// Libellé "Mode actuel" — doit venir de context.l10n
  final String currentModeLabel;

  /// Libellé du bouton switch — doit venir de context.l10n
  final String switchLabel;

  final VoidCallback onSwitch;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Container(
      padding: const EdgeInsets.all(AppDimensions.cardPadding),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [
            colors.blueDim,
            const Color(0xFF6366F1).withValues(alpha: 0.10),
          ],
        ),
        borderRadius: BorderRadius.circular(AppDimensions.radius),
        border: Border.all(color: AppColors.blue, width: 1),
      ),
      child: Row(
        children: [
          // Badge mode actuel + libellé
          Expanded(
            child: Row(
              children: [
                BmBadge(label: currentMode, variant: BmBadgeVariant.blue),
                const SizedBox(width: AppDimensions.itemGap),
                Text(currentModeLabel, style: AppTextStyles.bodySm(context)),
              ],
            ),
          ),
          // Bouton switch
          GestureDetector(
            onTap: onSwitch,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: colors.surface,
                borderRadius: BorderRadius.circular(AppDimensions.radiusXs),
                border: Border.all(color: colors.glassBorder),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.swap_horiz_outlined, size: AppDimensions.iconMd, color: AppColors.blue),
                  const SizedBox(width: AppDimensions.gap4),
                  Text(switchLabel, style: AppTextStyles.label(context).copyWith(color: AppColors.blue)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
