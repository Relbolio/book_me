import 'package:flutter/material.dart';

import '../../../../config/theme/app_colors.dart';
import '../../../../config/theme/app_dimensions.dart';
import '../../../../data/Datamodel/enums/sector.dart';
import '../../../../data/Datamodel/models/session.dart';

/// Miniature carrée 42×42 d'une session — image de couverture ou icône secteur.
class CreatorSessionThumbnail extends StatelessWidget {
  const CreatorSessionThumbnail({super.key, required this.session});

  final Session session;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final coverUrl = session.coverImageUrl;

    return ClipRRect(
      borderRadius: BorderRadius.circular(AppDimensions.radiusXs),
      child: Container(
        width: AppDimensions.sessionIconSize,
        height: AppDimensions.sessionIconSize,
        color: colors.blueDim,
        child: coverUrl != null
            ? Image.network(
                coverUrl,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => _SectorIcon(sector: session.sector),
              )
            : _SectorIcon(sector: session.sector),
      ),
    );
  }
}

class _SectorIcon extends StatelessWidget {
  const _SectorIcon({required this.sector});

  final Sector sector;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Icon(
        _iconForSector(sector),
        color: AppColors.blue,
        size: AppDimensions.iconLg,
      ),
    );
  }

  static IconData _iconForSector(Sector sector) => switch (sector) {
        Sector.hotellerie => Icons.hotel_outlined,
        Sector.restauration => Icons.restaurant_outlined,
        Sector.medical => Icons.local_hospital_outlined,
        Sector.beaute => Icons.spa_outlined,
        Sector.sport => Icons.fitness_center_outlined,
        Sector.formation => Icons.school_outlined,
        Sector.conseil => Icons.business_center_outlined,
        Sector.servicesDomicile => Icons.home_repair_service_outlined,
        Sector.tourisme => Icons.tour_outlined,
      };
}
