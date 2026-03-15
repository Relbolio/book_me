import 'package:flutter/material.dart';
import '../../../config/theme/app_colors.dart';
import '../../../config/theme/app_dimensions.dart';
import '../../../config/theme/app_text_styles.dart';
import '../buttons/bm_primary_button.dart';
import '../buttons/bm_ghost_button.dart';

/// Dialogue de confirmation — callback onConfirm, style design system.
/// Helper : showBmConfirmDialog(context, title:…, description:…, …)
Future<void> showBmConfirmDialog({
  required BuildContext context,
  required String title,
  required String description,
  required String confirmLabel,
  required String cancelLabel,
  required VoidCallback onConfirm,
}) {
  return showDialog<void>(
    context: context,
    builder: (_) => BmConfirmDialog(
      title: title,
      description: description,
      confirmLabel: confirmLabel,
      cancelLabel: cancelLabel,
      onConfirm: onConfirm,
    ),
  );
}

/// Widget dialogue de confirmation avec callback onConfirm.
class BmConfirmDialog extends StatelessWidget {
  const BmConfirmDialog({
    super.key,
    required this.title,
    required this.description,
    required this.confirmLabel,
    required this.cancelLabel,
    required this.onConfirm,
  });

  final String title;
  final String description;
  final String confirmLabel;
  final String cancelLabel;
  final VoidCallback onConfirm;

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
            const SizedBox(height: AppDimensions.gap8),
            Text(description, style: AppTextStyles.bodySm(context)),
            const SizedBox(height: AppDimensions.gap24),
            Row(
              children: [
                Expanded(
                  child: BmGhostButton(
                    label: cancelLabel,
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ),
                const SizedBox(width: AppDimensions.gap12),
                Expanded(
                  child: BmPrimaryButton(
                    label: confirmLabel,
                    onPressed: () {
                      Navigator.of(context).pop();
                      onConfirm();
                    },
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
