import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../config/routes/route_names.dart';
import '../../../../config/theme/app_colors.dart';
import '../../../../config/theme/app_dimensions.dart';
import '../../../../config/theme/app_text_styles.dart';
import '../../../../core/extensions/context_ext.dart';
import '../../../../shared/widgets/buttons/bm_outline_button.dart';
import '../../../../shared/widgets/cards/bm_card.dart';
import '../../../../shared/widgets/cards/bm_session_item.dart';
import '../../providers/creator_name_provider.dart';
import '../../providers/favorites_provider.dart';
import '../../providers/search_provider.dart';
import '../helpers/sector_display_helper.dart';

/// Liste paginee de resultats avec etats loading/erreur/vide
class SearchResultsList extends ConsumerWidget {
  const SearchResultsList({super.key, required this.scrollController});

  final ScrollController scrollController;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final searchState = ref.watch(searchProvider);
    final resultsAsync = ref.watch(paginatedSearchProvider);
    final colors = AppColors.of(context);

    // Loading
    final data = resultsAsync.value;
    final isFirstLoad = resultsAsync.isLoading && data == null;
    final hasError = resultsAsync.hasError && data == null;

    if (isFirstLoad) return _buildLoading();

    if (hasError) {
      return BmCard(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.cloud_off_outlined,
                  size: 36, color: colors.textTertiary),
              const SizedBox(height: AppDimensions.gap8),
              Text(l10n.error, style: AppTextStyles.secondary(context)),
              const SizedBox(height: AppDimensions.gap12),
              BmOutlineButton(
                label: l10n.retry,
                onPressed: () =>
                    ref.read(paginatedSearchProvider.notifier).search(),
              ),
            ],
          ),
        ),
      );
    }

    final sessions = data ?? [];
    if (sessions.isEmpty) {
      final message = searchState.query.isEmpty
          ? l10n.noResults
          : l10n.noResultsFor(searchState.query);
      return BmCard(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.search_off_outlined,
                    size: 40, color: colors.textTertiary),
                const SizedBox(height: AppDimensions.gap12),
                Text(message,
                    style: AppTextStyles.secondary(context),
                    textAlign: TextAlign.center),
              ],
            ),
          ),
        ),
      );
    }

    return ListView.builder(
      controller: scrollController,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: sessions.length,
      itemBuilder: (context, index) {
        final session = sessions[index];
        final creatorAsync =
            ref.watch(creatorNameProvider(session.creatorId));
        return BmSessionItem(
          title: session.name,
          subtitle: creatorAsync.value,
          meta: SectorDisplayHelper.sectorName(session.sector, l10n),
          icon: Icon(
            SectorDisplayHelper.sectorIcon(session.sector),
            color: AppColors.blue,
            size: AppDimensions.iconLg,
          ),
          trailing: _FavoriteButton(sessionId: session.id),
          onTap: () =>
              context.push('${RouteNames.sessionPage}/${session.id}'),
        );
      },
    );
  }

  Widget _buildLoading() {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 32),
      child: Center(
        child: SizedBox(
          width: 24,
          height: 24,
          child: CircularProgressIndicator(
            strokeWidth: 2,
            color: AppColors.blue,
          ),
        ),
      ),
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
      onTap: () =>
          ref.read(favoriteControllerProvider.notifier).toggle(sessionId),
      child: Icon(
        isFavorite ? Icons.favorite : Icons.favorite_border,
        color: isFavorite ? AppColors.red : AppColors.of(context).textTertiary,
        size: AppDimensions.iconXl,
      ),
    );
  }
}
