import 'package:json_annotation/json_annotation.dart';

@JsonEnum(valueField: 'value')
enum UserRole {
  creator('creator'),
  booker('booker'),
  dual('dual');

  const UserRole(this.value);
  final String value;
}
