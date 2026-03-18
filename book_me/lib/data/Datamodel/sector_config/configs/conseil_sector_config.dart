import '../../enums/enums.dart';
import '../sector_config.dart';

/// Configuration sectorielle — Conseil
class ConseilSectorConfig extends SectorConfig {
  const ConseilSectorConfig();

  @override
  Sector get sector => Sector.conseil;

  @override
  ServiceLabels get serviceLabels => const ServiceLabels(
    nameLabelKey: 'sectorConseilServiceName',
    namePlaceholderKey: 'sectorConseilServiceNameHint',
    descriptionLabelKey: 'sectorConseilServiceDesc',
    descriptionPlaceholderKey: 'sectorConseilServiceDescHint',
  );

  @override
  List<ServiceFieldConfig> get serviceFields => const [
    ServiceFieldConfig(
      key: 'pricingType',
      labelKey: 'sectorConseilPricingType',
      placeholderKey: 'sectorConseilPricingTypeHint',
      type: FieldType.select,
      isRequired: true,
      optionKeys: [
        'sectorConseilPricingHourly',
        'sectorConseilPricingFlat',
      ],
    ),
    ServiceFieldConfig(
      key: 'durationMinutes',
      labelKey: 'sectorConseilDuration',
      placeholderKey: 'sectorConseilDurationHint',
      type: FieldType.select,
      isRequired: true,
      optionKeys: [
        'sectorConseilDuration30',
        'sectorConseilDuration60',
        'sectorConseilDuration90',
        'sectorConseilDuration120',
      ],
    ),
    ServiceFieldConfig(
      key: 'price',
      labelKey: 'sectorConseilPrice',
      placeholderKey: 'sectorConseilPriceHint',
      type: FieldType.number,
      isRequired: true,
    ),
  ];

  @override
  ScheduleType get scheduleType => ScheduleType.weekly;

  @override
  int get defaultCapacity => 1;

  @override
  bool get isCapacityForced => true;

  @override
  int? get forcedCapacity => 1;

  @override
  PricingMode get pricingMode => PricingMode.hourly;
}
