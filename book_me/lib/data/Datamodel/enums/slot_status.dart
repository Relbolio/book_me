import 'package:json_annotation/json_annotation.dart';

@JsonEnum(valueField: 'value')
enum SlotStatus {
  available('available'),
  full('full'),
  blocked('blocked'),
  passed('passed');

  const SlotStatus(this.value);
  final String value;
}
