import 'package:flutter/material.dart';
import '../../../config/theme/app_colors.dart';
import '../../../config/theme/app_dimensions.dart';
import '../../../config/theme/app_text_styles.dart';

/// Champ de sélection (dropdown) BookMe — visuellement identique à BmTextField.
/// Fond surface, bordure glass, bordure bleue au focus, label optionnel au-dessus.
/// Utilisation : `BmSelectField<String>(items: [...], onChanged: ...)`
class BmSelectField<T> extends StatelessWidget {
  const BmSelectField({
    super.key,
    this.label,
    this.hint,
    required this.items,
    required this.onChanged,
    this.value,
    this.validator,
    this.enabled = true,
  });

  /// Label affiché au-dessus du champ (optionnel)
  final String? label;

  /// Texte indicatif affiché quand aucune valeur n'est sélectionnée
  final String? hint;

  /// Valeur actuellement sélectionnée
  final T? value;

  /// Liste des options du dropdown
  final List<DropdownMenuItem<T>> items;

  /// Callback déclenché à chaque changement de sélection
  final ValueChanged<T?> onChanged;

  /// Validateur de formulaire optionnel
  final FormFieldValidator<T>? validator;

  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    OutlineInputBorder border(Color color, {double width = 1.0}) =>
        OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radiusXs),
          borderSide: BorderSide(color: color, width: width),
        );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (label != null) ...[
          Text(label!, style: AppTextStyles.label(context)),
          const SizedBox(height: AppDimensions.gap6),
        ],
        DropdownButtonFormField<T>(
          initialValue: value,
          items: items,
          onChanged: enabled ? onChanged : null,
          validator: validator,
          style: AppTextStyles.body(context),
          dropdownColor: colors.surface,
          icon: Icon(
            Icons.keyboard_arrow_down_rounded,
            color: colors.textTertiary,
            size: AppDimensions.iconLg,
          ),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle:
                AppTextStyles.body(context).copyWith(color: colors.textTertiary),
            filled: true,
            fillColor: colors.surface,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 12,
            ),
            enabledBorder: border(colors.glassBorder),
            focusedBorder: border(AppColors.blue, width: 1.5),
            errorBorder: border(AppColors.red),
            focusedErrorBorder: border(AppColors.red, width: 1.5),
            disabledBorder:
                border(colors.glassBorder.withValues(alpha: 0.4)),
          ),
        ),
      ],
    );
  }
}
