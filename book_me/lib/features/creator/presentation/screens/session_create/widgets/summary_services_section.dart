import 'package:flutter/material.dart';

import '../../../../../../config/theme/app_colors.dart';
import '../../../../../../config/theme/app_dimensions.dart';
import '../../../../../../config/theme/app_text_styles.dart';
import '../../../../../../core/extensions/context_ext.dart';
import '../../../../../../data/Datamodel/sector_config/sector_config.dart';
import '../../../../../../shared/widgets/buttons/bm_ghost_button.dart';
import '../../../../../../shared/widgets/cards/bm_card.dart';
import '../../../../../creator/providers/session_draft_provider.dart';
import 'l10n_key_resolver.dart';

/// Section 2 du récapitulatif — Services
class SummaryServicesSection extends StatelessWidget {
  const SummaryServicesSection({
    super.key,
    required this.services,
    required this.sectorConfig,
    required this.onEdit,
  });

  final List<DraftService> services;
  final SectorConfig sectorConfig;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;

    return BmCard(
      borderLeft: AppColors.blue,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(l.summaryServicesSection, style: AppTextStyles.h3(context)),
              BmGhostButton(label: l.summaryModify, onPressed: onEdit, isSmall: true),
            ],
          ),
          const SizedBox(height: AppDimensions.gap4),
          Text(
            l.serviceCount(services.length.toString()),
            style: AppTextStyles.bodySm(context),
          ),
          if (services.isNotEmpty) ...[
            const SizedBox(height: AppDimensions.gap12),
            ...services.map((s) => _ServiceRow(
              service: s,
              sectorConfig: sectorConfig,
            )),
          ],
        ],
      ),
    );
  }
}

class _ServiceRow extends StatelessWidget {
  const _ServiceRow({required this.service, required this.sectorConfig});

  final DraftService service;
  final SectorConfig sectorConfig;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final l = context.l10n;

    // Résoudre les champs clés (prix, durée) via le config sectoriel
    final keyFields = sectorConfig.serviceFields
        .where((f) => f.isRequired && service.sectorData.containsKey(f.key))
        .take(2)
        .toList();

    return Padding(
      padding: const EdgeInsets.only(bottom: AppDimensions.gap10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 3,
            height: 40,
            decoration: BoxDecoration(
              color: colors.blueDim,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: AppDimensions.gap10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  service.name.isNotEmpty ? service.name : '—',
                  style: AppTextStyles.bodyMedium(context),
                ),
                if (keyFields.isNotEmpty) ...[
                  const SizedBox(height: AppDimensions.gap4),
                  Wrap(
                    spacing: AppDimensions.gap12,
                    children: keyFields.map((f) {
                      final label = resolveL10nKey(l, f.labelKey);
                      final rawValue = service.sectorData[f.key];
                      // Traduire les valeurs select (cle i18n → texte)
                      final displayValue = (f.type == FieldType.select &&
                              rawValue is String)
                          ? resolveL10nKey(l, rawValue)
                          : rawValue ?? '—';
                      return Text(
                        '$label: $displayValue',
                        style: AppTextStyles.bodyXs(context),
                      );
                    }).toList(),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
