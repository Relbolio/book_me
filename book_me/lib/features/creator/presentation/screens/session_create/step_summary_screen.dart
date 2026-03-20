import 'package:book_me/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../config/theme/app_colors.dart';
import '../../../../../config/theme/app_dimensions.dart';
import '../../../../../config/theme/app_text_styles.dart';
import '../../../../../core/extensions/context_ext.dart';
import '../../../../../data/Datamodel/enums/enums.dart';
import '../../../../../data/Datamodel/sector_config/sector_config.dart';
import '../../../providers/session_draft_provider.dart';
import 'widgets/l10n_key_resolver.dart';

/// Etape 5 — Recapitulatif avant publication.
class StepSummaryScreen extends ConsumerWidget {
  const StepSummaryScreen({super.key, required this.onGoToStep});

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
          // Titre
          Padding(
            padding: const EdgeInsets.only(bottom: AppDimensions.gap16),
            child: Text(l.summaryTitle, style: AppTextStyles.h2(context)),
          ),

          // Section 1 — Infos generales
          _SummaryCard(
            title: l.summaryInfoSection,
            onEdit: () => onGoToStep(0),
            children: [
              _Row(label: l.sessionNameLabel, value: draft.sessionName),
              _Row(
                label: l.sessionDescLabel,
                value: draft.sessionDescription,
                maxLines: 2,
              ),
              _Row(
                label: l.sessionSectorLabel,
                value: _sectorLabel(context, draft.sector),
              ),
              if (draft.coverImagePath != null)
                _Row(
                  label: l.sessionCoverImage,
                  value: '\u2713',
                )
              else
                _Row(
                  label: l.sessionCoverImage,
                  value: l.summaryNoCoverImage,
                  isWeak: true,
                ),
            ],
          ),

          // Section 2 — Services
          _SummaryCard(
            title: l.summaryServicesSection,
            onEdit: () => onGoToStep(1),
            children: [
              _Row(
                label: l.serviceCount(draft.services.length.toString()),
                value: '',
              ),
              ...draft.services.map(
                (s) => _Row(
                  label: s.name.isEmpty ? '—' : s.name,
                  value: _serviceDetail(s, sectorConfig, l),
                ),
              ),
            ],
          ),

          // Section 3 — Creneaux & Horaires
          _SummaryCard(
            title: l.summaryScheduleSection,
            onEdit: () => onGoToStep(2),
            children: [
              _Row(
                label: l.scheduleTitle,
                value: _scheduleTypeLabel(context, sectorConfig.scheduleType),
              ),
              _scheduleDetailRow(context, draft, sectorConfig),
              if (draft.isRecurrent)
                _Row(
                  label: l.scheduleRecurrence,
                  value: l.summaryRecurrenceInfo(
                    draft.recurrenceWeeks.toString(),
                  ),
                ),
              if (draft.pauseBetweenMinutes != null)
                _Row(
                  label: l.schedulePauseBetween,
                  value: '${draft.pauseBetweenMinutes} min',
                ),
            ],
          ),

          // Section 4 — Configuration
          _SummaryCard(
            title: l.summaryConfigSection,
            onEdit: () => onGoToStep(3),
            children: [
              _Row(
                label: l.configCapacity,
                value: draft.capacityPerSlot.toString(),
              ),
              _Row(
                label: l.configReservationType,
                value: _reservationTypeLabel(context, draft.reservationType),
              ),
              if (draft.visioLink != null && draft.visioLink!.isNotEmpty)
                _Row(label: l.configVisioLink, value: draft.visioLink!),
              _Row(
                label: l.configCancellationPolicy,
                value: '${draft.cancellationPolicyHours}h',
              ),
              _Row(
                label: l.configConfirmationMode,
                value: _confirmationLabel(context, draft.confirmationMode),
              ),
              _Row(
                label: l.configVisibility,
                value: _visibilityLabel(context, draft.visibility),
              ),
            ],
          ),

          const SizedBox(height: AppDimensions.gap24),
        ],
      ),
    );
  }

  // -- Helpers de resolution des labels --

  String _sectorLabel(BuildContext context, Sector sector) {
    final l = context.l10n;
    return switch (sector) {
      Sector.hotellerie => l.sectorHotellerie,
      Sector.restauration => l.sectorRestauration,
      Sector.medical => l.sectorMedical,
      Sector.beaute => l.sectorBeaute,
      Sector.sport => l.sectorSport,
      Sector.formation => l.sectorFormation,
      Sector.conseil => l.sectorConseil,
      Sector.servicesDomicile => l.sectorDomicile,
      Sector.tourisme => l.sectorTourisme,
    };
  }

  String _scheduleTypeLabel(BuildContext context, ScheduleType type) {
    final l = context.l10n;
    return switch (type) {
      ScheduleType.weekly => l.summaryScheduleWeekly,
      ScheduleType.continuous => l.summaryScheduleContinuous,
      ScheduleType.largePlages => l.summaryScheduleLargePlages,
      ScheduleType.specificDates => l.summaryScheduleSpecificDates,
    };
  }

  _Row _scheduleDetailRow(
    BuildContext context,
    SessionDraftState draft,
    SectorConfig config,
  ) {
    final l = context.l10n;
    return switch (config.scheduleType) {
      ScheduleType.weekly => _Row(
          label: l.scheduleDays,
          value: l.summaryOpenDays(
            draft.weeklySchedules.where((s) => s.isOpen).length.toString(),
          ),
        ),
      ScheduleType.continuous => _Row(
          label: l.scheduleDateRange,
          value: draft.dateRangeStart != null && draft.dateRangeEnd != null
              ? l.summaryDateFrom(
                  '${draft.dateRangeStart!.day}/${draft.dateRangeStart!.month}',
                  '${draft.dateRangeEnd!.day}/${draft.dateRangeEnd!.month}',
                )
              : '—',
        ),
      ScheduleType.specificDates => _Row(
          label: l.scheduleSpecificDates,
          value: l.summarySpecificDatesCount(
            draft.specificDates.length.toString(),
          ),
        ),
      ScheduleType.largePlages => _Row(
          label: l.scheduleLargePlages,
          value: draft.largePlageType ?? '—',
        ),
    };
  }

  String _reservationTypeLabel(
    BuildContext context,
    ReservationType type,
  ) {
    final l = context.l10n;
    return switch (type) {
      ReservationType.presentiel => l.configPresentiel,
      ReservationType.enLigne => l.configOnline,
      ReservationType.hybride => l.configHybrid,
    };
  }

  String _confirmationLabel(BuildContext context, ConfirmationMode mode) {
    final l = context.l10n;
    return switch (mode) {
      ConfirmationMode.instant => l.configConfirmationInstant,
      ConfirmationMode.manual => l.configConfirmationManual,
    };
  }

  String _visibilityLabel(
    BuildContext context,
    SessionVisibility visibility,
  ) {
    final l = context.l10n;
    return switch (visibility) {
      SessionVisibility.public_ => l.configVisibilityPublic,
      SessionVisibility.private_ => l.configVisibilityPrivate,
    };
  }

  String _serviceDetail(
    DraftService service,
    SectorConfig config,
    AppLocalizations l10n,
  ) {
    final parts = <String>[];
    for (final field in config.serviceFields.where((f) => f.isRequired)) {
      final val = service.sectorData[field.key];
      if (val == null || val.toString().isEmpty) continue;
      // Traduire les valeurs select (cle i18n → texte)
      if (field.type == FieldType.select && val is String) {
        parts.add(resolveL10nKey(l10n, val));
      } else {
        parts.add(val.toString());
      }
    }
    return parts.isEmpty ? '' : parts.join(' · ');
  }
}

// -- Widgets internes --

/// Carte recap avec bordure bleue gauche, titre, bouton modifier, et contenu.
/// Utilise IntrinsicHeight + Row pour la barre bleue gauche, evitant le conflit
/// Flutter entre Border non-uniforme et borderRadius dans BoxDecoration.
class _SummaryCard extends StatelessWidget {
  const _SummaryCard({
    required this.title,
    required this.onEdit,
    required this.children,
  });

  final String title;
  final VoidCallback onEdit;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Container(
      margin: const EdgeInsets.only(bottom: AppDimensions.cardGap),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(AppDimensions.radius),
        border: Border.all(color: colors.glassBorder),
        boxShadow: AppDimensions.cardShadow(context),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppDimensions.radius),
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Barre bleue gauche
              Container(
                width: 3,
                color: AppColors.blue,
              ),
              // Contenu de la carte
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(AppDimensions.cardPadding),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(title, style: AppTextStyles.h3(context)),
                          GestureDetector(
                            onTap: onEdit,
                            child: Text(
                              context.l10n.summaryModify,
                              style: AppTextStyles.bodySm(context).copyWith(
                                color: AppColors.blue,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppDimensions.gap12),
                      ...children,
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Ligne label / valeur dans une carte recap
class _Row extends StatelessWidget {
  const _Row({
    required this.label,
    required this.value,
    this.maxLines,
    this.isWeak = false,
  });

  final String label;
  final String value;
  final int? maxLines;
  final bool isWeak;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final displayValue =
        value.isEmpty ? (label.isNotEmpty ? '' : '—') : value;

    return Padding(
      padding: const EdgeInsets.only(bottom: AppDimensions.gap8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              label,
              style: AppTextStyles.bodySm(context),
            ),
          ),
          if (displayValue.isNotEmpty)
            Expanded(
              flex: 3,
              child: Text(
                displayValue,
                style: isWeak
                    ? AppTextStyles.bodyXs(context).copyWith(
                        color: colors.textTertiary,
                        fontStyle: FontStyle.italic,
                      )
                    : AppTextStyles.bodyMedium(context),
                maxLines: maxLines,
                overflow: maxLines != null ? TextOverflow.ellipsis : null,
                textAlign: TextAlign.end,
              ),
            ),
        ],
      ),
    );
  }
}
