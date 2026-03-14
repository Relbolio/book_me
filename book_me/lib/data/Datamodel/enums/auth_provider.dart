import 'package:json_annotation/json_annotation.dart';

@JsonEnum(valueField: 'value')
enum AuthProvider {
  email('email'),
  phone('phone'),
  google('google');

  const AuthProvider(this.value);
  final String value;
}
