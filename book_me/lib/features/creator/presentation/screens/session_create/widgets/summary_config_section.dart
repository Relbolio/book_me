import 'package:flutter/material.dart';

import '../../../../../../config/theme/app_colors.dart';
import '../../../../../../config/theme/app_dimensions.dart';
import '../../../../../../config/theme/app_text_styles.dart';
import '../../../../../../core/extensions/context_ext.dart';
import '../../../../../../data/Datamodel/enums/enums.dart';
import '../../../../../../shared/widgets/buttons/bm_ghost_button.dart';
import '../../../../../../shared/widgets/cards/bm_card.dart';
import '../../../../../creator/providers/session_draft_provider.dart';

/// Section 4 du récapitulatif — Configuration
class SummaryConfigSection extends StatelessWidget {
  const SummaryConfigSection({
    super.key,
    required this.draft,
    required this.onEdit,
  });

  final SessionDraftState draft;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;

    return BmCard(
      borderLeft: AppColors.blue,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(l.summaryConfigSection, style: AppTextStyles.h3(context)),
              BmGhostButton(label: l.summaryModify, onPressed: onEdit, isSmall: true),
            ],
          ),
          const SizedBox(height: AppDimensions.gap12),
          _ConfigRow(label: l.summaryCapacity, value: draft.capacityPerSlot.toString()),
          const SizedBox(height: AppDimensions.gap8),
          _ConfigRow(
            label: l.summaryReservationType,
            value: _resolveReservationType(context, draft.reservationType),
          ),
          const SizedBox(height: AppDimensions.gap8),
          _ConfigRow(
            label: l.summaryCancellation,
            value: l.summaryCancellationHours(draft.cancellationPolicyHours.toString()),
          ),
          const SizedBox(height: AppDimensions.gap8),
          _ConfigRow(
            label: l.summaryConfirmation,
            value: _resolveConfirmationMode(context, draft.confirmationMode),
          ),
          const SizedBox(height: AppDimensions.gap8),
          _ConfigRow(
            label: l.summaryVisibility,
            value: _resolveVisibility(context, draft.visibility),
          ),
        ],
      ),
    );
  }

  String _resolveReservationType(BuildContext context, ReservationType type) {
    final l = context.l10n;
    switch (type) {
      case ReservationType.presentiel: return l.configPresentiel;
      case ReservationType.enLigne: return l.configOnline;
      case ReservationType.hybride: return l.configHybrid;
    }
  }

  String _resolveConfirmationMode(BuildContext context, ConfirmationMode mode) {
    final l = context.l10n;
    switch (mode) {
      case ConfirmationMode.instant: return l.configConfirmationInstant;
      case ConfirmationMode.manual: return l.configConfirmationManual;
    }
  }

  String _resolveVisibility(BuildContext context, SessionVisibility vis) {
    final l = context.l10n;
    switch (vis) {
      case SessionVisibility.public_: return l.configVisibilityPublic;
      case SessionVisibility.private_: return l.configVisibilityPrivate;
    }
  }
}

class _ConfigRow extends StatelessWidget {
  const _ConfigRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          flex: 2,
          child: Text(label, style: AppTextStyles.bodySm(context)),
        ),
        Expanded(
          flex: 3,
          child: Text(
            value,
            style: AppTextStyles.bodyMedium(context),
            textAlign: TextAlign.end,
          ),
        ),
      ],
    );
  }
}
