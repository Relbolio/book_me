import 'package:flutter/material.dart';
import '../../../../config/theme/app_text_styles.dart';
import '../../../../config/theme/app_dimensions.dart';

/// En-tête commun des écrans d'authentification — titre h2 + sous-titre.
class AuthHeader extends StatelessWidget {
  const AuthHeader({super.key, required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: AppTextStyles.h2(context)),
        const SizedBox(height: AppDimensions.gap6),
        Text(subtitle, style: AppTextStyles.bodySm(context)),
      ],
    );
  }
}
