// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payment.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PaymentImpl _$$PaymentImplFromJson(Map<String, dynamic> json) =>
    _$PaymentImpl(
      id: json['id'] as String,
      reservationId: json['reservationId'] as String,
      reservantId: json['reservantId'] as String,
      amount: (json['amount'] as num).toInt(),
      commissionAmount: (json['commissionAmount'] as num).toInt(),
      creatorNetAmount: (json['creatorNetAmount'] as num).toInt(),
      currency: json['currency'] as String? ?? 'FCFA',
      paymentMethod: $enumDecode(_$PaymentMethodEnumMap, json['paymentMethod']),
      mobileMoneyOperator: $enumDecodeNullable(
        _$MobileMoneyOperatorEnumMap,
        json['mobileMoneyOperator'],
      ),
      status: $enumDecode(_$PaymentStatusEnumMap, json['status']),
      pspReference: json['pspReference'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
      completedAt: json['completedAt'] == null
          ? null
          : DateTime.parse(json['completedAt'] as String),
      refundAmount: (json['refundAmount'] as num?)?.toInt(),
      refundStatus: $enumDecodeNullable(
        _$PaymentStatusEnumMap,
        json['refundStatus'],
      ),
      refundedAt: json['refundedAt'] == null
          ? null
          : DateTime.parse(json['refundedAt'] as String),
    );

Map<String, dynamic> _$$PaymentImplToJson(_$PaymentImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'reservationId': instance.reservationId,
      'reservantId': instance.reservantId,
      'amount': instance.amount,
      'commissionAmount': instance.commissionAmount,
      'creatorNetAmount': instance.creatorNetAmount,
      'currency': instance.currency,
      'paymentMethod': _$PaymentMethodEnumMap[instance.paymentMethod]!,
      'mobileMoneyOperator':
          _$MobileMoneyOperatorEnumMap[instance.mobileMoneyOperator],
      'status': _$PaymentStatusEnumMap[instance.status]!,
      'pspReference': instance.pspReference,
      'createdAt': instance.createdAt.toIso8601String(),
      'completedAt': instance.completedAt?.toIso8601String(),
      'refundAmount': instance.refundAmount,
      'refundStatus': _$PaymentStatusEnumMap[instance.refundStatus],
      'refundedAt': instance.refundedAt?.toIso8601String(),
    };

const _$PaymentMethodEnumMap = {
  PaymentMethod.mobileMoney: 'mobile_money',
  PaymentMethod.bankCard: 'bank_card',
};

const _$MobileMoneyOperatorEnumMap = {
  MobileMoneyOperator.orangeMoney: 'orange_money',
  MobileMoneyOperator.mtnMomo: 'mtn_momo',
  MobileMoneyOperator.wave: 'wave',
};

const _$PaymentStatusEnumMap = {
  PaymentStatus.pending: 'pending',
  PaymentStatus.completed: 'completed',
  PaymentStatus.failed: 'failed',
  PaymentStatus.refunded: 'refunded',
};
