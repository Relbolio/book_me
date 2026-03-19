import '../../enums/enums.dart';
import '../sector_config.dart';

/// Configuration sectorielle — Formation
class FormationSectorConfig extends SectorConfig {
  const FormationSectorConfig();

  @override
  Sector get sector => Sector.formation;

  @override
  ServiceLabels get serviceLabels => const ServiceLabels(
    nameLabelKey: 'sectorFormationServiceName',
    namePlaceholderKey: 'sectorFormationServiceNameHint',
    descriptionLabelKey: 'sectorFormationServiceDesc',
    descriptionPlaceholderKey: 'sectorFormationServiceDescHint',
  );

  @override
  List<ServiceFieldConfig> get serviceFields => const [
    ServiceFieldConfig(
      key: 'format',
      labelKey: 'sectorFormationFormat',
      placeholderKey: 'sectorFormationFormatHint',
      type: FieldType.select,
      isRequired: true,
      optionKeys: [
        'sectorFormationFormatOnline',
        'sectorFormationFormatInPerson',
        'sectorFormationFormatHybrid',
      ],
    ),
    ServiceFieldConfig(
      key: 'durationMinutes',
      labelKey: 'sectorFormationDuration',
      placeholderKey: 'sectorFormationDurationHint',
      type: FieldType.number,
      isRequired: true,
    ),
    ServiceFieldConfig(
      key: 'materials',
      labelKey: 'sectorFormationMaterials',
      placeholderKey: 'sectorFormationMaterialsHint',
      type: FieldType.text,
    ),
    ServiceFieldConfig(
      key: 'price',
      labelKey: 'sectorFormationPrice',
      placeholderKey: 'sectorFormationPriceHint',
      type: FieldType.number,
      isRequired: true,
    ),
  ];

  @override
  ScheduleType get scheduleType => ScheduleType.weekly;

  @override
  int get defaultCapacity => 10;

  @override
  bool get isCapacityForced => false;

  @override
  int? get forcedCapacity => null;

  @override
  PricingMode get pricingMode => PricingMode.fixed;

  @override
  bool get supportsRecurrence => true;
}
