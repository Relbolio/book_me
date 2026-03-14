import 'dart:math';

import 'package:intl/intl.dart';

/// Generateur de references de reservation : BM-YYYYMMDD-XXXXX
class ReferenceGenerator {
  ReferenceGenerator._();

  static final _random = Random();

  /// Genere une reference unique au format BM-YYYYMMDD-XXXXX
  static String generate() {
    final date = DateFormat('yyyyMMdd').format(DateTime.now());
    final code = _random.nextInt(99999).toString().padLeft(5, '0');
    return 'BM-$date-$code';
  }
}
