/// Widget d'une page individuelle de l'onboarding.
/// Affiche une illustration (asset image) dans un cercle blueDim, un titre h2 et
/// une description bodySm, tous centrés verticalement.
library;

import 'package:flutter/material.dart';

import '../../../../config/theme/app_colors.dart';
import '../../../../config/theme/app_dimensions.dart';
import '../../../../config/theme/app_text_styles.dart';

/// Une slide de l'onboarding : illustration + titre + description.
class OnboardingSlide extends StatelessWidget {
  final String imagePath;
  final String title;
  final String description;

  const OnboardingSlide({
    super.key,
    required this.imagePath,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppDimensions.screenPadding * 2),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Illustration : cercle blueDim avec image asset
          Container(
            width: 200,
            height: 200,
            decoration: BoxDecoration(
              color: colors.blueDim,
              shape: BoxShape.circle,
            ),
            child: ClipOval(
              child: Image.asset(
                imagePath,
                width: 200,
                height: 200,
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: AppDimensions.gap24),
          // Titre
          Text(
            title,
            style: AppTextStyles.h2(context),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppDimensions.gap12),
          // Description
          Text(
            description,
            style: AppTextStyles.bodySm(context),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
