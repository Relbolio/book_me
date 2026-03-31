import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../../../config/theme/app_colors.dart';
import '../../../config/theme/app_dimensions.dart';
import '../../../config/theme/app_text_styles.dart';
import 'bm_card.dart';

/// Carte "session en vedette" — 160px de large, image 100px + bloc texte.
/// Conçue pour les listes horizontales de sessions/offres mises en avant.
/// Usage : BmFeaturedSessionCard(title: '...', subtitle: '...', onTap: () {})
/// Le champ [creatorName] est optionnel : si fourni, il s'affiche entre le
/// titre et le sous-titre (secteur), en bodyXs + textSecondary.
class BmFeaturedSessionCard extends StatelessWidget {
  const BmFeaturedSessionCard({
    super.key,
    required this.title,
    required this.subtitle,
    this.creatorName,
    this.imageUrl,
    this.onTap,
  });

  final String title;
  final String subtitle;
  final String? creatorName;
  final String? imageUrl;
  final VoidCallback? onTap;

  static const double _cardWidth = 160.0;
  static const double _imageHeight = 90.0;
  static const double _contentPaddingH = 12.0;
  static const double _contentPaddingV = 8.0;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return SizedBox(
      width: _cardWidth,
      child: BmCard(
        padding: EdgeInsets.zero,
        margin: EdgeInsets.zero,
        onTap: onTap,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(AppDimensions.radius),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _ImageArea(
                imageUrl: imageUrl,
                colors: colors,
                isDark: isDark,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: _contentPaddingH,
                  vertical: _contentPaddingV,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      title,
                      style: AppTextStyles.bodySemibold(context),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    if (creatorName != null) ...[
                      const SizedBox(height: AppDimensions.gap4),
                      Text(
                        creatorName!,
                        style: AppTextStyles.bodyXs(context).copyWith(
                          color: AppColors.of(context).textSecondary,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                    const SizedBox(height: AppDimensions.gap4),
                    Text(
                      subtitle,
                      style: AppTextStyles.bodyXs(context),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Zone image — réseau avec fallback dégradé si imageUrl est null.
class _ImageArea extends StatelessWidget {
  const _ImageArea({
    required this.imageUrl,
    required this.colors,
    required this.isDark,
  });

  final String? imageUrl;
  final AppColorsScheme colors;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    const height = BmFeaturedSessionCard._imageHeight;

    if (imageUrl != null) {
      return CachedNetworkImage(
        imageUrl: imageUrl!,
        height: height,
        fit: BoxFit.cover,
        placeholder: (_, __) => _GradientPlaceholder(isDark: isDark),
        errorWidget: (_, __, ___) => _GradientPlaceholder(isDark: isDark),
      );
    }

    return _GradientPlaceholder(isDark: isDark);
  }
}

/// Dégradé de substitution : blue-dim → indigo 10% selon le mode.
class _GradientPlaceholder extends StatelessWidget {
  const _GradientPlaceholder({required this.isDark});

  final bool isDark;

  @override
  Widget build(BuildContext context) {
    final blueStop = isDark
        ? AppColors.blueDimDark   // rgba(59,130,246, 0.15)
        : AppColors.blueDimLight; // rgba(59,130,246, 0.08)
    final indigoStop = AppColors.indigo.withValues(alpha: 0.10);

    return Container(
      height: BmFeaturedSessionCard._imageHeight,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [blueStop, indigoStop],
        ),
      ),
    );
  }
}
