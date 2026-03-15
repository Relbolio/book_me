import 'package:flutter/material.dart';
import '../../../config/theme/app_colors.dart';
import '../../../config/theme/app_dimensions.dart';

/// Séparateur horizontal — couleur glass-border, marge 14px.
/// Correspond à `.divider` dans les wireframes.
class BmDivider extends StatelessWidget {
  const BmDivider({super.key, this.margin});

  final double? margin;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final m = margin ?? AppDimensions.cardGap;

    return Container(
      height: 1,
      margin: EdgeInsets.symmetric(vertical: m),
      color: colors.glassBorder,
    );
  }
}
