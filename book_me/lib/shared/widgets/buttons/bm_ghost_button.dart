import 'package:flutter/material.dart';
import '../../../config/theme/app_colors.dart';
import '../../../config/theme/app_dimensions.dart';
import '../../../config/theme/app_text_styles.dart';

/// Bouton ghost — fond surface, bordure glass, texte secondaire.
/// Correspond à `.btn-ghost` dans les wireframes.
class BmGhostButton extends StatelessWidget {
  const BmGhostButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.isSmall = false,
    this.width,
  });

  final String label;
  final VoidCallback? onPressed;
  final Widget? icon;
  final bool isSmall;
  final double? width;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final height = isSmall ? 36.0 : AppDimensions.buttonHeight;
    final fontSize = isSmall ? 12.0 : 14.0;

    return SizedBox(
      width: width,
      height: height,
      child: TextButton(
        onPressed: onPressed,
        style: TextButton.styleFrom(
          foregroundColor: colors.textSecondary,
          backgroundColor: colors.surface,
          padding: EdgeInsets.symmetric(
            horizontal: isSmall ? 14 : 18,
            vertical: isSmall ? 8 : 10,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppDimensions.radiusXs),
            side: BorderSide(color: colors.glassBorder),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null) ...[icon!, const SizedBox(width: 8)],
            Flexible(
              child: Text(
                label,
                style: AppTextStyles.bodySemibold(context).copyWith(
                  color: colors.textSecondary,
                  fontSize: fontSize,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
