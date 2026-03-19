import '../../enums/enums.dart';
import '../sector_config.dart';

/// Configuration sectorielle — Sport
class SportSectorConfig extends SectorConfig {
  const SportSectorConfig();

  @override
  Sector get sector => Sector.sport;

  @override
  ServiceLabels get serviceLabels => const ServiceLabels(
    nameLabelKey: 'sectorSportServiceName',
    namePlaceholderKey: 'sectorSportServiceNameHint',
    descriptionLabelKey: 'sectorSportServiceDesc',
    descriptionPlaceholderKey: 'sectorSportServiceDescHint',
  );

  @override
  List<ServiceFieldConfig> get serviceFields => const [
    ServiceFieldConfig(
      key: 'sessionType',
      labelKey: 'sectorSportType',
      placeholderKey: 'sectorSportTypeHint',
      type: FieldType.select,
      isRequired: true,
      optionKeys: [
        'sectorSportTypeIndividual',
        'sectorSportTypeGroup',
        'sectorSportTypeCoaching',
        'sectorSportTypeTrial',
        'sectorSportTypeIntensive',
      ],
    ),
    ServiceFieldConfig(
      key: 'durationMinutes',
      labelKey: 'sectorSportDuration',
      placeholderKey: 'sectorSportDurationHint',
      type: FieldType.number,
      isRequired: true,
    ),
    ServiceFieldConfig(
      key: 'price',
      labelKey: 'sectorSportPrice',
      placeholderKey: 'sectorSportPriceHint',
      type: FieldType.number,
      isRequired: true,
    ),
  ];

  @override
  ScheduleType get scheduleType => ScheduleType.weekly;

  @override
  int get defaultCapacity => 20;

  @override
  bool get isCapacityForced => false;

  @override
  int? get forcedCapacity => null;

  @override
  PricingMode get pricingMode => PricingMode.fixed;

  @override
  bool get supportsRecurrence => true;
}
