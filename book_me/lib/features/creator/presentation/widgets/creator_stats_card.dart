import 'package:flutter/material.dart';
import '../../../../config/theme/app_colors.dart';
import '../../../../config/theme/app_text_styles.dart';
import '../../../../core/extensions/context_ext.dart';
import '../../../../shared/widgets/shared_widgets.dart';

/// Carte de statistiques rapides du créateur — 3 colonnes :
/// sessions total, taux remplissage, revenus.
class CreatorStatsCard extends StatelessWidget {
  const CreatorStatsCard({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return BmCard(
      child: Row(
        children: [
          _StatColumn(
            value: '0',
            valueColor: AppColors.blue,
            label: l10n.totalSessions,
          ),
          _Divider(),
          _StatColumn(
            value: '0%',
            valueColor: AppColors.green,
            label: l10n.fillRate,
          ),
          _Divider(),
          _StatColumn(
            value: '0 FCFA',
            label: l10n.revenue,
          ),
        ],
      ),
    );
  }
}

class _StatColumn extends StatelessWidget {
  const _StatColumn({
    required this.value,
    required this.label,
    this.valueColor,
  });

  final String value;
  final String label;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final valueStyle = AppTextStyles.statValue(context).copyWith(
      color: valueColor ?? colors.textPrimary,
    );

    return Expanded(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(value, style: valueStyle, textAlign: TextAlign.center),
          const SizedBox(height: 4),
          Text(
            label,
            style: AppTextStyles.statLabel(context),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _Divider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Container(
      width: 1,
      height: 36,
      color: colors.glassBorder,
      margin: const EdgeInsets.symmetric(horizontal: 8),
    );
  }
}
