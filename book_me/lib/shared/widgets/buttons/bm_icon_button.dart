import 'package:flutter/material.dart';
import '../../../config/theme/app_colors.dart';
import '../../../config/theme/app_dimensions.dart';

/// Bouton icône circulaire — 38px, fond surface, bordure glass.
/// Correspond à `.icon-btn` dans la topbar des wireframes.
class BmIconButton extends StatelessWidget {
  const BmIconButton({
    super.key,
    required this.icon,
    required this.onPressed,
    this.size = AppDimensions.iconButtonSize,
    this.tooltip,
  });

  final Widget icon;
  final VoidCallback? onPressed;
  final double size;
  final String? tooltip;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    final child = GestureDetector(
      onTap: onPressed,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: colors.surface,
          border: Border.all(color: colors.glassBorder),
        ),
        child: Center(child: icon),
      ),
    );

    if (tooltip != null) {
      return Tooltip(message: tooltip!, child: child);
    }
    return child;
  }
}
