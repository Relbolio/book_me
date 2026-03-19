import 'package:book_me/l10n/app_localizations.dart';

/// Resout une cle de validation vers le texte l10n correspondant
String resolveValidationKey(AppLocalizations l10n, String key) {
  return switch (key) {
    'validationStepInfoName' => l10n.validationStepInfoName,
    'validationStepInfoDesc' => l10n.validationStepInfoDesc,
    'validationStepServices' => l10n.validationStepServices,
    'validationStepScheduleWeekly' => l10n.validationStepScheduleWeekly,
    'validationStepScheduleDateRange' => l10n.validationStepScheduleDateRange,
    'validationStepScheduleSpecificDates' =>
      l10n.validationStepScheduleSpecificDates,
    'validationStepScheduleLargePlages' =>
      l10n.validationStepScheduleLargePlages,
    'validationStepConfigCapacity' => l10n.validationStepConfigCapacity,
    _ => key,
  };
}
