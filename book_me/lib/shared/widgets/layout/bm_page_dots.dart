/// BmPageDots — Indicateur de pagination animé.
/// Affiche une rangée de points dont le point actif prend
/// une forme de pilule bleue (20×8px). Les points inactifs
/// sont des cercles (8×8px) de couleur surfaceElevated.
/// Usage : BmPageDots(total: 3, current: pageIndex)
library;

import 'package:flutter/material.dart';

import '../../../config/theme/app_colors.dart';
import '../../../config/theme/app_dimensions.dart';

/// Indicateur de pages pour les carrousels et les onboarding flows.
class BmPageDots extends StatelessWidget {
  /// Nombre total de pages.
  final int total;

  /// Index de la page courante (0-based).
  final int current;

  const BmPageDots({
    super.key,
    required this.total,
    required this.current,
  });

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(total, (index) {
        final isActive = index == current;
        return Padding(
          padding: EdgeInsets.only(
            right: index < total - 1 ? AppDimensions.gap6 : 0,
          ),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            curve: Curves.ease,
            width: isActive ? 20.0 : 8.0,
            height: 8.0,
            decoration: BoxDecoration(
              color: isActive ? AppColors.blue : colors.surfaceElevated,
              borderRadius: BorderRadius.circular(AppDimensions.radiusFull),
            ),
          ),
        );
      }),
    );
  }
}
