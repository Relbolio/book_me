import 'package:intl/intl.dart';

/// Extensions utilitaires sur DateTime
extension DateTimeExt on DateTime {
  /// Format : "14 mars 2026"
  String toFrenchDate() => DateFormat('d MMMM yyyy', 'fr_FR').format(this);

  /// Format : "14/03/2026"
  String toShortDate() => DateFormat('dd/MM/yyyy').format(this);

  /// Format : "14h30"
  String toFrenchTime() => DateFormat('HH\'h\'mm').format(this);

  /// Format : "14:30"
  String toTime() => DateFormat('HH:mm').format(this);

  /// Verifie si c'est aujourd'hui
  bool get isToday {
    final now = DateTime.now();
    return year == now.year && month == now.month && day == now.day;
  }

  /// Verifie si c'est dans le passe
  bool get isPast => isBefore(DateTime.now());

  /// Verifie si c'est dans le futur
  bool get isFuture => isAfter(DateTime.now());
}
