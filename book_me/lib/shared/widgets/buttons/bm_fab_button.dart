import 'package:flutter/material.dart';
import '../../../config/theme/app_colors.dart';
import '../../../config/theme/app_dimensions.dart';

/// FAB central de la bottom tab bar — 44x44px, radius 14, fond bleu.
/// Correspond à `.btab-add-btn` / `.btab-fab-btn` dans les wireframes.
class BmFabButton extends StatelessWidget {
  const BmFabButton({
    super.key,
    required this.icon,
    required this.onPressed,
    this.size = AppDimensions.fabSize,
    this.radius = AppDimensions.fabRadius,
  });

  final Widget icon;
  final VoidCallback? onPressed;
  final double size;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(radius),
          boxShadow: AppDimensions.fabShadow,
        ),
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: AppColors.blue,
            borderRadius: BorderRadius.circular(radius),
          ),
          child: Center(
            child: IconTheme(
              data: const IconThemeData(color: Colors.white, size: 22),
              child: icon,
            ),
          ),
        ),
      ),
    );
  }
}
