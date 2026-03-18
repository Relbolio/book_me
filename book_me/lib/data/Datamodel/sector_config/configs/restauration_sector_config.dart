import '../../enums/enums.dart';
import '../sector_config.dart';

/// Configuration sectorielle — Restauration
class RestaurationSectorConfig extends SectorConfig {
  const RestaurationSectorConfig();

  @override
  Sector get sector => Sector.restauration;

  @override
  ServiceLabels get serviceLabels => const ServiceLabels(
    nameLabelKey: 'sectorRestaurationServiceName',
    namePlaceholderKey: 'sectorRestaurationServiceNameHint',
    descriptionLabelKey: 'sectorRestaurationServiceDesc',
    descriptionPlaceholderKey: 'sectorRestaurationServiceDescHint',
  );

  @override
  List<ServiceFieldConfig> get serviceFields => const [
    ServiceFieldConfig(
      key: 'covers',
      labelKey: 'sectorRestaurationCovers',
      placeholderKey: 'sectorRestaurationCoversHint',
      type: FieldType.number,
      isRequired: true,
    ),
    ServiceFieldConfig(
      key: 'menuDescription',
      labelKey: 'sectorRestaurationMenu',
      placeholderKey: 'sectorRestaurationMenuHint',
      type: FieldType.text,
    ),
    ServiceFieldConfig(
      key: 'pricePerPerson',
      labelKey: 'sectorRestaurationPricePerPerson',
      placeholderKey: 'sectorRestaurationPricePerPersonHint',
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
  PricingMode get pricingMode => PricingMode.perPerson;
}
