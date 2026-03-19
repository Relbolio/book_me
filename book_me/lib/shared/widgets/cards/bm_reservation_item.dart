import 'package:flutter/material.dart';
import '../../../config/theme/app_colors.dart';
import '../../../config/theme/app_dimensions.dart';
import '../../../config/theme/app_text_styles.dart';

/// Ligne de réservation compacte pour la liste "aujourd'hui" du créateur.
/// Affiche l'avatar initiales, le nom/session et une puce horaire bleue.
class BmReservationItem extends StatelessWidget {
  const BmReservationItem({
    super.key,
    required this.initials,
    required this.name,
    required this.sessionInfo,
    required this.time,
  });

  /// 2 lettres des initiales du client
  final String initials;

  /// Nom complet du client
  final String name;

  /// Nom ou description de la session
  final String sessionInfo;

  /// Heure affichée (ex. "14:30")
  final String time;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          // ── Avatar initiales ──────────────────────
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: colors.surfaceElevated,
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: Text(
              initials,
              style: AppTextStyles.label(context).copyWith(fontSize: 11),
            ),
          ),

          const SizedBox(width: 12),

          // ── Nom + session ─────────────────────────
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: AppTextStyles.bodyMedium(context)),
                const SizedBox(height: 2),
                Text(
                  sessionInfo,
                  style: AppTextStyles.bodySm(context),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),

          // ── Puce horaire ──────────────────────────
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: colors.blueDim,
              borderRadius: BorderRadius.circular(AppDimensions.radiusFull),
            ),
            child: Text(
              time,
              style: AppTextStyles.label(context).copyWith(
                color: AppColors.blue,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
