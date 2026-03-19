import '../../enums/enums.dart';
import '../sector_config.dart';

/// Configuration sectorielle — Hotellerie
class HotellerieSectorConfig extends SectorConfig {
  const HotellerieSectorConfig();

  @override
  Sector get sector => Sector.hotellerie;

  @override
  ServiceLabels get serviceLabels => const ServiceLabels(
    nameLabelKey: 'sectorHotellerieServiceName',
    namePlaceholderKey: 'sectorHotellerieServiceNameHint',
    descriptionLabelKey: 'sectorHotellerieServiceDesc',
    descriptionPlaceholderKey: 'sectorHotellerieServiceDescHint',
  );

  @override
  List<ServiceFieldConfig> get serviceFields => const [
    ServiceFieldConfig(
      key: 'roomType',
      labelKey: 'sectorHotellerieRoomType',
      placeholderKey: 'sectorHotellerieRoomTypeHint',
      type: FieldType.text,
      isRequired: true,
    ),
    ServiceFieldConfig(
      key: 'capacityPerRoom',
      labelKey: 'sectorHotellerieCapacityPerRoom',
      placeholderKey: 'sectorHotellerieCapacityPerRoomHint',
      type: FieldType.number,
      isRequired: true,
    ),
    ServiceFieldConfig(
      key: 'pricePerNight',
      labelKey: 'sectorHotelleriePricePerNight',
      placeholderKey: 'sectorHotelleriePricePerNightHint',
      type: FieldType.number,
      isRequired: true,
    ),
  ];

  @override
  ScheduleType get scheduleType => ScheduleType.continuous;

  @override
  int get defaultCapacity => 1;

  @override
  bool get isCapacityForced => false;

  @override
  int? get forcedCapacity => null;

  @override
  PricingMode get pricingMode => PricingMode.perNight;
}
