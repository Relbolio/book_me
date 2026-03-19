import '../enums/enums.dart';

/// Type de calendrier/planification par secteur
enum ScheduleType {
  /// Creneaux hebdomadaires (Medical, Beaute, Restauration, Sport, Conseil, Formation)
  weekly,

  /// Calendrier continu par nuitee (Hotellerie)
  continuous,

  /// Plages larges matin/apres-midi/journee (Services Domicile)
  largePlages,

  /// Dates specifiques non recurrentes (Tourisme)
  specificDates,
}

/// Type de champ dynamique pour les services sectoriels
enum FieldType { text, number, duration, select, toggle }

/// Mode de tarification du secteur
enum PricingMode { fixed, perPerson, perNight, perGroup, hourly, quote }

/// Configuration d'un champ sectoriel de service
class ServiceFieldConfig {
  final String key;
  final String labelKey; // cle i18n
  final String placeholderKey; // cle i18n
  final FieldType type;
  final bool isRequired;
  final List<String>? optionKeys; // cles i18n pour les options select

  const ServiceFieldConfig({
    required this.key,
    required this.labelKey,
    required this.placeholderKey,
    required this.type,
    this.isRequired = false,
    this.optionKeys,
  });
}

/// Labels contextuels pour nom/description de service
class ServiceLabels {
  final String nameLabelKey;
  final String namePlaceholderKey;
  final String descriptionLabelKey;
  final String descriptionPlaceholderKey;

  const ServiceLabels({
    required this.nameLabelKey,
    required this.namePlaceholderKey,
    required this.descriptionLabelKey,
    required this.descriptionPlaceholderKey,
  });
}

/// Interface de configuration sectorielle
abstract class SectorConfig {
  const SectorConfig();

  Sector get sector;
  ServiceLabels get serviceLabels;
  List<ServiceFieldConfig> get serviceFields;
  ScheduleType get scheduleType;
  int get defaultCapacity;
  bool get isCapacityForced;
  int? get forcedCapacity;
  PricingMode get pricingMode;

  /// Champs specifiques supplementaires pour l'etape 4
  Map<String, dynamic> get specificFields => {};

  /// Indique si la recurrence est supportee
  bool get supportsRecurrence => false;

  /// Indique si la pause entre RDV est supportee
  bool get supportsPauseBetween => false;
}
