import 'package:json_annotation/json_annotation.dart';

@JsonEnum(valueField: 'value')
enum DayOfWeek {
  lundi('lundi'),
  mardi('mardi'),
  mercredi('mercredi'),
  jeudi('jeudi'),
  vendredi('vendredi'),
  samedi('samedi'),
  dimanche('dimanche');

  const DayOfWeek(this.value);
  final String value;
}
