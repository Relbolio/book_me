import 'dart:io';

import 'package:firebase_storage/firebase_storage.dart';

import '../../core/exceptions/app_exception.dart';

/// Service Firebase Storage pour l'upload d'images
class StorageService {
  final FirebaseStorage storage;

  StorageService({required this.storage});

  /// Upload une image et retourne l'URL de telechargement
  Future<String> uploadImage({
    required String path,
    required File file,
  }) async {
    try {
      final ref = storage.ref(path);
      await ref.putFile(file);
      return ref.getDownloadURL();
    } on FirebaseException catch (e) {
      throw StorageException(
        'Erreur d\'upload: ${e.message}',
        code: e.code,
      );
    }
  }

  /// Upload le logo/photo du business
  Future<String> uploadBusinessLogo(String userId, File file) =>
      uploadImage(path: 'businesses/$userId/logo.jpg', file: file);

  /// Upload la photo de profil utilisateur
  Future<String> uploadProfilePhoto(String userId, File file) =>
      uploadImage(path: 'users/$userId/profile.jpg', file: file);

  /// Upload l'image de couverture d'une session
  Future<String> uploadSessionCover(String sessionId, File file) =>
      uploadImage(path: 'sessions/$sessionId/cover.jpg', file: file);

  /// Supprime un fichier par URL
  Future<void> deleteByUrl(String url) async {
    try {
      await storage.refFromURL(url).delete();
    } on FirebaseException catch (e) {
      throw StorageException(
        'Erreur de suppression: ${e.message}',
        code: e.code,
      );
    }
  }
}
