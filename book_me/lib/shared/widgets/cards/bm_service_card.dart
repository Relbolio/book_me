import 'package:flutter/material.dart';
import '../../../config/theme/app_colors.dart';
import '../../../config/theme/app_dimensions.dart';
import '../../../config/theme/app_text_styles.dart';
import '../../../core/extensions/context_ext.dart';
import '../feedback/bm_badge.dart';

/// Carte de service dans le flux de création de session.
/// Affiche le nom, une description optionnelle, un badge, des métadonnées,
/// et des actions d'édition / suppression. Supporte le drag-and-drop.
class BmServiceCard extends StatelessWidget {
  const BmServiceCard({
    super.key,
    required this.name,
    this.description,
    this.badgeText,
    this.metadataWidgets = const [],
    this.onEdit,
    this.onDelete,
    this.isDraggable = false,
  });

  final String name;
  final String? description;
  final String? badgeText;
  final List<Widget> metadataWidgets;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;
  final bool isDraggable;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Container(
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(AppDimensions.radiusSm),
        border: Border.all(color: colors.glassBorder),
        boxShadow: AppDimensions.cardShadow(context),
      ),
      padding: const EdgeInsets.all(AppDimensions.gap12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Poignée de drag optionnelle
          if (isDraggable) ...[
            Padding(
              padding: const EdgeInsets.only(top: 2, right: AppDimensions.gap8),
              child: Icon(
                Icons.drag_handle,
                size: AppDimensions.iconMd,
                color: colors.textTertiary,
              ),
            ),
          ],
          // Contenu principal
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Ligne titre + badge
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        name,
                        style: AppTextStyles.bodySemibold(context),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    if (badgeText != null) ...[
                      const SizedBox(width: AppDimensions.gap8),
                      BmBadge(label: badgeText!),
                    ],
                  ],
                ),
                if (description != null && description!.isNotEmpty) ...[
                  const SizedBox(height: AppDimensions.gap4),
                  Text(
                    description!,
                    style: AppTextStyles.bodySm(context),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
                if (metadataWidgets.isNotEmpty) ...[
                  const SizedBox(height: AppDimensions.gap8),
                  Wrap(
                    spacing: AppDimensions.gap8,
                    runSpacing: AppDimensions.gap4,
                    children: metadataWidgets,
                  ),
                ],
              ],
            ),
          ),
          // Actions édition / suppression
          if (onEdit != null || onDelete != null) ...[
            const SizedBox(width: AppDimensions.gap4),
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (onEdit != null)
                  _ActionButton(
                    icon: Icons.edit_outlined,
                    color: AppColors.blue,
                    tooltip: context.l10n.editService,
                    onTap: onEdit!,
                  ),
                if (onDelete != null)
                  _ActionButton(
                    icon: Icons.delete_outline,
                    color: AppColors.red,
                    tooltip: context.l10n.deleteService,
                    onTap: onDelete!,
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({
    required this.icon,
    required this.color,
    required this.tooltip,
    required this.onTap,
  });

  final IconData icon;
  final Color color;
  final String tooltip;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(icon, size: AppDimensions.iconMd, color: color),
      tooltip: tooltip,
      constraints: const BoxConstraints(
        minWidth: AppDimensions.gap24,
        minHeight: AppDimensions.gap24,
      ),
      padding: const EdgeInsets.all(AppDimensions.gap4),
      onPressed: onTap,
    );
  }
}
