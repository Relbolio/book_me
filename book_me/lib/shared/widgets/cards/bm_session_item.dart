import 'package:flutter/material.dart';
import '../../../config/theme/app_colors.dart';
import '../../../config/theme/app_dimensions.dart';
import '../../../config/theme/app_text_styles.dart';

/// Élément de liste de session — icône 42px + info + prix/flèche.
/// Correspond à `.session-item` dans les wireframes.
/// Le champ [subtitle] est optionnel : si fourni, il s'affiche entre le
/// titre et [meta] (secteur/distance), en bodyXs + textSecondary.
class BmSessionItem extends StatelessWidget {
  const BmSessionItem({
    super.key,
    required this.title,
    required this.meta,
    this.subtitle,
    this.price,
    this.icon,
    this.trailing,
    this.onTap,
  });

  final String title;
  final String meta;
  final String? subtitle;
  final String? price;
  final Widget? icon;
  /// Widget optionnel à droite (badge, flèche…)
  final Widget? trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        margin: const EdgeInsets.only(bottom: AppDimensions.itemGap),
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(AppDimensions.radiusSm),
          border: Border.all(color: colors.glassBorder),
        ),
        child: Row(
          children: [
            // Icône 42×42
            Container(
              width: AppDimensions.sessionIconSize,
              height: AppDimensions.sessionIconSize,
              decoration: BoxDecoration(
                color: AppColors.of(context).blueDim,
                borderRadius: BorderRadius.circular(AppDimensions.radiusXs),
              ),
              child: Center(
                child: icon ??
                    Icon(Icons.calendar_today, color: AppColors.blue, size: AppDimensions.iconLg),
              ),
            ),
            const SizedBox(width: 14),
            // Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    title,
                    style: AppTextStyles.bodySemibold(context),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (subtitle != null) ...[
                    const SizedBox(height: 2),
                    Text(
                      subtitle!,
                      style: AppTextStyles.bodyXs(context).copyWith(
                        color: colors.textSecondary,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                  const SizedBox(height: 2),
                  Text(meta, style: AppTextStyles.bodyXs(context)),
                ],
              ),
            ),
            const SizedBox(width: 8),
            // Droite — prix ou trailing
            if (price != null)
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(price!, style: AppTextStyles.price(context)),
                  if (trailing != null) ...[const SizedBox(height: 2), trailing!],
                ],
              )
            else if (trailing != null)
              trailing!,
          ],
        ),
      ),
    );
  }
}
