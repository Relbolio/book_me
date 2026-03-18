import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import '../../providers/profile_form_provider.dart';
import '../../providers/image_picker_provider.dart';
import '../../../../config/theme/app_text_styles.dart';
import '../../../../core/extensions/context_ext.dart';
import '../../../../shared/widgets/shared_widgets.dart';
import 'creator_profile_sub_widgets.dart';

/// Corps scrollable du formulaire de création de profil business.
/// Délègue la grille secteur et le bottom sheet à creator_profile_sub_widgets.dart.
class CreatorProfileFormBody extends ConsumerWidget {
  const CreatorProfileFormBody({
    super.key,
    required this.nameController,
    required this.descController,
    required this.addressController,
    required this.visioController,
    required this.descCount,
  });

  final TextEditingController nameController;
  final TextEditingController descController;
  final TextEditingController addressController;
  final TextEditingController visioController;
  final int descCount;

  Future<void> _pickImage(BuildContext context, WidgetRef ref, ImageSource source) async {
    Navigator.of(context).pop();
    final result = await ref.read(imagePickerProvider).pickImage(source);
    if (!context.mounted) return;
    if (result.isSuccess) {
      ref.read(profileFormProvider.notifier).setImage(result.file!);
    } else if (result.error == ImagePickError.tooLarge) {
      context.showBmSnackBar(context.l10n.imageTooLarge, variant: BmSnackBarVariant.error);
    } else if (result.error == ImagePickError.invalidFormat) {
      context.showBmSnackBar(context.l10n.invalidImageFormat, variant: BmSnackBarVariant.error);
    }
  }

  void _showImagePicker(BuildContext context, WidgetRef ref) {
    showModalBottomSheet<void>(
      context: context,
      builder: (_) => BmImagePickerSheet(
        onGallery: () => _pickImage(context, ref, ImageSource.gallery),
        onCamera: () => _pickImage(context, ref, ImageSource.camera),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final formState = ref.watch(profileFormProvider);
    final l10n = context.l10n;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        BmScreenLabel(label: l10n.businessProfileTitle),
        const SizedBox(height: 24),
        Center(
          child: BmLogoUploadPicker(
            imageFile: formState.selectedImage,
            onTap: () => _showImagePicker(context, ref),
            onRemove: formState.selectedImage != null
                ? () => ref.read(profileFormProvider.notifier).removeImage()
                : null,
          ),
        ),
        const SizedBox(height: 24),
        BmTextField(
          controller: nameController,
          label: l10n.businessName,
          hint: l10n.businessNameHint,
          validator: (v) => (v == null || v.trim().isEmpty) ? l10n.fieldRequired : null,
        ),
        const SizedBox(height: 16),
        BmTextField(
          controller: descController,
          label: l10n.businessDescription,
          hint: l10n.businessDescriptionHint,
          maxLines: 4,
          validator: (v) {
            if (v == null || v.trim().isEmpty) return l10n.fieldRequired;
            if (v.length > 300) return l10n.descriptionTooLong;
            return null;
          },
        ),
        Align(
          alignment: Alignment.centerRight,
          child: Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(l10n.characterCount(descCount), style: AppTextStyles.bodyXs(context)),
          ),
        ),
        const SizedBox(height: 24),
        Text(l10n.sectorSelection, style: AppTextStyles.h3(context)),
        const SizedBox(height: 12),
        SectorGrid(selectedSector: formState.selectedSector),
        const BmDivider(margin: 20),
        BmBadge(label: l10n.optionalLabel, variant: BmBadgeVariant.blue),
        const SizedBox(height: 16),
        BmTextField(
          controller: addressController,
          label: l10n.physicalAddress,
          hint: l10n.physicalAddressHint,
        ),
        const SizedBox(height: 16),
        BmTextField(
          controller: visioController,
          label: l10n.visioLink,
          hint: l10n.visioLinkHint,
          keyboardType: TextInputType.url,
        ),
        const SizedBox(height: 100),
      ],
    );
  }
}
