import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../../../config/theme/app_colors.dart';
import '../../../../../../config/theme/app_dimensions.dart';
import '../../../../../../config/theme/app_text_styles.dart';
import '../../../../../../core/extensions/context_ext.dart';
import '../../../../../creator/providers/session_draft_provider.dart';

/// Selecteur d'image de couverture — placeholder subtil cohérent avec le formulaire,
/// preview avec boutons modifier/supprimer isolés du tap parent.

class _SubtlePlaceholder extends StatelessWidget {
  const _SubtlePlaceholder({required this.onTap});
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(AppDimensions.radius),
          border: Border.all(color: colors.glassBorder),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.photo_camera_outlined,
              size: 40,
              color: colors.textTertiary,
            ),
            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppDimensions.cardPadding,
              ),
              child: Text(
                context.l10n.sessionCoverImageHint,
                style: AppTextStyles.bodySm(context).copyWith(
                  color: colors.textSecondary,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RemoveButton extends StatelessWidget {
  const _RemoveButton({required this.onTap});
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    // behavior: opaque absorbe le tap et empêche la propagation vers le parent.
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        width: 26,
        height: 26,
        decoration: const BoxDecoration(
          color: AppColors.red,
          shape: BoxShape.circle,
        ),
        child: const Icon(Icons.close, color: Colors.white, size: 14),
      ),
    );
  }
}

class CoverImagePicker extends ConsumerWidget {
  const CoverImagePicker({super.key});

  Future<void> _pickImage(WidgetRef ref) async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
    );
    if (picked != null) {
      ref.read(sessionDraftProvider.notifier).updateCoverImagePath(picked.path);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = AppColors.of(context);
    final imagePath = ref.watch(sessionDraftProvider).coverImagePath;

    // Quand aucune image : le GestureDetector est à l'intérieur du placeholder
    // (voir _SubtlePlaceholder.onTap) — pas de wrap externe.
    // Quand une image est chargée : le GestureDetector wrape uniquement l'image,
    // et les boutons overlay restent en dehors via un Stack non-wrappé.
    if (imagePath == null) {
      return SizedBox(
        height: AppDimensions.coverImageHeight,
        width: double.infinity,
        child: _SubtlePlaceholder(onTap: () => _pickImage(ref)),
      );
    }

    // État avec image : Stack avec image tapable + overlays isolés.
    return SizedBox(
      height: AppDimensions.coverImageHeight,
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Image + dégradé bas — tapable pour modifier.
          GestureDetector(
            onTap: () => _pickImage(ref),
            child: Stack(
              fit: StackFit.expand,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(AppDimensions.radius),
                  child: Image.file(File(imagePath), fit: BoxFit.cover),
                ),
                // Dégradé bas pour lisibilité du bouton modifier
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  height: 64,
                  child: ClipRRect(
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(AppDimensions.radius),
                      bottomRight: Radius.circular(AppDimensions.radius),
                    ),
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                          colors: [
                            colors.background.withValues(alpha: 0.80),
                            Colors.transparent,
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Bouton modifier bas-droite — isolé du GestureDetector image.
          Positioned(
            bottom: 10,
            right: 10,
            child: GestureDetector(
              onTap: () => _pickImage(ref),
              behavior: HitTestBehavior.opaque,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: colors.glass,
                  borderRadius: BorderRadius.circular(AppDimensions.radiusXs),
                  border: Border.all(color: colors.glassBorder),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.edit_outlined,
                      size: AppDimensions.iconSm,
                      color: colors.textPrimary,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      context.l10n.edit,
                      style: AppTextStyles.label(context).copyWith(
                        color: colors.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Bouton suppression haut-droite — isolé avec HitTestBehavior.opaque.
          Positioned(
            top: 8,
            right: 8,
            child: _RemoveButton(
              onTap: () =>
                  ref.read(sessionDraftProvider.notifier).updateCoverImagePath(null),
            ),
          ),
        ],
      ),
    );
  }
}
