import 'package:json_annotation/json_annotation.dart';

@JsonEnum(valueField: 'value')
enum SessionStatus {
  draft('draft'),
  published('published'),
  archived('archived');

  const SessionStatus(this.value);
  final String value;
}
