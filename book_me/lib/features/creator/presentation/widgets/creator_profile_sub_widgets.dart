import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/profile_form_provider.dart';
import '../../../../core/extensions/context_ext.dart';
import '../../../../data/Datamodel/enums/sector.dart';
import '../../../../shared/widgets/shared_widgets.dart';

/// Grille 3 colonnes des 9 secteurs d'activité.
class SectorGrid extends ConsumerWidget {
  const SectorGrid({super.key, required this.selectedSector});

  final Sector? selectedSector;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final sectors = <(Sector, String, String)>[
      (Sector.hotellerie, '🏨', l10n.sectorHotellerie),
      (Sector.restauration, '🍽️', l10n.sectorRestauration),
      (Sector.medical, '🏥', l10n.sectorMedical),
      (Sector.beaute, '💇', l10n.sectorBeaute),
      (Sector.sport, '⚽', l10n.sectorSport),
      (Sector.formation, '📚', l10n.sectorFormation),
      (Sector.conseil, '💼', l10n.sectorConseil),
      (Sector.servicesDomicile, '🏠', l10n.sectorServicesDomicile),
      (Sector.tourisme, '✈️', l10n.sectorTourisme),
    ];

    return GridView.count(
      crossAxisCount: 3,
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      childAspectRatio: 1.0,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      children: sectors.map((item) {
        final (sector, emoji, label) = item;
        return BmCategoryItem(
          emoji: emoji,
          label: label,
          isSelected: selectedSector == sector,
          onTap: () => ref.read(profileFormProvider.notifier).setSector(sector),
        );
      }).toList(),
    );
  }
}

/// Bottom sheet de sélection de source d'image (galerie / appareil photo).
class BmImagePickerSheet extends StatelessWidget {
  const BmImagePickerSheet({
    super.key,
    required this.onGallery,
    required this.onCamera,
  });

  final VoidCallback onGallery;
  final VoidCallback onCamera;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: 8),
          ListTile(
            leading: const Icon(Icons.photo_library),
            title: Text(l10n.chooseFromGallery),
            onTap: onGallery,
          ),
          ListTile(
            leading: const Icon(Icons.camera_alt),
            title: Text(l10n.takePhoto),
            onTap: onCamera,
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}
