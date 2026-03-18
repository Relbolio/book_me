/// BmContentConstraint — Contrainte de largeur responsive.
///
/// Sur téléphone (< 600px) : applique uniquement un padding horizontal.
/// Sur tablette (>= 600px) : centre le contenu et le contraint à une largeur max.
///   - [wide] = false → max 480px (formulaires)
///   - [wide] = true  → max 720px (listes, cards)
library;

import 'package:flutter/material.dart';
import '../../../config/theme/app_dimensions.dart';

class BmContentConstraint extends StatelessWidget {
  const BmContentConstraint({
    super.key,
    required this.child,
    this.wide = false,
    this.padding,
  });

  final Widget child;
  final bool wide;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    final isTablet = AppDimensions.isTablet(context);
    final maxWidth = wide
        ? AppDimensions.contentMaxWidthWide
        : AppDimensions.contentMaxWidth;
    final effectivePadding = padding ??
        EdgeInsets.symmetric(
          horizontal: AppDimensions.horizontalPadding(context),
        );

    Widget content = Padding(padding: effectivePadding, child: child);

    if (isTablet) {
      content = Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxWidth),
          child: content,
        ),
      );
    }

    return content;
  }
}
