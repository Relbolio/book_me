import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../config/routes/route_names.dart';
import '../../../../config/theme/app_colors.dart';
import '../../../../config/theme/app_dimensions.dart';
import '../../../../config/theme/app_text_styles.dart';
import '../../../../core/extensions/context_ext.dart';
import '../../../../shared/widgets/cards/bm_card.dart';
import '../../../../shared/widgets/cards/bm_session_item.dart';
import '../../providers/location_provider.dart';
import '../../providers/nearby_sessions_provider.dart';
import '../helpers/sector_display_helper.dart';

/// Section "A proximite" avec gestion de la permission GPS
class BookerNearbySection extends ConsumerWidget {
  const BookerNearbySection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final locationAsync = ref.watch(userLocationProvider);
    final nearbyAsync = ref.watch(nearbySessionsProvider);
    final colors = AppColors.of(context);

    // Permission refusee ou erreur
    if (locationAsync.value == null && !locationAsync.isLoading) {
      return BmCard(
        child: Row(
          children: [
            Icon(Icons.location_off_outlined,
                color: colors.textTertiary, size: AppDimensions.iconXxl),
            const SizedBox(width: AppDimensions.gap12),
            Expanded(
              child: Text(
                l10n.locationDeniedMessage,
                style: AppTextStyles.bodySm(context),
              ),
            ),
          ],
        ),
      );
    }

    // Chargement
    if (locationAsync.isLoading || nearbyAsync.isLoading) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(AppDimensions.gap16),
          child: CircularProgressIndicator(strokeWidth: 2),
        ),
      );
    }

    final sessions = nearbyAsync.value ?? [];
    if (sessions.isEmpty) {
      return Padding(
        padding: const EdgeInsets.only(bottom: AppDimensions.gap16),
        child: Text(l10n.noResults, style: AppTextStyles.bodySm(context)),
      );
    }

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
