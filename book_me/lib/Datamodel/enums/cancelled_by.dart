import 'package:json_annotation/json_annotation.dart';

@JsonEnum(valueField: 'value')
enum CancelledBy {
  creator('creator'),
  reservant('reservant');

  const CancelledBy(this.value);
  final String value;
}
