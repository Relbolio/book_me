import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../../../config/theme/app_colors.dart';
import '../../../../../../config/theme/app_dimensions.dart';
import '../../../../../../config/theme/app_text_styles.dart';
import '../../../../../../core/extensions/context_ext.dart';
import '../../../../../creator/providers/session_draft_provider.dart';

/// Selecteur d'image de couverture — preview ou placeholder tapable.

class _CoverPlaceholder extends StatelessWidget {
  const _CoverPlaceholder({required this.hint, required this.colors});
  final String hint;
  final AppColorsScheme colors;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: colors.surface,
        border: Border.all(color: colors.glassBorder),
        borderRadius: BorderRadius.circular(AppDimensions.radius),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.add_photo_alternate_outlined, size: 40, color: colors.textTertiary),
          const SizedBox(height: 8),
          Text(hint, style: AppTextStyles.bodySm(context), textAlign: TextAlign.center),
        ],
      ),
    );
  }
}

/// Selecteur d'image de couverture — preview ou placeholder tapable.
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

    return GestureDetector(
      onTap: () => _pickImage(ref),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppDimensions.radius),
        child: SizedBox(
          height: AppDimensions.coverImageHeight,
          width: double.infinity,
          child: Stack(
            fit: StackFit.expand,
            children: [
              if (imagePath != null)
                Image.file(File(imagePath), fit: BoxFit.cover)
              else
                _CoverPlaceholder(
                  hint: context.l10n.sessionCoverImageHint,
                  colors: colors,
                ),
              // Degradé bas sur l'image chargée
              if (imagePath != null)
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  height: 64,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                        colors: [
                          colors.background,
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                ),
              // Bouton modifier en overlay
              if (imagePath != null)
                Positioned(
                  bottom: 10,
                  right: 10,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: colors.glass,
                      borderRadius: BorderRadius.circular(AppDimensions.radiusXs),
                      border: Border.all(color: colors.glassBorder),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.edit_outlined,
                            size: AppDimensions.iconSm,
                            color: colors.textPrimary),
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
            ],
          ),
        ),
      ),
    );
  }
}
