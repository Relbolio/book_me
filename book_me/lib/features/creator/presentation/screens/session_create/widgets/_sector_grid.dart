import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../../core/extensions/context_ext.dart';
import '../../../../../../data/Datamodel/enums/sector.dart';
import '../../../../../../shared/widgets/selection/bm_category_item.dart';
import '../../../../../creator/providers/session_draft_provider.dart';

/// Grille 3 colonnes de selection de secteur.
/// Affiche une dialog de confirmation si le secteur change et que
/// des services ou horaires existent deja dans le brouillon.
class SectorGrid extends ConsumerWidget {
  const SectorGrid({super.key});

  static const _sectorEmojis = <Sector, String>{
    Sector.hotellerie: '🏨',
    Sector.restauration: '🍽️',
    Sector.medical: '🏥',
    Sector.beaute: '💅',
    Sector.sport: '💪',
    Sector.formation: '📚',
    Sector.conseil: '💼',
    Sector.servicesDomicile: '🔧',
    Sector.tourisme: '🌍',
  };

  String _labelFor(BuildContext context, Sector sector) {
    final l = context.l10n;
    return switch (sector) {
      Sector.hotellerie => l.sectorHotellerie,
      Sector.restauration => l.sectorRestauration,
      Sector.medical => l.sectorMedical,
      Sector.beaute => l.sectorBeaute,
      Sector.sport => l.sectorSport,
      Sector.formation => l.sectorFormation,
      Sector.conseil => l.sectorConseil,
      Sector.servicesDomicile => l.sectorDomicile,
      Sector.tourisme => l.sectorTourisme,
    };
  }

  Future<void> _onSectorTap(
    BuildContext context,
    WidgetRef ref,
    Sector tapped,
    Sector current,
  ) async {
    if (tapped == current) return;

    final draft = ref.read(sessionDraftProvider);
    final hasData =
        draft.services.isNotEmpty || draft.weeklySchedules.isNotEmpty;

    if (hasData) {
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (_) => AlertDialog(
          title: Text(context.l10n.sessionSectorChangeTitle),
          content: Text(context.l10n.sessionSectorChangeDesc),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: Text(context.l10n.cancel),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: Text(context.l10n.confirm),
            ),
          ],
        ),
      );
      if (confirmed != true) return;
    }

    ref.read(sessionDraftProvider.notifier).updateSector(
          tapped,
          resetServicesAndSchedule: hasData,
        );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(sessionDraftProvider).sector;

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        childAspectRatio: 0.95,
      ),
      itemCount: Sector.values.length,
      itemBuilder: (context, index) {
        final sector = Sector.values[index];
        return BmCategoryItem(
          emoji: _sectorEmojis[sector] ?? '📌',
          label: _labelFor(context, sector),
          isSelected: sector == selected,
          onTap: () => _onSectorTap(context, ref, sector, selected),
        );
      },
    );
  }
}
