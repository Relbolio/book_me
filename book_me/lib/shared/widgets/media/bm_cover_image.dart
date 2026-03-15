import 'package:flutter/material.dart';
import '../../../config/theme/app_colors.dart';
import '../../../config/theme/app_dimensions.dart';

/// Image de couverture pleine largeur — dégradé en bas, boutons overlay.
/// Correspond à `.cover-image` dans les wireframes.
class BmCoverImage extends StatelessWidget {
  const BmCoverImage({
    super.key,
    this.imageUrl,
    this.height = AppDimensions.coverImageHeight,
    this.leading,
    this.trailing,
  });

  final String? imageUrl;
  final double height;
  /// Widget en haut à gauche (bouton retour)
  final Widget? leading;
  /// Widget en haut à droite (bouton favoris)
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return SizedBox(
      height: height,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Image de fond
          if (imageUrl != null)
            Image.network(imageUrl!, fit: BoxFit.cover)
          else
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [colors.surfaceElevated, colors.surface],
                ),
              ),
              child: Icon(Icons.image_outlined, color: colors.textTertiary, size: 48),
            ),
          // Dégradé en bas
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            height: 80,
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [colors.background, Colors.transparent],
                ),
              ),
            ),
          ),
          // Boutons overlay
          if (leading != null || trailing != null)
            Positioned(
              top: 14,
              left: 14,
              right: 14,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  leading ?? const SizedBox.shrink(),
                  trailing ?? const SizedBox.shrink(),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
