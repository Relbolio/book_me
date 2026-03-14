/// Extensions utilitaires sur String
extension StringExt on String {
  /// Premiere lettre en majuscule
  String get capitalize =>
      isEmpty ? this : '${this[0].toUpperCase()}${substring(1)}';

  /// Tronque avec "..." si depasse maxLength
  String truncate(int maxLength) =>
      length <= maxLength ? this : '${substring(0, maxLength)}...';

  /// Verifie si c'est un email valide
  bool get isValidEmail =>
      RegExp(r'^[\w\-\.]+@([\w\-]+\.)+[\w\-]{2,4}$').hasMatch(this);

  /// Verifie si c'est un numero de telephone valide
  bool get isValidPhone =>
      RegExp(r'^\+?[0-9]{8,15}$').hasMatch(replaceAll(' ', ''));
}
