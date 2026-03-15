import 'package:flutter/material.dart';
import '../../../../config/theme/app_dimensions.dart';
import '../../../../config/theme/app_text_styles.dart';
import '../../../../shared/widgets/shared_widgets.dart';

/// Section "ou / Bouton social" commune aux écrans login et register.
class AuthSocialSection extends StatelessWidget {
  const AuthSocialSection({
    super.key,
    required this.orLabel,
    required this.googleLabel,
    this.onGooglePressed,
  });

  final String orLabel;
  final String googleLabel;
  final VoidCallback? onGooglePressed;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            const Expanded(child: BmDivider(margin: 0.0)),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppDimensions.gap12),
              child: Text(orLabel, style: AppTextStyles.label(context)),
            ),
            const Expanded(child: BmDivider(margin: 0.0)),
          ],
        ),
        const SizedBox(height: AppDimensions.cardGap),
        BmSocialAuthButton(
          label: googleLabel,
          onPressed: onGooglePressed,
          icon: const _GoogleLogo(),
        ),
      ],
    );
  }
}

/// Logo Google stylisé — "G" multicolore, évite une dépendance SVG externe.
class _GoogleLogo extends StatelessWidget {
  const _GoogleLogo();

  @override
  Widget build(BuildContext context) {
    return const Text(
      'G',
      style: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w700,
        color: Color(0xFF4285F4),
        height: 1,
      ),
      textAlign: TextAlign.center,
    );
  }
}
