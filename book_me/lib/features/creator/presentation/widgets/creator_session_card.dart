import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../config/theme/app_colors.dart';
import '../../../../config/theme/app_dimensions.dart';
import '../../../../config/theme/app_text_styles.dart';
import '../../../../core/extensions/context_ext.dart';
import '../../../../data/Datamodel/enums/sector.dart';
import '../../../../data/Datamodel/enums/session_status.dart';
import '../../../../data/Datamodel/models/session.dart';
import '../../../../shared/widgets/feedback/bm_badge.dart';
import 'creator_session_card_thumbnail.dart';

/// Carte cliquable d'une session dans le tableau de bord créateur.
/// Affiche miniature, nom, badges secteur + statut, date.
class CreatorSessionCard extends StatelessWidget {
  const CreatorSessionCard({
    super.key,
    required this.session,
    required this.onTap,
  });

  final Session session;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).toString();
    final fmt = DateFormat('d MMM yyyy', locale);
    final isArchived = session.status == SessionStatus.archived;

    final dateLabel = session.status == SessionStatus.published &&
            session.publishedAt != null
        ? l10n.sessionPublishedOn(fmt.format(session.publishedAt!))
        : l10n.sessionCreatedOn(fmt.format(session.createdAt));

    final statusVariant = switch (session.status) {
      SessionStatus.published => BmBadgeVariant.green,
      SessionStatus.draft => BmBadgeVariant.amber,
      SessionStatus.archived => BmBadgeVariant.blue,
    };

    final statusLabel = switch (session.status) {
      SessionStatus.published => l10n.statusPublished,
      SessionStatus.draft => l10n.statusDraft,
      SessionStatus.archived => l10n.statusArchived,
    };

    final sectorLabel = _sectorLabel(context);

    return GestureDetector(
      onTap: onTap,
      child: Opacity(
        opacity: isArchived ? 0.5 : 1.0,
        child: Container(
          padding: const EdgeInsets.all(AppDimensions.gap12),
          margin: const EdgeInsets.only(bottom: AppDimensions.itemGap),
          decoration: BoxDecoration(
            color: colors.surface,
            borderRadius: BorderRadius.circular(AppDimensions.radiusSm),
            border: Border.all(color: colors.glassBorder),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CreatorSessionThumbnail(session: session),
              const SizedBox(width: AppDimensions.gap12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      session.name,
                      style: AppTextStyles.bodySemibold(context),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: AppDimensions.gap4),
                    Row(
                      children: [
                        BmBadge(label: sectorLabel, variant: BmBadgeVariant.blue),
                        const SizedBox(width: AppDimensions.gap6),
                        BmBadge(label: statusLabel, variant: statusVariant),
                      ],
                    ),
                    const SizedBox(height: AppDimensions.gap4),
                    Text(dateLabel, style: AppTextStyles.bodyXs(context)),
                  ],
                ),
              ),
              const SizedBox(width: AppDimensions.gap8),
              Icon(
                Icons.chevron_right,
                size: AppDimensions.iconMd,
                color: colors.textTertiary,
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _sectorLabel(BuildContext context) {
    final l10n = context.l10n;
    return switch (session.sector) {
      Sector.hotellerie => l10n.sectorHotellerie,
      Sector.restauration => l10n.sectorRestauration,
      Sector.medical => l10n.sectorMedical,
      Sector.beaute => l10n.sectorBeaute,
      Sector.sport => l10n.sectorSport,
      Sector.formation => l10n.sectorFormation,
      Sector.conseil => l10n.sectorConseil,
      Sector.servicesDomicile => l10n.sectorServicesDomicile,
      Sector.tourisme => l10n.sectorTourisme,
    };
  }
}
