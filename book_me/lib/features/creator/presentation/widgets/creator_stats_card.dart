import 'package:flutter/material.dart';

import '../../../../config/theme/app_colors.dart';
import '../../../../config/theme/app_text_styles.dart';
import '../../../../core/extensions/context_ext.dart';
import '../../../../data/Datamodel/enums/session_status.dart';
import '../../../../data/Datamodel/models/session.dart';
import '../../../../shared/widgets/shared_widgets.dart';

/// Carte de statistiques rapides du créateur — 3 colonnes :
/// sessions publiées, taux remplissage (placeholder), revenus (placeholder).
/// Reçoit la liste de sessions pour calculer les compteurs réels.
class CreatorStatsCard extends StatelessWidget {
  const CreatorStatsCard({super.key, this.sessions});

  /// Liste des sessions du créateur. null = données en cours de chargement.
  final List<Session>? sessions;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final publishedCount = sessions
            ?.where((s) => s.status == SessionStatus.published)
            .length ??
        0;
    final countLabel = sessions == null ? '—' : '$publishedCount';

    return BmCard(
      child: Row(
        children: [
          _StatColumn(
            value: countLabel,
            valueColor: AppColors.blue,
            label: l10n.totalSessions,
          ),
          _Divider(),
          _StatColumn(
            value: '—',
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
