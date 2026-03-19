import '../../enums/enums.dart';
import '../sector_config.dart';

/// Configuration sectorielle — Tourisme
class TourismeSectorConfig extends SectorConfig {
  const TourismeSectorConfig();

  @override
  Sector get sector => Sector.tourisme;

  @override
  ServiceLabels get serviceLabels => const ServiceLabels(
    nameLabelKey: 'sectorTourismeServiceName',
    namePlaceholderKey: 'sectorTourismeServiceNameHint',
    descriptionLabelKey: 'sectorTourismeServiceDesc',
    descriptionPlaceholderKey: 'sectorTourismeServiceDescHint',
  );

  @override
  List<ServiceFieldConfig> get serviceFields => const [
    ServiceFieldConfig(
      key: 'groupCapacity',
      labelKey: 'sectorTourismeGroupCapacity',
      placeholderKey: 'sectorTourismeGroupCapacityHint',
      type: FieldType.number,
      isRequired: true,
    ),
    ServiceFieldConfig(
      key: 'pricePerPerson',
      labelKey: 'sectorTourismePricePerPerson',
      placeholderKey: 'sectorTourismePricePerPersonHint',
      type: FieldType.number,
      isRequired: true,
    ),
    ServiceFieldConfig(
      key: 'conditions',
      labelKey: 'sectorTourismeConditions',
      placeholderKey: 'sectorTourismeConditionsHint',
      type: FieldType.text,
    ),
    ServiceFieldConfig(
      key: 'meetingPoint',
      labelKey: 'sectorTourismeMeetingPoint',
      placeholderKey: 'sectorTourismeMeetingPointHint',
      type: FieldType.text,
    ),
  ];

  @override
  ScheduleType get scheduleType => ScheduleType.specificDates;

  @override
  int get defaultCapacity => 15;

  @override
  bool get isCapacityForced => false;

  @override
  int? get forcedCapacity => null;

  @override
  PricingMode get pricingMode => PricingMode.perGroup;
}
