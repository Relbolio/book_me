import 'package:json_annotation/json_annotation.dart';

@JsonEnum(valueField: 'value')
enum ConfirmationMode {
  instant('instant'),
  manual('manual');

  const ConfirmationMode(this.value);
  final String value;
}
