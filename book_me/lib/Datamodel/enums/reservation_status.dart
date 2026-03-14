import 'package:json_annotation/json_annotation.dart';

@JsonEnum(valueField: 'value')
enum ReservationStatus {
  pending('pending'),
  confirmed('confirmed'),
  refused('refused'),
  cancelled('cancelled'),
  completed('completed');

  const ReservationStatus(this.value);
  final String value;
}
