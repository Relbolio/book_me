import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../config/routes/route_names.dart';
import '../../../../config/theme/app_colors.dart';
import '../../../../config/theme/app_dimensions.dart';
import '../../../../config/theme/app_text_styles.dart';
import '../../../../core/extensions/context_ext.dart';
import '../../../../shared/widgets/cards/bm_session_item.dart';
import '../../providers/favorites_provider.dart';
import '../../providers/search_provider.dart';
import '../helpers/sector_display_helper.dart';

/// Liste paginee de resultats avec skeleton/empty state
class SearchResultsList extends ConsumerWidget {
  const SearchResultsList({super.key, required this.scrollController});

  final ScrollController scrollController;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final searchState = ref.watch(searchProvider);
    final resultsAsync = ref.watch(paginatedSearchProvider);

    return resultsAsync.when(
      loading: () => _buildSkeleton(context),
      error: (e, _) => Center(
        child: Text(l10n.error, style: AppTextStyles.bodySm(context)),
      ),
      data: (sessions) {
        if (sessions.isEmpty) {
          return _buildEmpty(context, searchState.query);
        }

        return ListView.builder(
          controller: scrollController,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: sessions.length,
          itemBuilder: (context, index) {
            final session = sessions[index];
            return BmSessionItem(
              title: session.name,
              meta: SectorDisplayHelper.sectorName(session.sector, l10n),
              icon: Icon(
                SectorDisplayHelper.sectorIcon(session.sector),
                color: AppColors.blue,
                size: AppDimensions.iconLg,
              ),
              trailing: _FavoriteButton(sessionId: session.id),
              onTap: () => context.push(
                '${RouteNames.sessionPage}/${session.id}',
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildEmpty(BuildContext context, String query) {
    final l10n = context.l10n;
    final message =
        query.isEmpty ? l10n.noResults : l10n.noResultsFor(query);
    return Padding(
      padding: const EdgeInsets.all(AppDimensions.gap24),
      child: Center(
        child: Text(message, style: AppTextStyles.bodySm(context)),
      ),
    );
  }

  Widget _buildSkeleton(BuildContext context) {
    final colors = AppColors.of(context);
    return Column(
      children: List.generate(5, (_) {
        return Container(
          height: 70,
          margin: const EdgeInsets.only(bottom: AppDimensions.itemGap),
          decoration: BoxDecoration(
            color: colors.surfaceElevated,
            borderRadius: BorderRadius.circular(AppDimensions.radiusSm),
          ),
        );
      }),
    );
  }
}

/// Bouton favori (coeur) sur chaque carte
class _FavoriteButton extends ConsumerWidget {
  const _FavoriteButton({required this.sessionId});

  final String sessionId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favoritesAsync = ref.watch(bookerFavoritesProvider);
    final favorites = favoritesAsync.value ?? [];
    final isFavorite = favorites.any((f) => f.sessionId == sessionId);

    return GestureDetector(
      onTap: () => ref.read(favoriteControllerProvider.notifier).toggle(sessionId),
      child: Icon(
        isFavorite ? Icons.favorite : Icons.favorite_border,
        color: isFavorite ? AppColors.red : AppColors.of(context).textTertiary,
        size: AppDimensions.iconXl,
      ),
    );
  }
}
