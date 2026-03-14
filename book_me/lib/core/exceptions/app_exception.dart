/// Exceptions metier typees pour BookMe
sealed class AppException implements Exception {
  final String message;
  final String? code;

  const AppException(this.message, {this.code});

  @override
  String toString() => 'AppException($code): $message';
}

/// Erreur d'authentification
class AuthException extends AppException {
  const AuthException(super.message, {super.code});
}

/// Erreur Firestore (lecture/ecriture)
class FirestoreException extends AppException {
  const FirestoreException(super.message, {super.code});
}

/// Erreur de paiement
class PaymentException extends AppException {
  const PaymentException(super.message, {super.code});
}

/// Erreur de validation metier
class BusinessException extends AppException {
  const BusinessException(super.message, {super.code});
}

/// Erreur de stockage (upload image)
class StorageException extends AppException {
  const StorageException(super.message, {super.code});
}
