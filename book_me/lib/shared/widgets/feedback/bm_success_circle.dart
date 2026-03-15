import 'package:flutter/material.dart';
import '../../../config/theme/app_colors.dart';
import '../../../config/theme/app_dimensions.dart';

/// Cercle de succès — 80px, fond green-dim, icône check verte.
/// Correspond à `.success-circle` dans les wireframes.
class BmSuccessCircle extends StatelessWidget {
  const BmSuccessCircle({super.key, this.size = AppDimensions.successCircleSize});

  final double size;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: colors.greenDim,
        boxShadow: [
          BoxShadow(
            color: AppColors.green.withValues(alpha: 0.25),
            blurRadius: 32,
          ),
        ],
      ),
      child: Center(
        child: Icon(
          Icons.check,
          color: AppColors.green,
          size: size * 0.45,
        ),
      ),
    );
  }
}
