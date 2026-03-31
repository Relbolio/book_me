import 'package:flutter/material.dart';
import 'package:book_me/l10n/app_localizations.dart';

import '../../../../config/theme/app_colors.dart';
import '../../../../data/Datamodel/enums/sector.dart';
import '../../../../data/Datamodel/sector_config/sector_config.dart';
import '../../../../data/Datamodel/sector_config/sector_config_registry.dart';

/// Helper d'affichage specifique par secteur
class SectorDisplayHelper {
  SectorDisplayHelper._();

  /// Emoji associe au secteur
  static String sectorEmoji(Sector sector) => switch (sector) {
        Sector.hotellerie => '\u{1F3E8}',
        Sector.restauration => '\u{1F37D}',
        Sector.medical => '\u{1F3E5}',
        Sector.beaute => '\u{1F484}',
        Sector.sport => '\u{26BD}',
        Sector.formation => '\u{1F4DA}',
        Sector.conseil => '\u{1F4BC}',
        Sector.servicesDomicile => '\u{1F527}',
        Sector.tourisme => '\u{2708}',
      };

  /// Couleur dim du fond d'icone par secteur
  static Color sectorIconBgColor(Sector sector, AppColorsScheme colors) =>
      switch (sector) {
        Sector.beaute => colors.amberDim,
        Sector.medical => colors.greenDim,
        Sector.restauration => colors.redDim,
        Sector.formation || Sector.conseil => colors.blueDim,
        Sector.hotellerie => colors.blueDim,
        Sector.sport => colors.greenDim,
        Sector.servicesDomicile => colors.amberDim,
        Sector.tourisme => colors.blueDim,
      };

  /// IconData Material associe au secteur
  static IconData sectorIcon(Sector sector) => switch (sector) {
        Sector.hotellerie => Icons.hotel_outlined,
        Sector.restauration => Icons.restaurant_outlined,
        Sector.medical => Icons.local_hospital_outlined,
        Sector.beaute => Icons.spa_outlined,
        Sector.sport => Icons.fitness_center_outlined,
        Sector.formation => Icons.school_outlined,
        Sector.conseil => Icons.business_center_outlined,
        Sector.servicesDomicile => Icons.home_repair_service_outlined,
        Sector.tourisme => Icons.flight_outlined,
      };

  /// Label prix formate selon le secteur
  static String sectorPriceLabel(
    Sector sector,
    int? price,
    AppLocalizations l10n,
  ) {
    if (price == null || price == 0) return l10n.free;

    final priceStr = price.toString();
    final config = SectorConfigRegistry.getConfig(sector);

    return switch (config.pricingMode) {
      PricingMode.perNight => l10n.pricePerNight(priceStr),
      PricingMode.perPerson => l10n.pricePerPerson(priceStr),
      PricingMode.perGroup => l10n.pricePerGroup(priceStr),
      PricingMode.hourly => l10n.pricePerHour(priceStr),
      PricingMode.quote => l10n.priceOnQuote,
      PricingMode.fixed => l10n.priceFixed(priceStr),
    };
  }

  /// Nom localise du secteur
  static String sectorName(Sector sector, AppLocalizations l10n) =>
      switch (sector) {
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
