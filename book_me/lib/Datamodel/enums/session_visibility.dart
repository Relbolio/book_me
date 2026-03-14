import 'package:json_annotation/json_annotation.dart';

@JsonEnum(valueField: 'value')
enum SessionVisibility {
  public_('public'),
  private_('private');

  const SessionVisibility(this.value);
  final String value;
}
