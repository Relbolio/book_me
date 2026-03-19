import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../../config/theme/app_colors.dart';
import '../../../../../../config/theme/app_dimensions.dart';
import '../../../../../../config/theme/app_text_styles.dart';
import '../../../../../../core/extensions/context_ext.dart';
import '../../../../../../data/Datamodel/sector_config/sector_config.dart';
import '../../../../../../shared/widgets/cards/bm_service_card.dart';
import '../../../../providers/session_draft_provider.dart';
import 'l10n_key_resolver.dart';
import 'service_form_bottom_sheet.dart';

/// Liste réordonnable des services du brouillon.
/// Chaque service est affiché via [BmServiceCard] avec édition/suppression.
class ServiceList extends ConsumerWidget {
  const ServiceList({
    super.key,
    required this.services,
    required this.sectorConfig,
  });

  final List<DraftService> services;
  final SectorConfig sectorConfig;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = ref.read(sessionDraftProvider.notifier);

    return ReorderableListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: services.length,
      onReorder: (oldIndex, newIndex) {
        controller.reorderServices(oldIndex, newIndex);
      },
      proxyDecorator: (child, index, animation) => Material(
        color: Colors.transparent,
        child: child,
      ),
      itemBuilder: (context, index) {
        final service = services[index];
        return Padding(
          key: ValueKey('service_$index'),
          padding: const EdgeInsets.only(bottom: AppDimensions.itemGap),
          child: BmServiceCard(
            name: service.name,
            description: service.description.isNotEmpty ? service.description : null,
            metadataWidgets: _buildMetadata(context, service),
            isDraggable: true,
            onEdit: () => showServiceFormBottomSheet(
              context: context,
              sectorConfig: sectorConfig,
              initialService: service,
              onSave: (updated) => controller.updateService(index, updated),
            ),
            onDelete: () => _confirmDelete(context, ref, index),
          ),
        );
      },
    );
  }

  /// Construit les widgets de métadonnées à partir de [sectorData].
  List<Widget> _buildMetadata(BuildContext context, DraftService service) {
    if (service.sectorData.isEmpty) return [];
    final l10n = context.l10n;
    final colors = AppColors.of(context);
    final widgets = <Widget>[];

    for (final field in sectorConfig.serviceFields) {
      final value = service.sectorData[field.key];
      if (value == null || value.toString().isEmpty) continue;

      // Pour les champs select, résoudre la valeur (optKey → label)
      final displayValue = field.type == FieldType.select
          ? resolveL10nKey(l10n, value as String)
          : value.toString();

      // Pour les toggles, afficher uniquement si actif
      if (field.type == FieldType.toggle) {
        if (value != true) continue;
        widgets.add(_MetaChip(
          label: resolveL10nKey(l10n, field.labelKey),
          colors: colors,
        ));
      } else {
        widgets.add(_MetaChip(
          label: '${resolveL10nKey(l10n, field.labelKey)}: $displayValue',
          colors: colors,
        ));
      }
    }

    return widgets;
  }

  Future<void> _confirmDelete(
    BuildContext context,
    WidgetRef ref,
    int index,
  ) async {
    final l10n = context.l10n;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.deleteService),
        content: Text(l10n.deleteServiceConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(l10n.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(
              l10n.delete,
              style: TextStyle(color: AppColors.red),
            ),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      ref.read(sessionDraftProvider.notifier).removeService(index);
    }
  }
}

// ── Chip de métadonnée ─────────────────────────────────────────────────────

class _MetaChip extends StatelessWidget {
  const _MetaChip({required this.label, required this.colors});

  final String label;
  final AppColorsScheme colors;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: colors.blueDim,
        borderRadius: BorderRadius.circular(AppDimensions.radiusFull),
        border: Border.all(color: AppColors.blue.withValues(alpha: 0.25)),
      ),
      child: Text(
        label,
        style: AppTextStyles.bodyXs(context).copyWith(color: AppColors.blue),
      ),
    );
  }
}
