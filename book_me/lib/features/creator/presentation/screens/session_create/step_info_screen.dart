import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../config/theme/app_dimensions.dart';
import '../../../../../core/extensions/context_ext.dart';
import '../../../../../shared/widgets/layout/bm_section_header.dart';
import 'widgets/_cover_image_picker.dart';
import 'widgets/_sector_grid.dart';
import 'widgets/_session_desc_field.dart';
import 'widgets/_session_name_field.dart';

/// Etape 1 — Informations generales de la session.
/// - Nom de la session (100 chars max, requis)
/// - Description detaillee (1000 chars max, requis)
/// - Image de couverture (JPG/PNG/WEBP, 5MB max)
/// - Categorie/secteur (pre-rempli depuis le profil, modifiable)
class StepInfoScreen extends ConsumerWidget {
  const StepInfoScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.screenPadding,
        vertical: AppDimensions.gap16,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Nom & Description ─────────────────────────
          BmSectionHeader(title: context.l10n.stepInfos),
          const SizedBox(height: AppDimensions.gap16),
          const SessionNameField(),
          const SizedBox(height: AppDimensions.cardGap),
          const SessionDescField(),

          // ── Image de couverture ───────────────────────
          const SizedBox(height: AppDimensions.sectionMarginTop),
          BmSectionHeader(title: context.l10n.sessionCoverImage),
          const CoverImagePicker(),

          // ── Secteur d'activite ────────────────────────
          const SizedBox(height: AppDimensions.sectionMarginTop),
          BmSectionHeader(title: context.l10n.sessionSectorLabel),
          const SectorGrid(),

          const SizedBox(height: AppDimensions.gap24),
        ],
      ),
    );
  }
}
