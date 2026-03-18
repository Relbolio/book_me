import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../config/theme/app_colors.dart';
import '../../../../../config/theme/app_dimensions.dart';
import '../../../../../config/theme/app_text_styles.dart';
import '../../../../../core/extensions/context_ext.dart';
import '../../../../../shared/widgets/buttons/bm_outline_button.dart';
import '../../../providers/session_draft_provider.dart';
import 'widgets/service_form_bottom_sheet.dart';
import 'widgets/service_list.dart';

/// Etape 2 — Services proposes
/// - Bouton "Ajouter un service"
/// - Liste réordonnable des services via drag-and-drop
/// - Modifier/supprimer chaque service
/// - Résumé : nombre de services
class StepServicesScreen extends ConsumerWidget {
  const StepServicesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final draft = ref.watch(sessionDraftProvider);
    final sectorConfig = ref.watch(sectorConfigProvider);
    final services = draft.services;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppDimensions.screenPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Bouton ajout
          BmOutlineButton(
            label: context.l10n.addService,
            icon: const Icon(Icons.add, size: AppDimensions.iconLg, color: AppColors.blue),
            width: double.infinity,
            onPressed: () => showServiceFormBottomSheet(
              context: context,
              sectorConfig: sectorConfig,
              onSave: (service) =>
                  ref.read(sessionDraftProvider.notifier).addService(service),
            ),
          ),

          if (services.isNotEmpty) ...[
            const SizedBox(height: AppDimensions.sectionMarginTop),

            // Liste réordonnable
            ServiceList(
              services: services,
              sectorConfig: sectorConfig,
            ),

            const SizedBox(height: AppDimensions.gap16),

            // Résumé
            _ServicesSummary(count: services.length),
          ],

          if (services.isEmpty) ...[
            const SizedBox(height: AppDimensions.gap24),
            _EmptyServicesHint(),
          ],
        ],
      ),
    );
  }
}

// ── Résumé du nombre de services ──────────────────────────────────────────

class _ServicesSummary extends StatelessWidget {
  const _ServicesSummary({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.cardPadding,
        vertical: AppDimensions.gap12,
      ),
      decoration: BoxDecoration(
        color: colors.blueDim,
        borderRadius: BorderRadius.circular(AppDimensions.radiusSm),
        border: Border.all(color: AppColors.blue.withValues(alpha: 0.20)),
      ),
      child: Row(
        children: [
          const Icon(Icons.checklist_rounded, size: AppDimensions.iconLg, color: AppColors.blue),
          const SizedBox(width: AppDimensions.gap10),
          Text(
            context.l10n.serviceCount(count.toString()),
            style: AppTextStyles.bodySemibold(context).copyWith(color: AppColors.blue),
          ),
        ],
      ),
    );
  }
}

// ── Indice vide ───────────────────────────────────────────────────────────

class _EmptyServicesHint extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Center(
      child: Column(
        children: [
          Icon(
            Icons.playlist_add_outlined,
            size: 48,
            color: colors.textTertiary,
          ),
          const SizedBox(height: AppDimensions.gap12),
          Text(
            context.l10n.serviceAtLeastOne,
            style: AppTextStyles.bodySm(context),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
