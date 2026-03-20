import 'package:flutter/material.dart';

import '../../../../../config/theme/app_colors.dart';
import '../../../../../config/theme/app_dimensions.dart';
import '../../../../../core/extensions/context_ext.dart';
import '../../../../../data/Datamodel/models/service.dart';
import '../../../../../data/Datamodel/sector_config/sector_config.dart';
import '../../../../../shared/widgets/cards/bm_session_item.dart';
import '../../../../../shared/widgets/layout/bm_section_header.dart';
import '../../helpers/sector_display_helper.dart';

/// Section liste des services d'une session — titre + items sectoriels.
class SessionServicesSection extends StatelessWidget {
  const SessionServicesSection({
    super.key,
    required this.services,
    required this.sectorConfig,
  });

  final List<Service> services;
  final SectorConfig sectorConfig;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        BmSectionHeader(title: l10n.servicesSection),
        ...services.map(
          (service) => BmSessionItem(
            title: service.name,
            meta: SectorDisplayHelper.getServiceMetadata(service, sectorConfig, l10n),
            price: SectorDisplayHelper.formatServicePrice(
              service, sectorConfig, l10n,
            ),
            icon: Icon(
              SectorDisplayHelper.getSectorIcon(sectorConfig.sector),
              color: AppColors.blue,
              size: AppDimensions.iconLg,
            ),
          ),
        ),
      ],
    );
  }
}
