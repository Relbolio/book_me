import 'package:flutter/material.dart';

import '../../../../config/theme/app_colors.dart';
import '../../../../config/theme/app_dimensions.dart';
import '../../../../config/theme/app_text_styles.dart';
import '../../../../core/extensions/context_ext.dart';
import '../../../../data/Datamodel/enums/sector.dart';
import '../helpers/sector_display_helper.dart';

/// Liste horizontale scrollable des 9 categories/secteurs.
/// Items compacts (72px) avec emoji + label, optimises pour le scroll horizontal.
class BookerCategoriesRow extends StatelessWidget {
  const BookerCategoriesRow({
    super.key,
    this.selectedSector,
    required this.onSectorTap,
  });

  final Sector? selectedSector;
  final ValueChanged<Sector> onSectorTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final sectors = Sector.values;

    return SizedBox(
      height: 94,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.zero,
        itemCount: sectors.length,
        separatorBuilder: (_, _a) =>
            const SizedBox(width: AppDimensions.gap8),
        itemBuilder: (context, index) {
          final sector = sectors[index];
          final isSelected = sector == selectedSector;
          return _CategoryChip(
            emoji: SectorDisplayHelper.sectorEmoji(sector),
            label: SectorDisplayHelper.sectorName(sector, l10n),
            isSelected: isSelected,
            onTap: () => onSectorTap(sector),
          );
        },
      ),
    );
  }
}

/// Item compact de categorie pour scroll horizontal — 72px de large.
class _CategoryChip extends StatelessWidget {
  const _CategoryChip({
    required this.emoji,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String emoji;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 72,
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 6),
        decoration: BoxDecoration(
          color: isSelected ? colors.blueDim : colors.surface,
          borderRadius: BorderRadius.circular(AppDimensions.radiusSm),
          border: Border.all(
            color: isSelected ? AppColors.blue : colors.glassBorder,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(emoji, style: const TextStyle(fontSize: 24)),
            const SizedBox(height: AppDimensions.gap6),
            Text(
              label,
              style: AppTextStyles.label(context).copyWith(
                color: isSelected ? AppColors.blue : colors.textPrimary,
                fontSize: 11,
              ),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
