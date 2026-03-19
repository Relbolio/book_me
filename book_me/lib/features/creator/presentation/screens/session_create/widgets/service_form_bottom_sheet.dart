import 'package:flutter/material.dart';

import '../../../../../../config/theme/app_colors.dart';
import '../../../../../../config/theme/app_dimensions.dart';
import '../../../../../../config/theme/app_text_styles.dart';
import '../../../../../../core/extensions/context_ext.dart';
import '../../../../../../data/Datamodel/sector_config/sector_config.dart';
import '../../../../../../shared/widgets/buttons/bm_outline_button.dart';
import '../../../../../../shared/widgets/buttons/bm_primary_button.dart';
import '../../../../../../shared/widgets/inputs/bm_text_field.dart';
import '../../../../providers/session_draft_provider.dart';
import 'l10n_key_resolver.dart';
import 'sector_fields_builder.dart';

/// Ouvre le bottom sheet de formulaire de service.
/// [initialService] pré-remplit les champs en mode édition.
/// [onSave] est appelé avec le [DraftService] validé.
void showServiceFormBottomSheet({
  required BuildContext context,
  required SectorConfig sectorConfig,
  DraftService? initialService,
  required void Function(DraftService service) onSave,
}) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => _ServiceFormSheet(
      sectorConfig: sectorConfig,
      initialService: initialService,
      onSave: onSave,
    ),
  );
}

// ── Sheet interne ──────────────────────────────────────────────────────────

class _ServiceFormSheet extends StatefulWidget {
  const _ServiceFormSheet({
    required this.sectorConfig,
    required this.initialService,
    required this.onSave,
  });

  final SectorConfig sectorConfig;
  final DraftService? initialService;
  final void Function(DraftService) onSave;

  @override
  State<_ServiceFormSheet> createState() => _ServiceFormSheetState();
}

class _ServiceFormSheetState extends State<_ServiceFormSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameCtrl;
  late final TextEditingController _descCtrl;
  late final Map<String, dynamic> _sectorData;

  @override
  void initState() {
    super.initState();
    final svc = widget.initialService;
    _nameCtrl = TextEditingController(text: svc?.name ?? '');
    _descCtrl = TextEditingController(text: svc?.description ?? '');
    _sectorData = Map<String, dynamic>.from(svc?.sectorData ?? {});
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  }

  void _handleSave() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    widget.onSave(
      DraftService(
        name: _nameCtrl.text.trim(),
        description: _descCtrl.text.trim(),
        sectorData: Map<String, dynamic>.from(_sectorData),
      ),
    );
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = AppColors.of(context);
    final labels = widget.sectorConfig.serviceLabels;
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;

    return Container(
      decoration: BoxDecoration(
        color: colors.background,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(AppDimensions.radius),
        ),
      ),
      padding: EdgeInsets.fromLTRB(
        AppDimensions.screenPadding,
        AppDimensions.gap20,
        AppDimensions.screenPadding,
        AppDimensions.gap20 + bottomInset,
      ),
      child: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Poignée visuelle
              Center(
                child: Container(
                  width: 36,
                  height: 4,
                  margin: const EdgeInsets.only(bottom: AppDimensions.gap20),
                  decoration: BoxDecoration(
                    color: colors.glassBorder,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),

              // Titre
              Text(
                widget.initialService == null
                    ? l10n.addService
                    : l10n.editService,
                style: AppTextStyles.h3(context),
              ),
              const SizedBox(height: AppDimensions.gap20),

              // Nom du service (contextuel selon secteur)
              BmTextField(
                controller: _nameCtrl,
                label: resolveL10nKey(l10n, labels.nameLabelKey),
                hint: resolveL10nKey(l10n, labels.namePlaceholderKey),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? l10n.serviceNameRequired : null,
              ),
              const SizedBox(height: AppDimensions.gap14),

              // Description (contextuelle selon secteur)
              BmTextField(
                controller: _descCtrl,
                label: resolveL10nKey(l10n, labels.descriptionLabelKey),
                hint: resolveL10nKey(l10n, labels.descriptionPlaceholderKey),
                maxLines: 3,
              ),
              const SizedBox(height: AppDimensions.gap14),

              // Champs sectoriels dynamiques
              SectorFieldsBuilder(
                fields: widget.sectorConfig.serviceFields,
                data: _sectorData,
                onChanged: (key, value) {
                  setState(() => _sectorData[key] = value);
                },
              ),

              const SizedBox(height: AppDimensions.gap8),

              // Actions
              Row(
                children: [
                  Expanded(
                    child: BmOutlineButton(
                      label: l10n.cancel,
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ),
                  const SizedBox(width: AppDimensions.gap12),
                  Expanded(
                    child: BmPrimaryButton(
                      label: l10n.save,
                      onPressed: _handleSave,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
