import 'package:firebase_auth/firebase_auth.dart';

import '../../core/exceptions/app_exception.dart';

/// Service d'authentification Firebase
class AuthService {
  final FirebaseAuth auth;

  AuthService({required this.auth});

  /// User courant
  User? get currentUser => auth.currentUser;

  /// Stream de l'etat d'authentification
  Stream<User?> authStateChanges() => auth.authStateChanges();

  /// Inscription par email + mot de passe
  Future<UserCredential> signUpWithEmail({
    required String email,
    required String password,
  }) async {
    try {
      return await auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
    } on FirebaseAuthException catch (e) {
      throw AuthException(e.message ?? 'Erreur d\'inscription', code: e.code);
    }
  }

  /// Connexion par email + mot de passe
  Future<UserCredential> signInWithEmail({
    required String email,
    required String password,
  }) async {
    try {
      return await auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
    } on FirebaseAuthException catch (e) {
      throw AuthException(e.message ?? 'Erreur de connexion', code: e.code);
    }
  }

  /// Connexion par Google
  Future<UserCredential> signInWithGoogle() async {
    // TODO: Implementer Google Sign-In
    throw const AuthException('Google Sign-In non implemente');
  }

  /// Envoi du code OTP par telephone
  Future<void> verifyPhoneNumber({
    required String phoneNumber,
    required void Function(String verificationId, int? resendToken) codeSent,
    required void Function(FirebaseAuthException e) verificationFailed,
    required void Function(PhoneAuthCredential credential) verificationCompleted,
    required void Function(String verificationId) codeAutoRetrievalTimeout,
  }) async {
    await auth.verifyPhoneNumber(
      phoneNumber: phoneNumber,
      codeSent: codeSent,
      verificationFailed: verificationFailed,
      verificationCompleted: verificationCompleted,
      codeAutoRetrievalTimeout: codeAutoRetrievalTimeout,
    );
  }

  /// Connexion avec code OTP
  Future<UserCredential> signInWithOTP({
    required String verificationId,
    required String smsCode,
  }) async {
    final credential = PhoneAuthProvider.credential(
      verificationId: verificationId,
      smsCode: smsCode,
    );
    return auth.signInWithCredential(credential);
  }

  /// Reinitialisation du mot de passe
  Future<void> resetPassword(String email) async {
    try {
      await auth.sendPasswordResetEmail(email: email);
    } on FirebaseAuthException catch (e) {
      throw AuthException(e.message ?? 'Erreur de reinitialisation', code: e.code);
    }
  }

  /// Deconnexion
  Future<void> signOut() async {
    await auth.signOut();
  }
}
