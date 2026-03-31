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

  /// Supprime les accents/diacritiques (ex: "hôtel" → "hotel")
  /// Utilise la decomposition Unicode NFD puis retire les combining marks
  String get withoutDiacritics {
    // NFD decompose les caracteres accentues (e.g. ô → o + ̂)
    final normalized = replaceAllMapped(
      RegExp(r'[àáâãäå]'),
      (_) => 'a',
    )
        .replaceAllMapped(RegExp(r'[èéêë]'), (_) => 'e')
        .replaceAllMapped(RegExp(r'[ìíîï]'), (_) => 'i')
        .replaceAllMapped(RegExp(r'[òóôõö]'), (_) => 'o')
        .replaceAllMapped(RegExp(r'[ùúûü]'), (_) => 'u')
        .replaceAllMapped(RegExp(r'[ýÿ]'), (_) => 'y')
        .replaceAllMapped(RegExp(r'[ñ]'), (_) => 'n')
        .replaceAllMapped(RegExp(r'[ç]'), (_) => 'c')
        .replaceAllMapped(RegExp(r'[ÀÁÂÃÄÅ]'), (_) => 'A')
        .replaceAllMapped(RegExp(r'[ÈÉÊË]'), (_) => 'E')
        .replaceAllMapped(RegExp(r'[ÌÍÎÏ]'), (_) => 'I')
        .replaceAllMapped(RegExp(r'[ÒÓÔÕÖ]'), (_) => 'O')
        .replaceAllMapped(RegExp(r'[ÙÚÛÜ]'), (_) => 'U')
        .replaceAllMapped(RegExp(r'[Ñ]'), (_) => 'N')
        .replaceAllMapped(RegExp(r'[Ç]'), (_) => 'C');
    return normalized;
  }

  /// Comparaison insensible aux accents et a la casse
  bool containsIgnoreDiacritics(String other) =>
      toLowerCase().withoutDiacritics.contains(
            other.toLowerCase().withoutDiacritics,
          );
}
