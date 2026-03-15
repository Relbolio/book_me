import 'package:flutter/material.dart';
import '../../../config/theme/app_colors.dart';
import '../../../config/theme/app_text_styles.dart';

/// Badge pill — variantes green / amber / red / blue.
/// Correspond à `.badge` dans les wireframes.
enum BmBadgeVariant { green, amber, red, blue }

class BmBadge extends StatelessWidget {
  const BmBadge({
    super.key,
    required this.label,
    this.variant = BmBadgeVariant.blue,
    this.icon,
  });

  final String label;
  final BmBadgeVariant variant;
  final Widget? icon;

  Color _bg(AppColorsScheme colors) => switch (variant) {
        BmBadgeVariant.green => colors.greenDim,
        BmBadgeVariant.amber => colors.amberDim,
        BmBadgeVariant.red => colors.redDim,
        BmBadgeVariant.blue => colors.blueDim,
      };

  Color _fg() => switch (variant) {
        BmBadgeVariant.green => AppColors.green,
        BmBadgeVariant.amber => AppColors.amber,
        BmBadgeVariant.red => AppColors.red,
        BmBadgeVariant.blue => AppColors.blue,
      };

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final fg = _fg();

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
      decoration: BoxDecoration(
        color: _bg(colors),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            IconTheme(data: IconThemeData(color: fg, size: 12), child: icon!),
            const SizedBox(width: 4),
          ],
          Text(label, style: AppTextStyles.badge(color: fg)),
        ],
      ),
    );
  }
}
