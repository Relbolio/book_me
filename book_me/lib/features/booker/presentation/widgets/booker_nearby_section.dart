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
import '../../providers/location_provider.dart';
import '../../providers/nearby_sessions_provider.dart';
import '../helpers/sector_display_helper.dart';

/// Section "A proximite" avec gestion des etats loading/erreur/vide/donnees
class BookerNearbySection extends ConsumerWidget {
  const BookerNearbySection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final locationAsync = ref.watch(userLocationProvider);
    final nearbyAsync = ref.watch(nearbySessionsProvider);
    final colors = AppColors.of(context);

    // Permission refusee ou erreur GPS
    if (locationAsync.value == null && !locationAsync.isLoading) {
      return BmCard(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.location_off_outlined,
                    size: 40, color: colors.textTertiary),
                const SizedBox(height: AppDimensions.gap12),
                Text(l10n.locationDeniedMessage,
                    style: AppTextStyles.secondary(context),
                    textAlign: TextAlign.center),
              ],
            ),
          ),
        ),
      );
    }

    // Chargement
    if (locationAsync.isLoading || nearbyAsync.isLoading) {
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

    // Erreur Firestore
    if (nearbyAsync.hasError) {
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
                onPressed: () => ref.invalidate(nearbySessionsProvider),
              ),
            ],
          ),
        ),
      );
    }

    // Liste vide
    final sessions = nearbyAsync.value ?? [];
    if (sessions.isEmpty) {
      return BmCard(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.explore_outlined,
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
    return Column(
      children: sessions.map((nearby) {
        final session = nearby.session;
        final distanceStr = nearby.distanceKm.toStringAsFixed(1);
        return BmSessionItem(
          title: session.name,
          meta: l10n.kmAway(distanceStr),
          icon: Icon(
            SectorDisplayHelper.sectorIcon(session.sector),
            color: AppColors.blue,
            size: AppDimensions.iconLg,
          ),
          onTap: () =>
              context.push('${RouteNames.sessionPage}/${session.id}'),
        );
      }).toList(),
    );
  }
}
