import 'package:book_me/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../config/theme/app_dimensions.dart';
import '../../../../core/extensions/context_ext.dart';
import '../../../../data/Datamodel/enums/sector.dart';
import '../../../../shared/widgets/cards/bm_card.dart';
import '../../../../shared/widgets/inputs/bm_select_field.dart';
import '../../../../shared/widgets/inputs/bm_text_field.dart';
import '../../providers/search_provider.dart';
import '../helpers/sector_display_helper.dart';

/// Panel des 5 filtres (categorie, ville, prix, note, tri)
class SearchFilterPanel extends ConsumerWidget {
  const SearchFilterPanel({super.key});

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

          // Ville
          BmTextField(
            label: l10n.filterCity,
            hint: l10n.filterCity,
            onChanged: (v) => notifier.updateCity(v),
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
          const SizedBox(height: AppDimensions.gap12),

          // Note minimum
          BmSelectField<double?>(
            label: l10n.filterRating,
            hint: l10n.ratingAll,
            value: search.minRating,
            items: [
              DropdownMenuItem(value: null, child: Text(l10n.ratingAll)),
              ...List.generate(4, (i) {
                final rating = (i + 2).toDouble();
                return DropdownMenuItem(
                  value: rating,
                  child: Text(l10n.ratingMin(rating.toStringAsFixed(0))),
                );
              }),
            ],
            onChanged: (rating) => notifier.updateMinRating(rating),
          ),
          const SizedBox(height: AppDimensions.gap12),

          // Tri
          BmSelectField<SearchSortBy>(
            label: l10n.filterSort,
            value: search.sortBy,
            items: SearchSortBy.values.map((sort) {
              return DropdownMenuItem(
                value: sort,
                child: Text(_sortByLabel(sort, l10n)),
              );
            }).toList(),
            onChanged: (sort) {
              if (sort != null) notifier.updateSortBy(sort);
            },
          ),
        ],
      ),
    );
  }

  String _priceRangeLabel(PriceRange pr, AppLocalizations l10n) => switch (pr) {
        PriceRange.all => l10n.priceRangeAll,
        PriceRange.under5000 => l10n.priceRange1,
        PriceRange.from5000to15000 => l10n.priceRange2,
        PriceRange.from15000to50000 => l10n.priceRange3,
        PriceRange.over50000 => l10n.priceRange4,
      };

  String _sortByLabel(SearchSortBy sort, AppLocalizations l10n) => switch (sort) {
        SearchSortBy.relevance => l10n.sortRelevance,
        SearchSortBy.rating => l10n.sortRating,
        SearchSortBy.priceAsc => l10n.sortPriceAsc,
        SearchSortBy.priceDesc => l10n.sortPriceDesc,
        SearchSortBy.distance => l10n.sortDistance,
      };
}
