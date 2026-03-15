import 'package:flutter/material.dart';
import '../../../config/theme/app_colors.dart';
import '../../../config/theme/app_dimensions.dart';
import '../../../config/theme/app_text_styles.dart';
import '../../../core/extensions/context_ext.dart';
import '../widgets/buttons/bm_primary_button.dart';
import '../widgets/buttons/bm_ghost_button.dart';

/// Dialogue de confirmation — titre, message, bouton confirmer + annuler.
/// Style premium cohérent avec le reste de l'app.
Future<bool?> showBmConfirmDialog({
  required BuildContext context,
  required String title,
  required String message,
  String? confirmLabel,
  String? cancelLabel,
  bool isDangerous = false,
}) {
  return showDialog<bool>(
    context: context,
    builder: (ctx) => BmConfirmDialog(
      title: title,
      message: message,
      confirmLabel: confirmLabel ?? context.l10n.confirm,
      cancelLabel: cancelLabel ?? context.l10n.cancel,
      isDangerous: isDangerous,
    ),
  );
}

/// Widget dialogue de confirmation
class BmConfirmDialog extends StatelessWidget {
  const BmConfirmDialog({
    super.key,
    required this.title,
    required this.message,
    required this.confirmLabel,
    required this.cancelLabel,
    this.isDangerous = false,
  });

  final String title;
  final String message;
  final String confirmLabel;
  final String cancelLabel;
  /// Si vrai, le bouton de confirmation devient rouge
  final bool isDangerous;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Dialog(
      backgroundColor: colors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimensions.radius),
        side: BorderSide(color: colors.glassBorder),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppDimensions.cardPadding),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: AppTextStyles.h3(context)),
            const SizedBox(height: 8),
            Text(message, style: AppTextStyles.bodySm(context)),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: BmGhostButton(
                    label: cancelLabel,
                    onPressed: () => Navigator.of(context).pop(false),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: isDangerous
                      ? ElevatedButton(
                          onPressed: () => Navigator.of(context).pop(true),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.red,
                            foregroundColor: Colors.white,
                            minimumSize: const Size(double.infinity, AppDimensions.buttonHeight),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(AppDimensions.radiusXs),
                            ),
                          ),
                          child: Text(confirmLabel,
                              style: AppTextStyles.bodySemibold(context)
                                  .copyWith(color: Colors.white)),
                        )
                      : BmPrimaryButton(
                          label: confirmLabel,
                          onPressed: () => Navigator.of(context).pop(true),
                        ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
