import 'package:flutter/material.dart';
import '../../../config/theme/app_colors.dart';
import '../../../config/theme/app_dimensions.dart';
import '../../../config/theme/app_text_styles.dart';

/// Bouton d'action de partage — icône 22px + libellé 11px, layout colonne.
/// Variante avec iconColor optionnelle pour surcharger la couleur de l'icône.
/// Utilisation : BmShareActionButton(icon: Icons.link, label: 'Lien', onPressed: ...)
class BmShareActionButton extends StatelessWidget {
  const BmShareActionButton({
    super.key,
    required this.icon,
    required this.label,
    this.onPressed,
    this.iconColor,
  });

  final IconData icon;
  final String label;
  final VoidCallback? onPressed;
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final effectiveIconColor = iconColor ?? colors.textTertiary;

    return GestureDetector(
      onTap: onPressed,
      child: Container(
        padding: const EdgeInsets.symmetric(
          vertical: AppDimensions.gap16,
          horizontal: AppDimensions.gap8,
        ),
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(AppDimensions.radiusSm),
          border: Border.all(color: colors.glassBorder),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: AppDimensions.iconXl, color: effectiveIconColor),
            const SizedBox(height: AppDimensions.gap6),
            Text(
              label,
              style: AppTextStyles.bodyXs(context).copyWith(
                fontSize: 11,
                color: colors.textTertiary,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
