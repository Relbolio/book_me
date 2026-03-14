import 'package:json_annotation/json_annotation.dart';

@JsonEnum(valueField: 'value')
enum PaymentMethod {
  mobileMoney('mobile_money'),
  bankCard('bank_card');

  const PaymentMethod(this.value);
  final String value;
}
