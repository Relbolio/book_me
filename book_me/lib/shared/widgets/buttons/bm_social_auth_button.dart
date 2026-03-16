import 'package:flutter/material.dart';
import '../../../config/theme/app_colors.dart';
import '../../../config/theme/app_dimensions.dart';
import '../../../config/theme/app_text_styles.dart';

/// Bouton d'authentification sociale — pleine largeur, bordure glass, icône gauche.
/// Utilisé pour Google, Apple, Facebook, etc.
class BmSocialAuthButton extends StatelessWidget {
  const BmSocialAuthButton({
    super.key,
    required this.label,
    required this.icon,
    this.onPressed,
    this.isLoading = false,
  });

  final String label;
  final Widget icon;
  final VoidCallback? onPressed;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final disabled = isLoading || onPressed == null;

    return SizedBox(
      width: double.infinity,
      height: AppDimensions.buttonHeight,
      child: OutlinedButton(
        onPressed: disabled ? null : onPressed,
        style: OutlinedButton.styleFrom(
          backgroundColor: colors.surface,
          foregroundColor: colors.textPrimary,
          side: BorderSide(color: colors.glassBorder),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppDimensions.radiusXs),
          ),
          padding: const EdgeInsets.symmetric(horizontal: AppDimensions.gap16),
        ),
        child: isLoading
            ? SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: colors.textSecondary,
                ),
              )
            : Stack(
                alignment: Alignment.center,
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: SizedBox(
                      width: AppDimensions.iconLg,
                      height: AppDimensions.iconLg,
                      child: icon,
                    ),
                  ),
                  Text(
                    label,
                    style: AppTextStyles.bodyMedium(context),
                  ),
                ],
              ),
      ),
    );
  }
}
