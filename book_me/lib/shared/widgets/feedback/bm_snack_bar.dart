import 'package:flutter/material.dart';
import '../../../config/theme/app_colors.dart';
import '../../../config/theme/app_dimensions.dart';
import '../../../config/theme/app_text_styles.dart';

/// SnackBar premium BookMe — variantes success / error / info.
/// Usage : ScaffoldMessenger.of(context).showSnackBar(buildBmSnackBar(...))
/// Ou via context.showSnackBar() / context.showBmSnackBar()
enum BmSnackBarVariant { success, error, info }

class BmSnackBar extends StatelessWidget {
  const BmSnackBar({
    super.key,
    required this.message,
    this.variant = BmSnackBarVariant.info,
    this.showClose = false,
    this.onClose,
  });

  final String message;
  final BmSnackBarVariant variant;
  final bool showClose;
  final VoidCallback? onClose;

  Color _accentColor() => switch (variant) {
        BmSnackBarVariant.success => AppColors.green,
        BmSnackBarVariant.error => AppColors.red,
        BmSnackBarVariant.info => AppColors.blue,
      };

  Color _dimColor(AppColorsScheme colors) => switch (variant) {
        BmSnackBarVariant.success => colors.greenDim,
        BmSnackBarVariant.error => colors.redDim,
        BmSnackBarVariant.info => colors.blueDim,
      };

  IconData _icon() => switch (variant) {
        BmSnackBarVariant.success => Icons.check_circle_outlined,
        BmSnackBarVariant.error => Icons.error_outline,
        BmSnackBarVariant.info => Icons.info_outline,
      };

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final accent = _accentColor();

    return Container(
      decoration: BoxDecoration(
        color: Color.alphaBlend(_dimColor(colors), colors.surfaceElevated),
        borderRadius: BorderRadius.circular(AppDimensions.radiusSm),
        border: Border.all(color: accent.withValues(alpha: 0.40)),
        boxShadow: AppDimensions.cardShadow(context),
      ),
      clipBehavior: Clip.hardEdge,
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Bande d'accentuation gauche
            Container(
              width: 3,
              color: accent,
            ),
            // Contenu principal
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppDimensions.gap14,
                  vertical: AppDimensions.gap12,
                ),
                child: Row(
                  children: [
                    Icon(_icon(), size: AppDimensions.iconLg, color: accent),
                    const SizedBox(width: AppDimensions.gap10),
                    Expanded(
                      child: Text(
                        message,
                        style: AppTextStyles.bodySm(context).copyWith(
                          color: colors.textPrimary,
                        ),
                      ),
                    ),
                    if (showClose) ...[
                      const SizedBox(width: AppDimensions.gap10),
                      GestureDetector(
                        onTap: onClose,
                        child: Icon(
                          Icons.close,
                          size: AppDimensions.iconSm,
                          color: colors.textTertiary,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Construit un [SnackBar] natif transparent encapsulant [BmSnackBar].
SnackBar buildBmSnackBar({
  required BuildContext context,
  required String message,
  BmSnackBarVariant variant = BmSnackBarVariant.info,
  Duration duration = const Duration(seconds: 3),
}) {
  return SnackBar(
    content: BmSnackBar(
      message: message,
      variant: variant,
      showClose: true,
      onClose: () => ScaffoldMessenger.of(context).hideCurrentSnackBar(),
    ),
    backgroundColor: Colors.transparent,
    elevation: 0,
    behavior: SnackBarBehavior.floating,
    margin: const EdgeInsets.symmetric(
      horizontal: AppDimensions.screenPadding,
      vertical: AppDimensions.gap8,
    ),
    padding: EdgeInsets.zero,
    duration: duration,
  );
}
