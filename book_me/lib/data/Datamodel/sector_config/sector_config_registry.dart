import '../enums/enums.dart';
import 'sector_config.dart';
import 'configs/hotellerie_sector_config.dart';
import 'configs/restauration_sector_config.dart';
import 'configs/medical_sector_config.dart';
import 'configs/beaute_sector_config.dart';
import 'configs/sport_sector_config.dart';
import 'configs/formation_sector_config.dart';
import 'configs/conseil_sector_config.dart';
import 'configs/services_domicile_sector_config.dart';
import 'configs/tourisme_sector_config.dart';

/// Registry centralise Sector → SectorConfig
class SectorConfigRegistry {
  SectorConfigRegistry._();

  static const _configs = <Sector, SectorConfig>{
    Sector.hotellerie: HotellerieSectorConfig(),
    Sector.restauration: RestaurationSectorConfig(),
    Sector.medical: MedicalSectorConfig(),
    Sector.beaute: BeauteSectorConfig(),
    Sector.sport: SportSectorConfig(),
    Sector.formation: FormationSectorConfig(),
    Sector.conseil: ConseilSectorConfig(),
    Sector.servicesDomicile: ServicesDomicileSectorConfig(),
    Sector.tourisme: TourismeSectorConfig(),
  };

  /// Retourne le SectorConfig pour un secteur donne
  static SectorConfig getConfig(Sector sector) {
    return _configs[sector]!;
  }
}
