import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../../config/theme/app_colors.dart';
import '../../../../../../config/theme/app_dimensions.dart';
import '../../../../../../config/theme/app_text_styles.dart';
import '../../../../../../core/extensions/context_ext.dart';
import '../../../../../../shared/widgets/layout/bm_section_header.dart';
import '../../../../providers/session_draft_provider.dart';

/// Formulaire plages larges — Matin / Après-midi / Journée complète.
/// Utilisé pour ScheduleType.largePlages (Services à domicile).
class LargePlagesForm extends ConsumerWidget {
  const LargePlagesForm({super.key});

  static const _matin = 'matin';
  static const _apresMidi = 'apres-midi';
  static const _journee = 'journee';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final draft = ref.watch(sessionDraftProvider);
    final controller = ref.read(sessionDraftProvider.notifier);
    final selected = draft.largePlageType;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        BmSectionHeader(title: context.l10n.scheduleLargePlages),
        _PlageOption(
          value: _matin,
          label: context.l10n.scheduleMorning,
          icon: Icons.wb_sunny_outlined,
          isSelected: selected == _matin,
          onTap: () => controller.updateLargePlageType(
            selected == _matin ? null : _matin,
          ),
        ),
        const SizedBox(height: AppDimensions.gap8),
        _PlageOption(
          value: _apresMidi,
          label: context.l10n.scheduleAfternoon,
          icon: Icons.wb_cloudy_outlined,
          isSelected: selected == _apresMidi,
          onTap: () => controller.updateLargePlageType(
            selected == _apresMidi ? null : _apresMidi,
          ),
        ),
        const SizedBox(height: AppDimensions.gap8),
        _PlageOption(
          value: _journee,
          label: context.l10n.scheduleFullDay,
          icon: Icons.light_mode_outlined,
          isSelected: selected == _journee,
          onTap: () => controller.updateLargePlageType(
            selected == _journee ? null : _journee,
          ),
        ),
      ],
    );
  }
}

class _PlageOption extends StatelessWidget {
  const _PlageOption({
    required this.value,
    required this.label,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  final String value;
  final String label;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: isSelected ? colors.blueDim : colors.surface,
          borderRadius: BorderRadius.circular(AppDimensions.radiusSm),
          border: Border.all(
            color: isSelected ? AppColors.blue : colors.glassBorder,
          ),
        ),
        child: Row(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                color: isSelected ? AppColors.blue : Colors.transparent,
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected ? AppColors.blue : colors.textTertiary,
                  width: 2,
                ),
              ),
              child: isSelected
                  ? const Icon(Icons.check, color: Colors.white, size: 13)
                  : null,
            ),
            const SizedBox(width: 14),
            Icon(
              icon,
              size: AppDimensions.iconLg,
              color: isSelected ? AppColors.blue : colors.textTertiary,
            ),
            const SizedBox(width: AppDimensions.gap8),
            Expanded(
              child: Text(
                label,
                style: AppTextStyles.bodyMedium(context).copyWith(
                  color: isSelected ? colors.textPrimary : colors.textSecondary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
