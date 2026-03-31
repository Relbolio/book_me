import 'package:flutter/material.dart';
import '../../../config/theme/app_colors.dart';
import '../../../config/theme/app_dimensions.dart';
import '../../../config/theme/app_text_styles.dart';
import '../../../core/extensions/context_ext.dart';

/// Barre de recherche — icône loupe, fond surface, radius 14.
/// Correspond à `.search-bar` dans les wireframes.
class BmSearchBar extends StatelessWidget {
  const BmSearchBar({
    super.key,
    this.hint,
    this.onChanged,
    this.onTap,
    this.controller,
    this.autofocus = false,
    this.readOnly = false,
  });

  /// Si null, utilise la traduction `context.l10n.searchHint`
  final String? hint;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onTap;
  final TextEditingController? controller;
  final bool autofocus;
  /// Mode lecture seule — utile pour naviguer vers un écran de recherche dédié.
  final bool readOnly;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final effectiveHint = hint ?? context.l10n.searchHint;

    return GestureDetector(
      onTap: readOnly ? onTap : null,
      child: Container(
        height: AppDimensions.inputHeight,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(AppDimensions.radius),
          border: Border.all(color: colors.glassBorder),
        ),
        child: readOnly
            ? Row(
                children: [
                  Icon(Icons.search, color: colors.textTertiary, size: AppDimensions.iconMd),
                  const SizedBox(width: 10),
                  Text(effectiveHint, style: AppTextStyles.body(context).copyWith(color: colors.textTertiary)),
                ],
              )
            : Row(
                children: [
                  Icon(Icons.search, color: colors.textTertiary, size: AppDimensions.iconMd),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextField(
                      controller: controller,
                      onChanged: onChanged,
                      autofocus: autofocus,
                      style: AppTextStyles.body(context),
                      cursorColor: AppColors.blue,
                      decoration: InputDecoration(
                        hintText: effectiveHint,
                        hintStyle: AppTextStyles.body(context).copyWith(color: colors.textTertiary),
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
