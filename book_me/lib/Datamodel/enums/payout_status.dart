import 'package:json_annotation/json_annotation.dart';

@JsonEnum(valueField: 'value')
enum PayoutStatus {
  pending('pending'),
  processing('processing'),
  completed('completed'),
  failed('failed');

  const PayoutStatus(this.value);
  final String value;
}
