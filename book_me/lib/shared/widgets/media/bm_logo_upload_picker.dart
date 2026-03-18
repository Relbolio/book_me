import 'dart:io';
import 'package:flutter/material.dart';
import '../../../config/theme/app_colors.dart';

/// Zone circulaire de sélection de logo pour le profil business.
/// Affiche un gradient par défaut, une prévisualisation d'image si fournie,
/// un overlay caméra en bas-droite, et un bouton de suppression en haut-droite.
class BmLogoUploadPicker extends StatelessWidget {
  const BmLogoUploadPicker({
    super.key,
    this.imageFile,
    this.imageUrl,
    required this.onTap,
    this.onRemove,
    this.size = 96,
  });

  final File? imageFile;
  final String? imageUrl;
  final VoidCallback onTap;
  final VoidCallback? onRemove;
  final double size;

  bool get _hasImage => imageFile != null || imageUrl != null;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          _MainCircle(
            imageFile: imageFile,
            imageUrl: imageUrl,
            size: size,
            onTap: onTap,
          ),
          Positioned(
            bottom: 0,
            right: 0,
            child: _CameraOverlay(parentSize: size),
          ),
          if (_hasImage && onRemove != null)
            Positioned(
              top: -2,
              right: -2,
              child: _RemoveButton(onTap: onRemove!),
            ),
        ],
      ),
    );
  }
}

class _MainCircle extends StatelessWidget {
  const _MainCircle({
    required this.imageFile,
    required this.imageUrl,
    required this.size,
    required this.onTap,
  });

  final File? imageFile;
  final String? imageUrl;
  final double size;
  final VoidCallback onTap;

  bool get _hasImage => imageFile != null || imageUrl != null;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: ClipOval(
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: _hasImage
                ? null
                : const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [AppColors.blue, AppColors.indigo],
                  ),
          ),
          child: _hasImage ? _ImagePreview(imageFile: imageFile, imageUrl: imageUrl, size: size) : _DefaultIcon(size: size),
        ),
      ),
    );
  }
}

class _ImagePreview extends StatelessWidget {
  const _ImagePreview({required this.imageFile, required this.imageUrl, required this.size});

  final File? imageFile;
  final String? imageUrl;
  final double size;

  @override
  Widget build(BuildContext context) {
    if (imageFile != null) {
      return Image.file(imageFile!, width: size, height: size, fit: BoxFit.cover);
    }
    return Image.network(imageUrl!, width: size, height: size, fit: BoxFit.cover);
  }
}

class _DefaultIcon extends StatelessWidget {
  const _DefaultIcon({required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Icon(Icons.business, color: Colors.white, size: size * 0.375),
    );
  }
}

class _CameraOverlay extends StatelessWidget {
  const _CameraOverlay({required this.parentSize});

  final double parentSize;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 28,
      height: 28,
      decoration: const BoxDecoration(
        color: AppColors.blue,
        shape: BoxShape.circle,
      ),
      child: const Icon(Icons.camera_alt, color: Colors.white, size: 14),
    );
  }
}

class _RemoveButton extends StatelessWidget {
  const _RemoveButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 22,
        height: 22,
        decoration: const BoxDecoration(
          color: AppColors.red,
          shape: BoxShape.circle,
        ),
        child: const Icon(Icons.close, color: Colors.white, size: 12),
      ),
    );
  }
}
