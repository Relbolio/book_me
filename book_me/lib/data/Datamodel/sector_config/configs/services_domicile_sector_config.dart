import '../../enums/enums.dart';
import '../sector_config.dart';

/// Configuration sectorielle — Services a Domicile
class ServicesDomicileSectorConfig extends SectorConfig {
  const ServicesDomicileSectorConfig();

  @override
  Sector get sector => Sector.servicesDomicile;

  @override
  ServiceLabels get serviceLabels => const ServiceLabels(
    nameLabelKey: 'sectorDomicileServiceName',
    namePlaceholderKey: 'sectorDomicileServiceNameHint',
    descriptionLabelKey: 'sectorDomicileServiceDesc',
    descriptionPlaceholderKey: 'sectorDomicileServiceDescHint',
  );

  @override
  List<ServiceFieldConfig> get serviceFields => const [
    ServiceFieldConfig(
      key: 'timeSlotType',
      labelKey: 'sectorDomicileTimeSlot',
      placeholderKey: 'sectorDomicileTimeSlotHint',
      type: FieldType.select,
      isRequired: true,
      optionKeys: [
        'sectorDomicileMorning',
        'sectorDomicileAfternoon',
        'sectorDomicileFullDay',
      ],
    ),
    ServiceFieldConfig(
      key: 'isQuoteOnSite',
      labelKey: 'sectorDomicileQuoteOnSite',
      placeholderKey: 'sectorDomicileQuoteOnSiteHint',
      type: FieldType.toggle,
    ),
    ServiceFieldConfig(
      key: 'price',
      labelKey: 'sectorDomicilePrice',
      placeholderKey: 'sectorDomicilePriceHint',
      type: FieldType.number,
    ),
  ];

  @override
  ScheduleType get scheduleType => ScheduleType.largePlages;

  @override
  int get defaultCapacity => 1;

  @override
  bool get isCapacityForced => false;

  @override
  int? get forcedCapacity => null;

  @override
  PricingMode get pricingMode => PricingMode.quote;
}
