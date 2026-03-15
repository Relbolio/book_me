import 'package:flutter/material.dart';
import '../../../config/theme/app_colors.dart';
import '../../../config/theme/app_dimensions.dart';
import '../../../config/theme/app_text_styles.dart';

/// Bouton secondaire contour bleu — fond transparent, bordure bleue.
/// Correspond à `.btn-outline` dans les wireframes.
class BmOutlineButton extends StatelessWidget {
  const BmOutlineButton({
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
    final height = isSmall ? 36.0 : AppDimensions.buttonHeight;
    final fontSize = isSmall ? 12.0 : 14.0;

    return SizedBox(
      width: width,
      height: height,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.blue,
          side: const BorderSide(color: AppColors.blue),
          backgroundColor: Colors.transparent,
          padding: EdgeInsets.symmetric(
            horizontal: isSmall ? 14 : 18,
            vertical: isSmall ? 8 : 10,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppDimensions.radiusXs),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null) ...[icon!, const SizedBox(width: 8)],
            Text(
              label,
              style: AppTextStyles.bodySemibold(context).copyWith(
                color: AppColors.blue,
                fontSize: fontSize,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
