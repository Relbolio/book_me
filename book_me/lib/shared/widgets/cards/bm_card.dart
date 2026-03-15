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
        border: Border(
          left: borderLeft != null
              ? BorderSide(color: borderLeft!, width: 3)
              : BorderSide(color: colors.glassBorder),
          top: BorderSide(color: colors.glassBorder),
          right: BorderSide(color: colors.glassBorder),
          bottom: BorderSide(color: colors.glassBorder),
        ),
        boxShadow: AppDimensions.cardShadow(context),
      ),
      child: Padding(
        padding: padding ?? const EdgeInsets.all(AppDimensions.cardPadding),
        child: child,
      ),
    );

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
