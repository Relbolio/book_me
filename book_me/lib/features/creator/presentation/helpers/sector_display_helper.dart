import 'package:flutter/material.dart';
import 'package:book_me/l10n/app_localizations.dart';

import '../../../../data/Datamodel/enums/enums.dart';
import '../../../../data/Datamodel/models/service.dart';
import '../../../../data/Datamodel/models/session.dart';
import '../../../../data/Datamodel/sector_config/sector_config.dart';
import '../screens/session_create/widgets/l10n_key_resolver.dart';

/// Classe utilitaire centralisant le rendu sectoriel
class SectorDisplayHelper {
  SectorDisplayHelper._();

  /// Label du taux de remplissage adapte au secteur
  static String getFillRateLabel(Sector sector, AppLocalizations l10n) {
    return switch (sector) {
      Sector.hotellerie => l10n.fillRateRooms,
      Sector.restauration => l10n.fillRateCovers,
      Sector.sport || Sector.formation || Sector.tourisme =>
        l10n.fillRatePlaces,
      Sector.medical || Sector.beaute || Sector.conseil =>
        l10n.fillRateSlots,
      Sector.servicesDomicile => l10n.fillRateInterventions,
    };
  }

  /// Formate le prix selon le PricingMode du secteur
  static String formatServicePrice(
    Service service,
    SectorConfig config,
    AppLocalizations l10n,
  ) {
    final price = _extractPrice(service, config);
    if (price == null && config.pricingMode == PricingMode.quote) {
      return l10n.priceOnQuote;
    }
    final priceStr = price?.toString() ?? '0';
    return switch (config.pricingMode) {
      PricingMode.perNight => l10n.pricePerNight(priceStr),
      PricingMode.perPerson => l10n.pricePerPerson(priceStr),
      PricingMode.perGroup => l10n.pricePerGroup(priceStr),
      PricingMode.hourly => l10n.pricePerHour(priceStr),
      PricingMode.fixed => l10n.priceFixed(priceStr),
      PricingMode.quote => l10n.priceOnQuote,
    };
  }

  /// Description du planning selon le ScheduleType
  static String getScheduleDescription(
    Session session,
    SectorConfig config,
    AppLocalizations l10n,
  ) {
    return switch (config.scheduleType) {
      ScheduleType.weekly => l10n.scheduleWeekly,
      ScheduleType.continuous => l10n.scheduleContinuous('...', '...'),
      ScheduleType.largePlages => l10n.scheduleLargePlagesLabel,
      ScheduleType.specificDates => l10n.scheduleSpecificDatesLabel,
    };
  }

  /// Resume les metadata sectorielles d'un service
  static String getServiceMetadata(
    Service service,
    SectorConfig config, [
    AppLocalizations? l10n,
  ]) {
    final data = service.sectorData ?? {};
    final parts = <String>[];
    for (final field in config.serviceFields) {
      final value = data[field.key];
      if (value == null || value.toString().isEmpty) continue;
      // Toggle : afficher le label si actif
      if (field.type == FieldType.toggle) {
        if (value == true && l10n != null) {
          parts.add(resolveL10nKey(l10n, field.labelKey));
        }
        continue;
      }
      // Select : traduire la valeur (cle i18n → texte)
      if (field.type == FieldType.select && l10n != null) {
        parts.add(resolveL10nKey(l10n, value as String));
        continue;
      }
      // Duration : ajouter " min" pour les champs duree
      if (field.key == 'durationMinutes') {
        parts.add('${value} min');
        continue;
      }
      // Nombre/Texte : afficher la valeur brute
      parts.add(value.toString());
    }
    return parts.take(3).join(' • ');
  }

  /// Icone adaptee au secteur
  static IconData getSectorIcon(Sector sector) {
    return switch (sector) {
      Sector.hotellerie => Icons.hotel_rounded,
      Sector.restauration => Icons.restaurant_rounded,
      Sector.medical => Icons.medical_services_rounded,
      Sector.beaute => Icons.spa_rounded,
      Sector.sport => Icons.fitness_center_rounded,
      Sector.formation => Icons.school_rounded,
      Sector.conseil => Icons.gavel_rounded,
      Sector.servicesDomicile => Icons.home_repair_service_rounded,
      Sector.tourisme => Icons.explore_rounded,
    };
  }

  /// Extrait le prix depuis sectorData ou priceInFCFA
  static int? _extractPrice(Service service, SectorConfig config) {
    if (service.priceInFCFA != null) return service.priceInFCFA;
    final data = service.sectorData ?? {};
    // Chercher les cles de prix courantes
    for (final key in [
      'pricePerNight', 'pricePerPerson', 'price',
      'consultationPrice', 'hourlyRate',
    ]) {
      final v = data[key];
      if (v is int) return v;
      if (v is String) {
        final parsed = int.tryParse(v);
        if (parsed != null) return parsed;
      }
    }
    return null;
  }
}
