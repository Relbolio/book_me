import '../../enums/enums.dart';
import '../sector_config.dart';

/// Configuration sectorielle — Beaute
class BeauteSectorConfig extends SectorConfig {
  const BeauteSectorConfig();

  @override
  Sector get sector => Sector.beaute;

  @override
  ServiceLabels get serviceLabels => const ServiceLabels(
    nameLabelKey: 'sectorBeauteServiceName',
    namePlaceholderKey: 'sectorBeauteServiceNameHint',
    descriptionLabelKey: 'sectorBeauteServiceDesc',
    descriptionPlaceholderKey: 'sectorBeauteServiceDescHint',
  );

  @override
  List<ServiceFieldConfig> get serviceFields => const [
    ServiceFieldConfig(
      key: 'durationMinutes',
      labelKey: 'sectorBeauteDuration',
      placeholderKey: 'sectorBeauteDurationHint',
      type: FieldType.number,
      isRequired: true,
    ),
    ServiceFieldConfig(
      key: 'price',
      labelKey: 'sectorBeautePrice',
      placeholderKey: 'sectorBeautePriceHint',
      type: FieldType.number,
      isRequired: true,
    ),
    ServiceFieldConfig(
      key: 'isCombinable',
      labelKey: 'sectorBeauteCombinable',
      placeholderKey: 'sectorBeauteCombinableHint',
      type: FieldType.toggle,
    ),
  ];

  @override
  ScheduleType get scheduleType => ScheduleType.weekly;

  @override
  int get defaultCapacity => 1;

  @override
  bool get isCapacityForced => false;

  @override
  int? get forcedCapacity => null;

  @override
  PricingMode get pricingMode => PricingMode.fixed;

  @override
  bool get supportsPauseBetween => true;
}
