import 'package:flutter/material.dart';

import '../../../../../../config/theme/app_colors.dart';
import '../../../../../../config/theme/app_dimensions.dart';
import '../../../../../../config/theme/app_text_styles.dart';
import '../../../../../../core/extensions/context_ext.dart';
import '../../../../../../data/Datamodel/sector_config/sector_config.dart';
import '../../../../../../shared/widgets/inputs/bm_text_field.dart';
import 'l10n_key_resolver.dart';

/// Construit dynamiquement les champs sectoriels d'un service.
/// Chaque [ServiceFieldConfig] génère un widget selon son [FieldType].
/// Les contrôleurs et valeurs sont gérés par le parent via [data] et [onChanged].
class SectorFieldsBuilder extends StatelessWidget {
  const SectorFieldsBuilder({
    super.key,
    required this.fields,
    required this.data,
    required this.onChanged,
  });

  final List<ServiceFieldConfig> fields;
  final Map<String, dynamic> data;
  final void Function(String key, dynamic value) onChanged;

  @override
  Widget build(BuildContext context) {
    if (fields.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: fields.map((field) {
        return Padding(
          padding: const EdgeInsets.only(bottom: AppDimensions.gap14),
          child: _buildField(context, field),
        );
      }).toList(),
    );
  }

  Widget _buildField(BuildContext context, ServiceFieldConfig field) {
    final l10n = context.l10n;
    final label = resolveL10nKey(l10n, field.labelKey);
    final placeholder = resolveL10nKey(l10n, field.placeholderKey);

    switch (field.type) {
      case FieldType.text:
        return _TextSectorField(
          field: field,
          label: label,
          placeholder: placeholder,
          value: data[field.key] as String? ?? '',
          onChanged: (v) => onChanged(field.key, v),
        );

      case FieldType.number:
        return _TextSectorField(
          field: field,
          label: label,
          placeholder: placeholder,
          value: data[field.key]?.toString() ?? '',
          numeric: true,
          onChanged: (v) => onChanged(field.key, v),
        );

      case FieldType.duration:
        return _TextSectorField(
          field: field,
          label: label,
          placeholder: placeholder,
          value: data[field.key]?.toString() ?? '',
          numeric: true,
          onChanged: (v) => onChanged(field.key, v),
        );

      case FieldType.select:
        return _SelectSectorField(
          field: field,
          label: label,
          placeholder: placeholder,
          value: data[field.key] as String?,
          onChanged: (v) => onChanged(field.key, v),
        );

      case FieldType.toggle:
        return _ToggleSectorField(
          label: label,
          hint: placeholder,
          value: data[field.key] as bool? ?? false,
          onChanged: (v) => onChanged(field.key, v),
        );
    }
  }
}

// ── Champ texte / numérique ────────────────────────────────────────────────

class _TextSectorField extends StatefulWidget {
  const _TextSectorField({
    required this.field,
    required this.label,
    required this.placeholder,
    required this.value,
    required this.onChanged,
    this.numeric = false,
  });

  final ServiceFieldConfig field;
  final String label;
  final String placeholder;
  final String value;
  final ValueChanged<String> onChanged;
  final bool numeric;

  @override
  State<_TextSectorField> createState() => _TextSectorFieldState();
}

class _TextSectorFieldState extends State<_TextSectorField> {
  late final TextEditingController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = TextEditingController(text: widget.value);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BmTextField(
      controller: _ctrl,
      label: widget.label,
      hint: widget.placeholder,
      keyboardType: widget.numeric
          ? const TextInputType.numberWithOptions(decimal: false)
          : TextInputType.text,
      onChanged: widget.onChanged,
    );
  }
}

// ── Champ sélection (dropdown) ─────────────────────────────────────────────

class _SelectSectorField extends StatelessWidget {
  const _SelectSectorField({
    required this.field,
    required this.label,
    required this.placeholder,
    required this.value,
    required this.onChanged,
  });

  final ServiceFieldConfig field;
  final String label;
  final String placeholder;
  final String? value;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = AppColors.of(context);
    final options = field.optionKeys ?? [];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppTextStyles.label(context)),
        const SizedBox(height: 6),
        DropdownButtonFormField<String>(
          value: value,
          hint: Text(
            placeholder,
            style: AppTextStyles.body(context).copyWith(color: colors.textTertiary),
          ),
          isExpanded: true,
          dropdownColor: colors.surface,
          style: AppTextStyles.body(context),
          decoration: InputDecoration(
            filled: true,
            fillColor: colors.surface,
            contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppDimensions.radiusXs),
              borderSide: BorderSide(color: colors.glassBorder),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppDimensions.radiusXs),
              borderSide: const BorderSide(color: AppColors.blue, width: 1.5),
            ),
          ),
          items: options.map((optKey) {
            final label = resolveL10nKey(l10n, optKey);
            return DropdownMenuItem<String>(
              value: optKey,
              child: Text(label, style: AppTextStyles.body(context)),
            );
          }).toList(),
          onChanged: onChanged,
        ),
      ],
    );
  }
}

// ── Champ toggle ──────────────────────────────────────────────────────────

class _ToggleSectorField extends StatelessWidget {
  const _ToggleSectorField({
    required this.label,
    required this.hint,
    required this.value,
    required this.onChanged,
  });

  final String label;
  final String hint;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.gap14,
        vertical: AppDimensions.gap10,
      ),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(AppDimensions.radiusXs),
        border: Border.all(color: colors.glassBorder),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: AppTextStyles.bodySemibold(context)),
                if (hint.isNotEmpty) ...[
                  const SizedBox(height: 2),
                  Text(hint, style: AppTextStyles.bodySm(context)),
                ],
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: AppColors.blue,
          ),
        ],
      ),
    );
  }
}
