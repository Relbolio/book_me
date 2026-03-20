import 'package:book_me/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../../config/theme/app_colors.dart';
import '../../../../../config/theme/app_dimensions.dart';
import '../../../../../config/theme/app_text_styles.dart';
import '../../../../../core/extensions/context_ext.dart';
import '../../../../../data/Datamodel/enums/enums.dart';
import '../../../../../data/Datamodel/models/session.dart';
import '../../../../../data/Datamodel/sector_config/sector_config.dart';
import '../../../../../shared/widgets/cards/bm_card.dart';
import '../../../../../shared/widgets/feedback/bm_badge.dart';
import '../../../../../shared/widgets/feedback/bm_fill_rate_bar.dart';
import '../../helpers/sector_display_helper.dart';

/// Carte d'en-tête de la session — statut, nom, métadonnées, taux remplissage.
class SessionHeaderCard extends StatelessWidget {
  const SessionHeaderCard({
    super.key,
    required this.session,
    required this.sectorConfig,
  });

  final Session session;
  final SectorConfig sectorConfig;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).languageCode;
    final dateFormatter = DateFormat('dd MMM yyyy', locale);

    final isPublished = session.status == SessionStatus.published;
    final locationLabel = switch (session.reservationType) {
      ReservationType.enLigne => l10n.onlineLabel,
      ReservationType.hybride => l10n.hybridLabel,
      ReservationType.presentiel => l10n.inPersonLabel,
    };

    return BmCard(
      borderLeft: AppColors.blue,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Statut + date de création ─────────────────
          Row(
            children: [
              BmBadge(
                label: isPublished ? l10n.sessionActive : l10n.sessionDraft,
                variant: isPublished ? BmBadgeVariant.green : BmBadgeVariant.amber,
              ),
              const Spacer(),
              Text(
                l10n.sessionCreatedOn(dateFormatter.format(session.createdAt)),
                style: AppTextStyles.bodyXs(context),
              ),
            ],
          ),
          const SizedBox(height: AppDimensions.gap12),

          // ── Nom de la session ─────────────────────────
          Text(
            session.name,
            style: AppTextStyles.h2(context).copyWith(fontSize: 18),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: AppDimensions.gap16),

          // ── Grille métadonnées 3 colonnes ─────────────
          Row(
            children: [
              Expanded(
                child: _MetaCell(
                  label: l10n.dateLabel,
                  value: SectorDisplayHelper.getScheduleDescription(
                    session, sectorConfig, l10n,
                  ),
                ),
              ),
              Expanded(
                child: _MetaCell(
                  label: l10n.scheduleLabel,
                  value: _scheduleTypeName(sectorConfig.scheduleType, l10n),
                ),
              ),
              Expanded(
                child: _MetaCell(
                  label: l10n.locationLabel,
                  value: locationLabel,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppDimensions.gap16),

          // ── Taux de remplissage ───────────────────────
          BmFillRateBar(
            label: SectorDisplayHelper.getFillRateLabel(session.sector, l10n),
            current: 0,
            total: session.capacityPerSlot,
          ),
        ],
      ),
    );
  }
}

String _scheduleTypeName(ScheduleType type, AppLocalizations l10n) {
  return switch (type) {
    ScheduleType.weekly => l10n.summaryScheduleWeekly,
    ScheduleType.continuous => l10n.summaryScheduleContinuous,
    ScheduleType.largePlages => l10n.summaryScheduleLargePlages,
    ScheduleType.specificDates => l10n.summaryScheduleSpecificDates,
  };
}

/// Cellule de métadonnée — label xs + valeur body medium.
class _MetaCell extends StatelessWidget {
  const _MetaCell({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppTextStyles.bodyXs(context)),
        const SizedBox(height: AppDimensions.gap4),
        Text(
          value,
          style: AppTextStyles.bodySm(context).copyWith(
            fontWeight: FontWeight.w600,
            color: AppColors.of(context).textPrimary,
          ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}
