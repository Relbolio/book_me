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
import '../../../../shared/widgets/cards/bm_featured_session_card.dart';
import '../../providers/creator_name_provider.dart';
import '../../providers/featured_sessions_provider.dart';
import '../helpers/sector_display_helper.dart';

/// Section "En vedette" avec gestion des etats loading/erreur/vide/donnees
class BookerFeaturedSection extends ConsumerWidget {
  const BookerFeaturedSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final featuredAsync = ref.watch(featuredSessionsProvider);
    final colors = AppColors.of(context);

    // Chargement
    if (featuredAsync.isLoading && featuredAsync.value == null) {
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

    // Erreur
    if (featuredAsync.hasError && featuredAsync.value == null) {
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
                onPressed: () => ref.invalidate(featuredSessionsProvider),
              ),
            ],
          ),
        ),
      );
    }

    // Liste vide
    final sessions = featuredAsync.value ?? [];
    if (sessions.isEmpty) {
      return BmCard(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.star_outline,
                    size: 40, color: colors.textTertiary),
                const SizedBox(height: AppDimensions.gap12),
                Text(l10n.noResults, style: AppTextStyles.secondary(context)),
              ],
            ),
          ),
        ),
      );
    }

    // Donnees
    return SizedBox(
      height: 180,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: sessions.length,
        separatorBuilder: (_, _a) =>
            const SizedBox(width: AppDimensions.gap12),
        itemBuilder: (context, index) {
          final session = sessions[index];
          final subtitle = SectorDisplayHelper.sectorName(
            session.sector,
            l10n,
          );
          final creatorAsync =
              ref.watch(creatorNameProvider(session.creatorId));
          return BmFeaturedSessionCard(
            title: session.name,
            creatorName: creatorAsync.value,
            subtitle: subtitle,
            imageUrl: session.coverImageUrl,
            onTap: () =>
                context.push('${RouteNames.sessionPage}/${session.id}'),
          );
        },
      ),
    );
  }
}
