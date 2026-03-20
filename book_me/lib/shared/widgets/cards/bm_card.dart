import 'dart:ui';
import 'package:flutter/material.dart';
import '../../../config/theme/app_colors.dart';
import '../../../config/theme/app_dimensions.dart';

/// Card glassmorphisme BookMe — verre flouté en dark, blanc avec ombre en light.
/// Correspond à `.card` dans les wireframes.
class BmCard extends StatelessWidget {
  const BmCard({
    super.key,
    required this.child,
    this.padding,
    this.margin,
    this.borderLeft,
    this.onTap,
  });

  final Widget child;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  /// Bordure latérale colorée (ex: blue pour `.card-blue`)
  final Color? borderLeft;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    Widget card = Container(
      margin: margin ?? const EdgeInsets.only(bottom: AppDimensions.cardGap),
      decoration: BoxDecoration(
        color: colors.glass,
        borderRadius: BorderRadius.circular(AppDimensions.radius),
        border: Border.all(color: colors.glassBorder),
        boxShadow: AppDimensions.cardShadow(context),
      ),
      child: Padding(
        padding: padding ?? const EdgeInsets.all(AppDimensions.cardPadding),
        child: child,
      ),
    );

    // Accent colore a gauche (superpose sur la bordure uniforme)
    if (borderLeft != null) {
      card = Stack(
        children: [
          card,
          Positioned(
            left: 0,
            top: 0,
            bottom: 0,
            child: Container(
              width: 3,
              decoration: BoxDecoration(
                color: borderLeft,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(AppDimensions.radius),
                  bottomLeft: Radius.circular(AppDimensions.radius),
                ),
              ),
            ),
          ),
        ],
      );
    }

    // Glassmorphisme avec backdrop blur uniquement en dark mode
    if (isDark) {
      card = ClipRRect(
        borderRadius: BorderRadius.circular(AppDimensions.radius),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
          child: card,
        ),
      );
    }

    if (onTap != null) {
      card = GestureDetector(onTap: onTap, child: card);
    }

    return card;
  }
}
