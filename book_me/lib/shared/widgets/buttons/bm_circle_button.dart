import 'package:flutter/material.dart';
import '../../../config/theme/app_colors.dart';
import '../../../config/theme/app_dimensions.dart';

/// Bouton circulaire glassmorphisme — back, favoris, actions sur cover image.
/// Correspond à `.circle-btn` dans les wireframes.
class BmCircleButton extends StatelessWidget {
  const BmCircleButton({
    super.key,
    required this.icon,
    required this.onPressed,
    this.isActive = false,
    this.activeColor,
  });

  final Widget icon;
  final VoidCallback? onPressed;
  /// État actif (ex: favoris sélectionné)
  final bool isActive;
  final Color? activeColor;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: AppDimensions.circleButtonSize,
        height: AppDimensions.circleButtonSize,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: colors.background.withValues(alpha: 0.70),
          border: Border.all(color: colors.glassBorder),
        ),
        child: Center(
          child: IconTheme(
            data: IconThemeData(
              color: isActive ? (activeColor ?? AppColors.red) : Colors.white,
              size: 18,
            ),
            child: icon,
          ),
        ),
      ),
    );
  }
}
