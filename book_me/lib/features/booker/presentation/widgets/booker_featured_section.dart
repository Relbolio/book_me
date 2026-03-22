import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../config/routes/route_names.dart';
import '../../../../config/theme/app_dimensions.dart';
import '../../../../config/theme/app_text_styles.dart';
import '../../../../core/extensions/context_ext.dart';
import '../../../../shared/widgets/cards/bm_featured_session_card.dart';
import '../../providers/featured_sessions_provider.dart';
import '../helpers/sector_display_helper.dart';

/// Section "En vedette" — liste horizontale de cartes
class BookerFeaturedSection extends ConsumerWidget {
  const BookerFeaturedSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final featuredAsync = ref.watch(featuredSessionsProvider);

    if (featuredAsync.isLoading) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(AppDimensions.gap16),
          child: CircularProgressIndicator(strokeWidth: 2),
        ),
      );
    }

    final sessions = featuredAsync.value ?? [];
    if (sessions.isEmpty) {
      return Padding(
        padding: const EdgeInsets.only(bottom: AppDimensions.gap16),
        child: Text(l10n.noResults, style: AppTextStyles.bodySm(context)),
      );
    }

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
          return BmFeaturedSessionCard(
            title: session.name,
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
