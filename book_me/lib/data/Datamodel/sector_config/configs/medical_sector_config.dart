import '../../enums/enums.dart';
import '../sector_config.dart';

/// Configuration sectorielle — Medical
class MedicalSectorConfig extends SectorConfig {
  const MedicalSectorConfig();

  @override
  Sector get sector => Sector.medical;

  @override
  ServiceLabels get serviceLabels => const ServiceLabels(
    nameLabelKey: 'sectorMedicalServiceName',
    namePlaceholderKey: 'sectorMedicalServiceNameHint',
    descriptionLabelKey: 'sectorMedicalServiceDesc',
    descriptionPlaceholderKey: 'sectorMedicalServiceDescHint',
  );

  @override
  List<ServiceFieldConfig> get serviceFields => const [
    ServiceFieldConfig(
      key: 'consultationType',
      labelKey: 'sectorMedicalConsultationType',
      placeholderKey: 'sectorMedicalConsultationTypeHint',
      type: FieldType.select,
      isRequired: true,
      optionKeys: [
        'sectorMedicalTypeGeneral',
        'sectorMedicalTypeSpecialist',
        'sectorMedicalTypeTeleconsultation',
        'sectorMedicalTypeFollowUp',
      ],
    ),
    ServiceFieldConfig(
      key: 'durationMinutes',
      labelKey: 'sectorMedicalDuration',
      placeholderKey: 'sectorMedicalDurationHint',
      type: FieldType.select,
      isRequired: true,
      optionKeys: [
        'sectorMedicalDuration15',
        'sectorMedicalDuration30',
        'sectorMedicalDuration45',
        'sectorMedicalDuration60',
      ],
    ),
    ServiceFieldConfig(
      key: 'consultationPrice',
      labelKey: 'sectorMedicalPrice',
      placeholderKey: 'sectorMedicalPriceHint',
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
  PricingMode get pricingMode => PricingMode.fixed;
}
