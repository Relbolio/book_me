import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../config/theme/app_dimensions.dart';
import '../../../../core/extensions/context_ext.dart';
import '../../../../shared/widgets/selection/bm_filter_chip.dart';
import '../../providers/search_provider.dart';
import '../helpers/sector_display_helper.dart';

/// Row de filter chips actifs avec bouton de suppression
class SearchActiveFilters extends ConsumerWidget {
  const SearchActiveFilters({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final search = ref.watch(searchProvider);
    final notifier = ref.read(searchProvider.notifier);

    if (!search.hasActiveFilters) return const SizedBox.shrink();

    final chips = <Widget>[];

    if (search.sector != null) {
      chips.add(BmFilterChip(
        label: SectorDisplayHelper.sectorName(search.sector!, l10n),
        onRemove: () => notifier.updateSector(null),
      ));
    }
    if (search.city != null && search.city!.isNotEmpty) {
      chips.add(BmFilterChip(
        label: search.city!,
        onRemove: () => notifier.updateCity(null),
      ));
    }
    if (search.priceRange != PriceRange.all) {
      chips.add(BmFilterChip(
        label: l10n.filterPrice,
        onRemove: () => notifier.updatePriceRange(PriceRange.all),
      ));
    }
    if (search.minRating != null) {
      chips.add(BmFilterChip(
        label: l10n.ratingMin(search.minRating!.toStringAsFixed(0)),
        onRemove: () => notifier.updateMinRating(null),
      ));
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: AppDimensions.gap12),
      child: Wrap(
        spacing: AppDimensions.gap8,
        runSpacing: AppDimensions.gap8,
        children: chips,
      ),
    );
  }
}
