import 'package:flutter/material.dart';
import '../../../config/theme/app_colors.dart';
import '../../../config/theme/app_dimensions.dart';
import '../../../config/theme/app_text_styles.dart';

/// Card de sélection de rôle — verticale, icône 64px + titre + description.
/// Correspond au pattern BmPayOption mais en layout vertical avec radio dot top-right.
class BmRoleCard extends StatelessWidget {
  const BmRoleCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.isSelected,
    required this.onTap,
  });

  final Widget icon;
  final String title;
  final String subtitle;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(AppDimensions.cardPadding),
        decoration: BoxDecoration(
          color: isSelected ? colors.blueDim : colors.glass,
          borderRadius: BorderRadius.circular(AppDimensions.radius),
          border: Border.all(
            color: isSelected ? AppColors.blue : colors.glassBorder,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                _RoleIconBox(icon: icon, isSelected: isSelected),
                const SizedBox(height: AppDimensions.cardGap),
                Text(title, style: AppTextStyles.h3(context)),
                const SizedBox(height: AppDimensions.gap4),
                Text(subtitle, style: AppTextStyles.bodyXs(context)),
              ],
            ),
            Positioned(
              top: 0,
              right: 0,
              child: _RadioDot(isSelected: isSelected),
            ),
          ],
        ),
      ),
    );
  }
}

/// Boîte icône 64×64 animée.
class _RoleIconBox extends StatelessWidget {
  const _RoleIconBox({required this.icon, required this.isSelected});
  final Widget icon;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      width: 64,
      height: 64,
      decoration: BoxDecoration(
        color: colors.surfaceElevated,
        borderRadius: BorderRadius.circular(AppDimensions.radiusSm),
      ),
      child: Center(
        child: IconTheme(
          data: IconThemeData(
            color: isSelected ? AppColors.blue : colors.textSecondary,
            size: 28,
          ),
          child: icon,
        ),
      ),
    );
  }
}

/// Point radio animé.
class _RadioDot extends StatelessWidget {
  const _RadioDot({required this.isSelected});
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      width: 20,
      height: 20,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: isSelected ? AppColors.blue : colors.textTertiary,
          width: 2,
        ),
      ),
      child: isSelected
          ? Center(
              child: Container(
                width: 10,
                height: 10,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.blue,
                ),
              ),
            )
          : null,
    );
  }
}
