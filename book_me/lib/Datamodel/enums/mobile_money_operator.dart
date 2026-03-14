import 'package:json_annotation/json_annotation.dart';

@JsonEnum(valueField: 'value')
enum MobileMoneyOperator {
  orangeMoney('orange_money'),
  mtnMomo('mtn_momo'),
  wave('wave');

  const MobileMoneyOperator(this.value);
  final String value;
}
