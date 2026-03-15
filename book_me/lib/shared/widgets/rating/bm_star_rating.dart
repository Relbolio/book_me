import 'package:flutter/material.dart';
import '../../../config/theme/app_colors.dart';
import '../../../config/theme/app_dimensions.dart';

/// Notation par étoiles — étoiles pleines/vides, amber, taille configurable.
/// Correspond à `.stars` / `.star-rating` dans les wireframes.
class BmStarRating extends StatelessWidget {
  const BmStarRating({
    super.key,
    required this.rating,
    this.maxStars = 5,
    this.size = AppDimensions.iconXs,
    this.onRate,
  });

  final double rating;
  final int maxStars;
  final double size;
  /// Si fourni, le widget devient interactif
  final ValueChanged<int>? onRate;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(maxStars, (i) {
        final filled = i < rating.round();
        final icon = onRate != null
            ? GestureDetector(
                onTap: () => onRate!(i + 1),
                child: _star(filled, size, colors),
              )
            : _star(filled, size, colors);
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 1),
          child: icon,
        );
      }),
    );
  }

  Widget _star(bool filled, double size, AppColorsScheme colors) {
    return Icon(
      filled ? Icons.star_rounded : Icons.star_outline_rounded,
      color: filled ? AppColors.amber : colors.textTertiary,
      size: size,
    );
  }
}
