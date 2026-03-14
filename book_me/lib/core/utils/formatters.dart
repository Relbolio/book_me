import 'package:intl/intl.dart';

/// Formateurs de donnees pour l'affichage
class Formatters {
  Formatters._();

  /// Formate un montant en FCFA : "5 000 FCFA"
  static String priceFCFA(int amount) {
    final formatter = NumberFormat('#,###', 'fr_FR');
    return '${formatter.format(amount)} FCFA';
  }

  /// Formate une duree en minutes : "1h30" ou "45min"
  static String duration(int minutes) {
    if (minutes < 60) return '${minutes}min';
    final hours = minutes ~/ 60;
    final mins = minutes % 60;
    return mins > 0 ? '${hours}h${mins.toString().padLeft(2, '0')}' : '${hours}h';
  }

  /// Formate un pourcentage : "85%"
  static String percentage(double value) =>
      '${(value * 100).toStringAsFixed(0)}%';

  /// Formate une note : "4.2/5"
  static String rating(double value) => '${value.toStringAsFixed(1)}/5';
}
