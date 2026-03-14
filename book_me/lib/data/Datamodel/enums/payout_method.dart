import 'package:json_annotation/json_annotation.dart';

@JsonEnum(valueField: 'value')
enum PayoutMethod {
  orangeMoney('orange_money'),
  mtnMomo('mtn_momo'),
  wave('wave'),
  bankAccount('bank_account');

  const PayoutMethod(this.value);
  final String value;
}
