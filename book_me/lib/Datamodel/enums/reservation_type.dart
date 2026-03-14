import 'package:json_annotation/json_annotation.dart';

@JsonEnum(valueField: 'value')
enum ReservationType {
  presentiel('presentiel'),
  enLigne('en_ligne'),
  hybride('hybride');

  const ReservationType(this.value);
  final String value;
}
