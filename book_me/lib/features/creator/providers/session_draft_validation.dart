import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../config/constants/app_constants.dart';
import '../../../data/Datamodel/sector_config/sector_config.dart';
import '../../../data/Datamodel/sector_config/sector_config_registry.dart';
import 'session_draft_provider.dart';

/// Resultat de validation d'une etape
class StepValidation {
  final bool isValid;
  final String? errorKey; // cle i18n du message d'erreur

  const StepValidation.valid()
      : isValid = true,
        errorKey = null;

  const StepValidation.invalid(this.errorKey) : isValid = false;
}

/// Valide l'etape 1 — Informations generales
StepValidation validateStep0(SessionDraftState draft) {
  if (draft.sessionName.trim().isEmpty) {
    return const StepValidation.invalid('validationStepInfoName');
  }
  if (draft.sessionDescription.trim().isEmpty) {
    return const StepValidation.invalid('validationStepInfoDesc');
  }
  return const StepValidation.valid();
}

/// Valide l'etape 2 — Services
StepValidation validateStep1(SessionDraftState draft) {
  if (draft.services.isEmpty) {
    return const StepValidation.invalid('validationStepServices');
  }
  return const StepValidation.valid();
}

/// Valide l'etape 3 — Creneaux
StepValidation validateStep2(SessionDraftState draft) {
  final sectorConfig = SectorConfigRegistry.getConfig(draft.sector);

  switch (sectorConfig.scheduleType) {
    case ScheduleType.weekly:
      final hasOpenDay = draft.weeklySchedules.any((s) => s.isOpen);
      if (!hasOpenDay) {
        return const StepValidation.invalid(
          'validationStepScheduleWeekly',
        );
      }
    case ScheduleType.continuous:
      if (draft.dateRangeStart == null || draft.dateRangeEnd == null) {
        return const StepValidation.invalid(
          'validationStepScheduleDateRange',
        );
      }
    case ScheduleType.specificDates:
      if (draft.specificDates.isEmpty) {
        return const StepValidation.invalid(
          'validationStepScheduleSpecificDates',
        );
      }
    case ScheduleType.largePlages:
      if (draft.largePlageType == null) {
        return const StepValidation.invalid(
          'validationStepScheduleLargePlages',
        );
      }
  }
  return const StepValidation.valid();
}

/// Valide l'etape 4 — Configuration
StepValidation validateStep3(SessionDraftState draft) {
  if (draft.capacityPerSlot < 1 ||
      draft.capacityPerSlot > AppConstants.maxCapacityPerSlot) {
    return const StepValidation.invalid('validationStepConfigCapacity');
  }
  return const StepValidation.valid();
}

/// Valide une etape par index (0-3). L'etape 4 (recap) n'a pas de validation propre.
StepValidation validateStep(int stepIndex, SessionDraftState draft) {
  return switch (stepIndex) {
    0 => validateStep0(draft),
    1 => validateStep1(draft),
    2 => validateStep2(draft),
    3 => validateStep3(draft),
    _ => const StepValidation.valid(),
  };
}

/// Provider de validation de l'etape courante
final currentStepValidationProvider = Provider<StepValidation>((ref) {
  final draft = ref.watch(sessionDraftProvider);
  return validateStep(draft.currentStep, draft);
});

/// Provider indiquant si TOUTES les etapes sont valides (pour le bouton Publier)
final allStepsValidProvider = Provider<bool>((ref) {
  final draft = ref.watch(sessionDraftProvider);
  for (var i = 0; i < 4; i++) {
    if (!validateStep(i, draft).isValid) return false;
  }
  return true;
});
