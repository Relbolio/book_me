import 'package:book_me/l10n/app_localizations.dart';

/// Résout une clé ARB (String) vers la valeur traduite correspondante.
/// Utilisé pour convertir les labelKey/placeholderKey stockées dans
/// [ServiceFieldConfig] et [ServiceLabels] en texte localisé.
String resolveL10nKey(AppLocalizations l10n, String key) {
  switch (key) {
    // ── Hôtellerie ────────────────────────────────
    case 'sectorHotellerieServiceName': return l10n.sectorHotellerieServiceName;
    case 'sectorHotellerieServiceNameHint': return l10n.sectorHotellerieServiceNameHint;
    case 'sectorHotellerieServiceDesc': return l10n.sectorHotellerieServiceDesc;
    case 'sectorHotellerieServiceDescHint': return l10n.sectorHotellerieServiceDescHint;
    case 'sectorHotellerieRoomType': return l10n.sectorHotellerieRoomType;
    case 'sectorHotellerieRoomTypeHint': return l10n.sectorHotellerieRoomTypeHint;
    case 'sectorHotellerieCapacityPerRoom': return l10n.sectorHotellerieCapacityPerRoom;
    case 'sectorHotellerieCapacityPerRoomHint': return l10n.sectorHotellerieCapacityPerRoomHint;
    case 'sectorHotelleriePricePerNight': return l10n.sectorHotelleriePricePerNight;
    case 'sectorHotelleriePricePerNightHint': return l10n.sectorHotelleriePricePerNightHint;

    // ── Restauration ──────────────────────────────
    case 'sectorRestaurationServiceName': return l10n.sectorRestaurationServiceName;
    case 'sectorRestaurationServiceNameHint': return l10n.sectorRestaurationServiceNameHint;
    case 'sectorRestaurationServiceDesc': return l10n.sectorRestaurationServiceDesc;
    case 'sectorRestaurationServiceDescHint': return l10n.sectorRestaurationServiceDescHint;
    case 'sectorRestaurationCovers': return l10n.sectorRestaurationCovers;
    case 'sectorRestaurationCoversHint': return l10n.sectorRestaurationCoversHint;
    case 'sectorRestaurationMenu': return l10n.sectorRestaurationMenu;
    case 'sectorRestaurationMenuHint': return l10n.sectorRestaurationMenuHint;
    case 'sectorRestaurationPricePerPerson': return l10n.sectorRestaurationPricePerPerson;
    case 'sectorRestaurationPricePerPersonHint': return l10n.sectorRestaurationPricePerPersonHint;

    // ── Médical ───────────────────────────────────
    case 'sectorMedicalServiceName': return l10n.sectorMedicalServiceName;
    case 'sectorMedicalServiceNameHint': return l10n.sectorMedicalServiceNameHint;
    case 'sectorMedicalServiceDesc': return l10n.sectorMedicalServiceDesc;
    case 'sectorMedicalServiceDescHint': return l10n.sectorMedicalServiceDescHint;
    case 'sectorMedicalConsultationType': return l10n.sectorMedicalConsultationType;
    case 'sectorMedicalConsultationTypeHint': return l10n.sectorMedicalConsultationTypeHint;
    case 'sectorMedicalTypeGeneral': return l10n.sectorMedicalTypeGeneral;
    case 'sectorMedicalTypeSpecialist': return l10n.sectorMedicalTypeSpecialist;
    case 'sectorMedicalTypeTeleconsultation': return l10n.sectorMedicalTypeTeleconsultation;
    case 'sectorMedicalTypeFollowUp': return l10n.sectorMedicalTypeFollowUp;
    case 'sectorMedicalDuration': return l10n.sectorMedicalDuration;
    case 'sectorMedicalDurationHint': return l10n.sectorMedicalDurationHint;
    case 'sectorMedicalDuration15': return l10n.sectorMedicalDuration15;
    case 'sectorMedicalDuration30': return l10n.sectorMedicalDuration30;
    case 'sectorMedicalDuration45': return l10n.sectorMedicalDuration45;
    case 'sectorMedicalDuration60': return l10n.sectorMedicalDuration60;
    case 'sectorMedicalPrice': return l10n.sectorMedicalPrice;
    case 'sectorMedicalPriceHint': return l10n.sectorMedicalPriceHint;

    // ── Beauté ────────────────────────────────────
    case 'sectorBeauteServiceName': return l10n.sectorBeauteServiceName;
    case 'sectorBeauteServiceNameHint': return l10n.sectorBeauteServiceNameHint;
    case 'sectorBeauteServiceDesc': return l10n.sectorBeauteServiceDesc;
    case 'sectorBeauteServiceDescHint': return l10n.sectorBeauteServiceDescHint;
    case 'sectorBeauteDuration': return l10n.sectorBeauteDuration;
    case 'sectorBeauteDurationHint': return l10n.sectorBeauteDurationHint;
    case 'sectorBeautePrice': return l10n.sectorBeautePrice;
    case 'sectorBeautePriceHint': return l10n.sectorBeautePriceHint;
    case 'sectorBeauteCombinable': return l10n.sectorBeauteCombinable;
    case 'sectorBeauteCombinableHint': return l10n.sectorBeauteCombinableHint;

    // ── Sport ─────────────────────────────────────
    case 'sectorSportServiceName': return l10n.sectorSportServiceName;
    case 'sectorSportServiceNameHint': return l10n.sectorSportServiceNameHint;
    case 'sectorSportServiceDesc': return l10n.sectorSportServiceDesc;
    case 'sectorSportServiceDescHint': return l10n.sectorSportServiceDescHint;
    case 'sectorSportType': return l10n.sectorSportType;
    case 'sectorSportTypeHint': return l10n.sectorSportTypeHint;
    case 'sectorSportTypeIndividual': return l10n.sectorSportTypeIndividual;
    case 'sectorSportTypeGroup': return l10n.sectorSportTypeGroup;
    case 'sectorSportTypeCoaching': return l10n.sectorSportTypeCoaching;
    case 'sectorSportTypeTrial': return l10n.sectorSportTypeTrial;
    case 'sectorSportTypeIntensive': return l10n.sectorSportTypeIntensive;
    case 'sectorSportDuration': return l10n.sectorSportDuration;
    case 'sectorSportDurationHint': return l10n.sectorSportDurationHint;
    case 'sectorSportPrice': return l10n.sectorSportPrice;
    case 'sectorSportPriceHint': return l10n.sectorSportPriceHint;

    // ── Formation ─────────────────────────────────
    case 'sectorFormationServiceName': return l10n.sectorFormationServiceName;
    case 'sectorFormationServiceNameHint': return l10n.sectorFormationServiceNameHint;
    case 'sectorFormationServiceDesc': return l10n.sectorFormationServiceDesc;
    case 'sectorFormationServiceDescHint': return l10n.sectorFormationServiceDescHint;
    case 'sectorFormationFormat': return l10n.sectorFormationFormat;
    case 'sectorFormationFormatHint': return l10n.sectorFormationFormatHint;
    case 'sectorFormationFormatOnline': return l10n.sectorFormationFormatOnline;
    case 'sectorFormationFormatInPerson': return l10n.sectorFormationFormatInPerson;
    case 'sectorFormationFormatHybrid': return l10n.sectorFormationFormatHybrid;
    case 'sectorFormationDuration': return l10n.sectorFormationDuration;
    case 'sectorFormationDurationHint': return l10n.sectorFormationDurationHint;
    case 'sectorFormationMaterials': return l10n.sectorFormationMaterials;
    case 'sectorFormationMaterialsHint': return l10n.sectorFormationMaterialsHint;
    case 'sectorFormationPrice': return l10n.sectorFormationPrice;
    case 'sectorFormationPriceHint': return l10n.sectorFormationPriceHint;

    // ── Conseil ───────────────────────────────────
    case 'sectorConseilServiceName': return l10n.sectorConseilServiceName;
    case 'sectorConseilServiceNameHint': return l10n.sectorConseilServiceNameHint;
    case 'sectorConseilServiceDesc': return l10n.sectorConseilServiceDesc;
    case 'sectorConseilServiceDescHint': return l10n.sectorConseilServiceDescHint;
    case 'sectorConseilPricingType': return l10n.sectorConseilPricingType;
    case 'sectorConseilPricingTypeHint': return l10n.sectorConseilPricingTypeHint;
    case 'sectorConseilPricingHourly': return l10n.sectorConseilPricingHourly;
    case 'sectorConseilPricingFlat': return l10n.sectorConseilPricingFlat;
    case 'sectorConseilDuration': return l10n.sectorConseilDuration;
    case 'sectorConseilDurationHint': return l10n.sectorConseilDurationHint;
    case 'sectorConseilDuration30': return l10n.sectorConseilDuration30;
    case 'sectorConseilDuration60': return l10n.sectorConseilDuration60;
    case 'sectorConseilDuration90': return l10n.sectorConseilDuration90;
    case 'sectorConseilDuration120': return l10n.sectorConseilDuration120;
    case 'sectorConseilPrice': return l10n.sectorConseilPrice;
    case 'sectorConseilPriceHint': return l10n.sectorConseilPriceHint;

    // ── Services Domicile ─────────────────────────
    case 'sectorDomicileServiceName': return l10n.sectorDomicileServiceName;
    case 'sectorDomicileServiceNameHint': return l10n.sectorDomicileServiceNameHint;
    case 'sectorDomicileServiceDesc': return l10n.sectorDomicileServiceDesc;
    case 'sectorDomicileServiceDescHint': return l10n.sectorDomicileServiceDescHint;
    case 'sectorDomicileTimeSlot': return l10n.sectorDomicileTimeSlot;
    case 'sectorDomicileTimeSlotHint': return l10n.sectorDomicileTimeSlotHint;
    case 'sectorDomicileMorning': return l10n.sectorDomicileMorning;
    case 'sectorDomicileAfternoon': return l10n.sectorDomicileAfternoon;
    case 'sectorDomicileFullDay': return l10n.sectorDomicileFullDay;
    case 'sectorDomicileQuoteOnSite': return l10n.sectorDomicileQuoteOnSite;
    case 'sectorDomicileQuoteOnSiteHint': return l10n.sectorDomicileQuoteOnSiteHint;
    case 'sectorDomicilePrice': return l10n.sectorDomicilePrice;
    case 'sectorDomicilePriceHint': return l10n.sectorDomicilePriceHint;

    // ── Tourisme ──────────────────────────────────
    case 'sectorTourismeServiceName': return l10n.sectorTourismeServiceName;
    case 'sectorTourismeServiceNameHint': return l10n.sectorTourismeServiceNameHint;
    case 'sectorTourismeServiceDesc': return l10n.sectorTourismeServiceDesc;
    case 'sectorTourismeServiceDescHint': return l10n.sectorTourismeServiceDescHint;
    case 'sectorTourismeGroupCapacity': return l10n.sectorTourismeGroupCapacity;
    case 'sectorTourismeGroupCapacityHint': return l10n.sectorTourismeGroupCapacityHint;
    case 'sectorTourismePricePerPerson': return l10n.sectorTourismePricePerPerson;
    case 'sectorTourismePricePerPersonHint': return l10n.sectorTourismePricePerPersonHint;
    case 'sectorTourismeConditions': return l10n.sectorTourismeConditions;
    case 'sectorTourismeConditionsHint': return l10n.sectorTourismeConditionsHint;
    case 'sectorTourismeMeetingPoint': return l10n.sectorTourismeMeetingPoint;
    case 'sectorTourismeMeetingPointHint': return l10n.sectorTourismeMeetingPointHint;

    default: return key;
  }
}
