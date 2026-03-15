import 'package:flutter/material.dart';
import '../../../config/theme/app_colors.dart';
import '../../../config/theme/app_dimensions.dart';
import '../../../config/theme/app_text_styles.dart';

/// Élément de menu — icône 20px + label + chevron.
/// Correspond à `.menu-item` dans les wireframes.
class BmMenuItem extends StatelessWidget {
  const BmMenuItem({
    super.key,
    required this.label,
    required this.icon,
    this.onTap,
    this.trailing,
    this.isDanger = false,
  });

  final String label;
  final Widget icon;
  final VoidCallback? onTap;
  final Widget? trailing;
  /// Mode danger — texte et icône en rouge
  final bool isDanger;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final color = isDanger ? AppColors.red : colors.textSecondary;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        margin: const EdgeInsets.only(bottom: 8),
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(AppDimensions.radiusSm),
          border: Border.all(color: colors.glassBorder),
        ),
        child: Row(
          children: [
            IconTheme(
              data: IconThemeData(color: color, size: AppDimensions.iconLg),
              child: icon,
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                label,
                style: AppTextStyles.bodyMedium(context).copyWith(color: color),
              ),
            ),
            trailing ??
                Icon(Icons.chevron_right, color: colors.textTertiary, size: AppDimensions.iconMd),
          ],
        ),
      ),
    );
  }
}
