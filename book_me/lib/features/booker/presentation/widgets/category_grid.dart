import 'package:flutter/material.dart';

import '../../../../core/extensions/context_ext.dart';
import '../../../../data/Datamodel/enums/sector.dart';
import '../../../../shared/widgets/selection/bm_category_item.dart';
import '../helpers/sector_display_helper.dart';

/// Grille 3x3 des 9 categories/secteurs
class BookerCategoriesGrid extends StatelessWidget {
  const BookerCategoriesGrid({
    super.key,
    this.selectedSector,
    required this.onSectorTap,
  });

  final Sector? selectedSector;
  final ValueChanged<Sector> onSectorTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return GridView.count(
      crossAxisCount: 3,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 10,
      crossAxisSpacing: 10,
      childAspectRatio: 1.1,
      children: Sector.values.map((sector) {
        return BmCategoryItem(
          emoji: SectorDisplayHelper.sectorEmoji(sector),
          label: SectorDisplayHelper.sectorName(sector, l10n),
          isSelected: sector == selectedSector,
          onTap: () => onSectorTap(sector),
        );
      }).toList(),
    );
  }
}
