import 'dart:ui';
import 'package:flutter/material.dart';
import '../../../config/theme/app_colors.dart';
import '../../../config/theme/app_dimensions.dart';

/// Barre d'action fixée en bas — glassmorphisme, contient un bouton CTA.
/// Correspond à `.sticky-cta` dans les wireframes.
class BmStickyCta extends StatelessWidget {
  const BmStickyCta({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    Widget bar = Container(
      padding: const EdgeInsets.fromLTRB(
        AppDimensions.screenPadding,
        14,
        AppDimensions.screenPadding,
        14,
      ),
      decoration: BoxDecoration(
        color: isDark
            ? const Color(0xFF0F172A).withValues(alpha: 0.95)
            : Colors.white.withValues(alpha: 0.95),
        border: Border(top: BorderSide(color: colors.glassBorder)),
      ),
      child: AppDimensions.isTablet(context)
          ? Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  maxWidth: AppDimensions.contentMaxWidthWide,
                ),
                child: child,
              ),
            )
          : child,
    );

    if (isDark) {
      bar = ClipRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
          child: bar,
        ),
      );
    }

    return bar;
  }
}
