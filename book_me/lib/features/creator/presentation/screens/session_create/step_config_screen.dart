import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../config/theme/app_colors.dart';
import '../../../../../config/theme/app_dimensions.dart';
import '../../../../../config/theme/app_text_styles.dart';
import '../../../../../core/extensions/context_ext.dart';
import '../../../../../data/Datamodel/enums/enums.dart';
import '../../../../../shared/widgets/cards/bm_checkbox_item.dart';
import '../../../../../shared/widgets/inputs/bm_text_field.dart';
import '../../../../../shared/widgets/layout/bm_section_header.dart';
import '../../../../../shared/widgets/layout/bm_tab_row.dart';
import '../../../providers/session_draft_provider.dart';

/// Etape 4 — Configuration avancée.
/// Capacité · Type de réservation · Politique d'annulation ·
/// Mode de confirmation · Visibilité.
class StepConfigScreen extends ConsumerStatefulWidget {
  const StepConfigScreen({super.key});

  @override
  ConsumerState<StepConfigScreen> createState() => _StepConfigScreenState();
}

class _StepConfigScreenState extends ConsumerState<StepConfigScreen> {
  late TextEditingController _capacityCtrl;
  late TextEditingController _visioCtrl;
  late TextEditingController _customCancellationCtrl;

  @override
  void initState() {
    super.initState();
    final draft = ref.read(sessionDraftProvider);
    _capacityCtrl =
        TextEditingController(text: draft.capacityPerSlot.toString());
    _visioCtrl = TextEditingController(text: draft.visioLink ?? '');
    _customCancellationCtrl = TextEditingController(
      text: draft.cancellationPolicyHours == 24 ||
              draft.cancellationPolicyHours == 48 ||
              draft.cancellationPolicyHours == 72
          ? ''
          : draft.cancellationPolicyHours.toString(),
    );
  }

  @override
  void dispose() {
    _capacityCtrl.dispose();
    _visioCtrl.dispose();
    _customCancellationCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final draft = ref.watch(sessionDraftProvider);
    final controller = ref.read(sessionDraftProvider.notifier);
    final sectorConfig = ref.watch(sectorConfigProvider);

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.screenPadding,
        vertical: AppDimensions.gap20,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. Capacité
          _CapacitySection(
            controller: _capacityCtrl,
            isForced: sectorConfig.isCapacityForced,
            forcedCapacity: sectorConfig.forcedCapacity,
            onChanged: (v) {
              final n = int.tryParse(v);
              if (n != null && n > 0) controller.updateCapacity(n);
            },
          ),

          const SizedBox(height: AppDimensions.sectionMarginTop),

          // 2. Type de réservation
          _ReservationTypeSection(
            current: draft.reservationType,
            onChanged: controller.updateReservationType,
          ),

          // Lien visio si besoin
          if (draft.reservationType == ReservationType.enLigne ||
              draft.reservationType == ReservationType.hybride) ...[
            const SizedBox(height: AppDimensions.gap12),
            BmTextField(
              controller: _visioCtrl,
              label: context.l10n.configVisioLink,
              hint: context.l10n.configVisioLinkHint,
              keyboardType: TextInputType.url,
              onChanged: controller.updateVisioLink,
            ),
          ],

          const SizedBox(height: AppDimensions.sectionMarginTop),

          // 3. Politique d'annulation
          _CancellationSection(
            current: draft.cancellationPolicyHours,
            customCtrl: _customCancellationCtrl,
            onChanged: controller.updateCancellationPolicy,
          ),

          const SizedBox(height: AppDimensions.sectionMarginTop),

          // 4. Mode de confirmation
          _ConfirmationSection(
            current: draft.confirmationMode,
            onChanged: controller.updateConfirmationMode,
          ),

          const SizedBox(height: AppDimensions.sectionMarginTop),

          // 5. Visibilité
          _VisibilitySection(
            current: draft.visibility,
            onChanged: controller.updateVisibility,
          ),

          const SizedBox(height: AppDimensions.gap24),
        ],
      ),
    );
  }
}

// ── Section Capacité ────────────────────────────────────────────────────────

class _CapacitySection extends StatelessWidget {
  const _CapacitySection({
    required this.controller,
    required this.isForced,
    required this.forcedCapacity,
    required this.onChanged,
  });

  final TextEditingController controller;
  final bool isForced;
  final int? forcedCapacity;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        BmSectionHeader(title: context.l10n.configCapacity),
        if (isForced && forcedCapacity != null) ...[
          _ForcedCapacityBadge(count: forcedCapacity!),
        ] else ...[
          BmTextField(
            controller: controller,
            hint: context.l10n.configCapacityHint,
            keyboardType: TextInputType.number,
            onChanged: onChanged,
          ),
        ],
      ],
    );
  }
}

class _ForcedCapacityBadge extends StatelessWidget {
  const _ForcedCapacityBadge({required this.count});
  final int count;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: colors.surfaceElevated,
        borderRadius: BorderRadius.circular(AppDimensions.radiusSm),
        border: Border.all(color: colors.glassBorder),
      ),
      child: Text(
        context.l10n.configCapacityForced(count.toString()),
        style: AppTextStyles.bodySm(context),
      ),
    );
  }
}

// ── Section Type de réservation ─────────────────────────────────────────────

class _ReservationTypeSection extends StatelessWidget {
  const _ReservationTypeSection({
    required this.current,
    required this.onChanged,
  });

  final ReservationType current;
  final ValueChanged<ReservationType> onChanged;

  @override
  Widget build(BuildContext context) {
    final tabs = [
      context.l10n.configPresentiel,
      context.l10n.configOnline,
      context.l10n.configHybrid,
    ];
    final activeIndex = ReservationType.values.indexOf(current);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        BmSectionHeader(title: context.l10n.configReservationType),
        BmTabRow(
          tabs: tabs,
          activeIndex: activeIndex.clamp(0, 2),
          onTabSelected: (i) => onChanged(ReservationType.values[i]),
        ),
      ],
    );
  }
}

// ── Section Politique d'annulation ──────────────────────────────────────────

class _CancellationSection extends StatelessWidget {
  const _CancellationSection({
    required this.current,
    required this.customCtrl,
    required this.onChanged,
  });

  final int current;
  final TextEditingController customCtrl;
  final ValueChanged<int> onChanged;

  static const _presets = [24, 48, 72];

  @override
  Widget build(BuildContext context) {
    final isCustom = !_presets.contains(current);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        BmSectionHeader(title: context.l10n.configCancellationPolicy),
        Wrap(
          spacing: AppDimensions.gap8,
          runSpacing: AppDimensions.gap8,
          children: [
            ..._presets.map((h) {
              final isActive = current == h;
              final label = switch (h) {
                24 => context.l10n.configCancellation24h,
                48 => context.l10n.configCancellation48h,
                _ => context.l10n.configCancellation72h,
              };
              return _CancellationChip(
                label: label,
                isActive: isActive,
                onTap: () => onChanged(h),
              );
            }),
            _CancellationChip(
              label: context.l10n.configCancellationCustom,
              isActive: isCustom,
              onTap: () => onChanged(-1),
            ),
          ],
        ),
        if (isCustom) ...[
          const SizedBox(height: AppDimensions.gap10),
          BmTextField(
            controller: customCtrl,
            hint: context.l10n.configCancellationCustomHours,
            keyboardType: TextInputType.number,
            onChanged: (v) {
              final n = int.tryParse(v);
              if (n != null && n > 0) onChanged(n);
            },
          ),
        ],
      ],
    );
  }
}

class _CancellationChip extends StatelessWidget {
  const _CancellationChip({
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  final String label;
  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: isActive ? colors.blueDim : colors.surface,
          borderRadius: BorderRadius.circular(AppDimensions.radiusFull),
          border: Border.all(
            color: isActive ? AppColors.blue : colors.glassBorder,
          ),
        ),
        child: Text(
          label,
          style: AppTextStyles.label(context).copyWith(
            color: isActive ? AppColors.blue : colors.textSecondary,
          ),
        ),
      ),
    );
  }
}

// ── Section Mode de confirmation ────────────────────────────────────────────

class _ConfirmationSection extends StatelessWidget {
  const _ConfirmationSection({
    required this.current,
    required this.onChanged,
  });

  final ConfirmationMode current;
  final ValueChanged<ConfirmationMode> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        BmSectionHeader(title: context.l10n.configConfirmationMode),
        BmCheckboxItem(
          title: context.l10n.configConfirmationInstant,
          subtitle: context.l10n.configConfirmationInstantDesc,
          isChecked: current == ConfirmationMode.instant,
          onTap: () => onChanged(ConfirmationMode.instant),
        ),
        BmCheckboxItem(
          title: context.l10n.configConfirmationManual,
          subtitle: context.l10n.configConfirmationManualDesc,
          isChecked: current == ConfirmationMode.manual,
          onTap: () => onChanged(ConfirmationMode.manual),
        ),
      ],
    );
  }
}

// ── Section Visibilité ──────────────────────────────────────────────────────

class _VisibilitySection extends StatelessWidget {
  const _VisibilitySection({
    required this.current,
    required this.onChanged,
  });

  final SessionVisibility current;
  final ValueChanged<SessionVisibility> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        BmSectionHeader(title: context.l10n.configVisibility),
        BmCheckboxItem(
          title: context.l10n.configVisibilityPublic,
          subtitle: context.l10n.configVisibilityPublicDesc,
          isChecked: current == SessionVisibility.public_,
          onTap: () => onChanged(SessionVisibility.public_),
        ),
        BmCheckboxItem(
          title: context.l10n.configVisibilityPrivate,
          subtitle: context.l10n.configVisibilityPrivateDesc,
          isChecked: current == SessionVisibility.private_,
          onTap: () => onChanged(SessionVisibility.private_),
        ),
      ],
    );
  }
}
