import 'dart:io';

import 'package:flutter/material.dart';

import '../../../../../../config/theme/app_colors.dart';
import '../../../../../../config/theme/app_dimensions.dart';
import '../../../../../../config/theme/app_text_styles.dart';
import '../../../../../../core/extensions/context_ext.dart';
import '../../../../../../data/Datamodel/enums/enums.dart';
import '../../../../../../shared/widgets/buttons/bm_ghost_button.dart';
import '../../../../../../shared/widgets/cards/bm_card.dart';

/// Résolution du nom de secteur via l10n
String _resolveSectorLabel(BuildContext context, Sector sector) {
  final l = context.l10n;
  switch (sector) {
    case Sector.hotellerie: return l.sectorHotellerie;
    case Sector.restauration: return l.sectorRestauration;
    case Sector.medical: return l.sectorMedical;
    case Sector.beaute: return l.sectorBeaute;
    case Sector.sport: return l.sectorSport;
    case Sector.formation: return l.sectorFormation;
    case Sector.conseil: return l.sectorConseil;
    case Sector.servicesDomicile: return l.sectorDomicile;
    case Sector.tourisme: return l.sectorTourisme;
  }
}

/// Section 1 du récapitulatif — Informations générales
class SummaryInfoSection extends StatelessWidget {
  const SummaryInfoSection({
    super.key,
    required this.sessionName,
    required this.description,
    required this.coverImagePath,
    required this.sector,
    required this.onEdit,
  });

  final String sessionName;
  final String description;
  final String? coverImagePath;
  final Sector sector;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final l = context.l10n;

    return BmCard(
      borderLeft: AppColors.blue,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(l.summaryInfoSection, style: AppTextStyles.h3(context)),
              BmGhostButton(label: l.summaryModify, onPressed: onEdit, isSmall: true),
            ],
          ),
          const SizedBox(height: AppDimensions.gap12),
          if (coverImagePath != null) ...[
            ClipRRect(
              borderRadius: BorderRadius.circular(AppDimensions.radiusSm),
              child: Image.file(
                File(coverImagePath!),
                height: 80,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: AppDimensions.gap10),
          ],
          _SummaryRow(
            label: l.sessionNameLabel,
            value: sessionName.isNotEmpty ? sessionName : '—',
            valueStyle: AppTextStyles.bodySemibold(context),
          ),
          const SizedBox(height: AppDimensions.gap8),
          _SummaryRow(
            label: l.sessionDescLabel,
            value: description.isNotEmpty ? description : '—',
            maxLines: 2,
          ),
          const SizedBox(height: AppDimensions.gap8),
          _SummaryRow(
            label: l.summarySector,
            value: _resolveSectorLabel(context, sector),
          ),
          if (coverImagePath == null) ...[
            const SizedBox(height: AppDimensions.gap8),
            Text(
              l.summaryNoCoverImage,
              style: AppTextStyles.bodyXs(context).copyWith(
                color: colors.textTertiary,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Ligne label / valeur réutilisable dans les sections summary
class _SummaryRow extends StatelessWidget {
  const _SummaryRow({
    required this.label,
    required this.value,
    this.valueStyle,
    this.maxLines,
  });

  final String label;
  final String value;
  final TextStyle? valueStyle;
  final int? maxLines;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppTextStyles.bodySm(context)),
        const SizedBox(height: AppDimensions.gap4),
        Text(
          value,
          style: valueStyle ?? AppTextStyles.bodyMedium(context),
          maxLines: maxLines,
          overflow: maxLines != null ? TextOverflow.ellipsis : null,
        ),
      ],
    );
  }
}
