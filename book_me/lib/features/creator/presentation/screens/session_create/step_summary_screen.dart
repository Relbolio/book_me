import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../config/theme/app_dimensions.dart';
import '../../../../../core/extensions/context_ext.dart';
import '../../../../../shared/widgets/buttons/bm_primary_button.dart';
import '../../../../creator/providers/session_draft_provider.dart';
import 'widgets/summary_config_section.dart';
import 'widgets/summary_info_section.dart';
import 'widgets/summary_schedule_section.dart';
import 'widgets/summary_services_section.dart';

/// Etape 5 — Récapitulatif avant publication.
/// Affiche un résumé read-only de toutes les étapes, avec bouton "Modifier"
/// par section permettant de revenir à l'étape correspondante.
class StepSummaryScreen extends ConsumerWidget {
  const StepSummaryScreen({super.key, required this.onGoToStep});

  /// Navigue vers l'étape [step] (0-indexé) pour modification
  final void Function(int step) onGoToStep;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final draft = ref.watch(sessionDraftProvider);
    final sectorConfig = ref.watch(sectorConfigProvider);
    final l = context.l10n;

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.screenPadding,
        vertical: AppDimensions.gap16,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SummaryInfoSection(
            sessionName: draft.sessionName,
            description: draft.sessionDescription,
            coverImagePath: draft.coverImagePath,
            sector: draft.sector,
            onEdit: () => onGoToStep(0),
          ),
          SummaryServicesSection(
            services: draft.services,
            sectorConfig: sectorConfig,
            onEdit: () => onGoToStep(1),
          ),
          SummaryScheduleSection(
            draft: draft,
            sectorConfig: sectorConfig,
            onEdit: () => onGoToStep(2),
          ),
          SummaryConfigSection(
            draft: draft,
            onEdit: () => onGoToStep(3),
          ),
          const SizedBox(height: AppDimensions.gap8),
          BmPrimaryButton(
            label: l.summaryPublish,
            onPressed: () {
              // TODO: déclencher la publication via le provider
            },
          ),
          const SizedBox(height: AppDimensions.gap24),
        ],
      ),
    );
  }
}
