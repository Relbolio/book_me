import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

/// Taille maximale d'image autorisee (2 Mo)
const _maxImageSizeBytes = 2 * 1024 * 1024;

/// Formats d'image autorises
const _allowedExtensions = ['jpg', 'jpeg', 'png', 'webp'];

/// Resultat du pick d'image
class ImagePickResult {
  const ImagePickResult.success(this.file) : error = null;
  const ImagePickResult.failure(this.error) : file = null;

  final File? file;
  final ImagePickError? error;

  bool get isSuccess => file != null;
}

enum ImagePickError { tooLarge, invalidFormat, cancelled }

/// Provider wrapping ImagePicker pour testabilite
final imagePickerProvider = Provider<ImagePickerService>(
  (ref) => ImagePickerService(ImagePicker()),
);

class ImagePickerService {
  final ImagePicker _picker;

  ImagePickerService(this._picker);

  /// Pick une image depuis la source donnee, valide format et taille
  Future<ImagePickResult> pickImage(ImageSource source) async {
    final xFile = await _picker.pickImage(source: source);
    if (xFile == null) return const ImagePickResult.failure(ImagePickError.cancelled);

    final ext = xFile.path.split('.').last.toLowerCase();
    if (!_allowedExtensions.contains(ext)) {
      return const ImagePickResult.failure(ImagePickError.invalidFormat);
    }

    final file = File(xFile.path);
    final size = await file.length();
    if (size > _maxImageSizeBytes) {
      return const ImagePickResult.failure(ImagePickError.tooLarge);
    }

    return ImagePickResult.success(file);
  }
}
