import 'package:book_me/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../config/theme/app_colors.dart';
import '../../../../config/theme/app_dimensions.dart';
import '../../../../core/extensions/context_ext.dart';
import '../../../../data/Datamodel/enums/sector.dart';
import '../../../../shared/widgets/buttons/bm_primary_button.dart';
import '../../../../shared/widgets/cards/bm_card.dart';
import '../../../../shared/widgets/inputs/bm_select_field.dart';
import '../../providers/search_provider.dart';
import '../helpers/sector_display_helper.dart';

/// Panel de filtres avec bouton de recherche explicite.
/// Filtres actifs : categorie, prix.
/// Filtres commentes pour V2 : ville, note minimum, tri.
class SearchFilterPanel extends ConsumerWidget {
  const SearchFilterPanel({super.key, this.onSearch});

  /// Callback declenche au clic sur "Rechercher"
  final VoidCallback? onSearch;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final search = ref.watch(searchProvider);
    final notifier = ref.read(searchProvider.notifier);

    return BmCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Categorie
          BmSelectField<Sector?>(
            label: l10n.filterCategory,
            hint: l10n.allCategories,
            value: search.sector,
            items: [
              DropdownMenuItem(value: null, child: Text(l10n.allCategories)),
              ...Sector.values.map((s) => DropdownMenuItem(
                    value: s,
                    child: Text(SectorDisplayHelper.sectorName(s, l10n)),
                  )),
            ],
            onChanged: (sector) => notifier.updateSector(sector),
          ),
          const SizedBox(height: AppDimensions.gap12),

          // Prix
          BmSelectField<PriceRange>(
            label: l10n.filterPrice,
            value: search.priceRange,
            items: PriceRange.values.map((pr) {
              return DropdownMenuItem(
                value: pr,
                child: Text(_priceRangeLabel(pr, l10n)),
              );
            }).toList(),
            onChanged: (pr) {
              if (pr != null) notifier.updatePriceRange(pr);
            },
          ),

          // TODO V2 : filtre par ville
          // const SizedBox(height: AppDimensions.gap12),
          // BmTextField(
          //   label: l10n.filterCity,
          //   hint: l10n.filterCity,
          //   onChanged: (v) => notifier.updateCity(v),
          // ),

          // TODO V2 : filtre par note minimum
          // const SizedBox(height: AppDimensions.gap12),
          // BmSelectField<double?>(
          //   label: l10n.filterRating,
          //   hint: l10n.ratingAll,
          //   value: search.minRating,
          //   items: [...],
          //   onChanged: (rating) => notifier.updateMinRating(rating),
          // ),

          // TODO V2 : tri
          // const SizedBox(height: AppDimensions.gap12),
          // BmSelectField<SearchSortBy>(
          //   label: l10n.filterSort,
          //   value: search.sortBy,
          //   items: [...],
          //   onChanged: (sort) => notifier.updateSortBy(sort),
          // ),

          const SizedBox(height: AppDimensions.gap16),

          // Bouton de recherche
          BmPrimaryButton(
            label: l10n.search,
            icon: Icon(Icons.search, size: 18, color: AppColors.of(context).textPrimary),
            onPressed: onSearch,
          ),
        ],
      ),
    );
  }

  String _priceRangeLabel(PriceRange pr, AppLocalizations l10n) =>
      switch (pr) {
        PriceRange.all => l10n.priceRangeAll,
        PriceRange.under5000 => l10n.priceRange1,
        PriceRange.from5000to15000 => l10n.priceRange2,
        PriceRange.from15000to50000 => l10n.priceRange3,
        PriceRange.over50000 => l10n.priceRange4,
      };
}
