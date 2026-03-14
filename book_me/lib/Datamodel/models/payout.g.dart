// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payout.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PayoutImpl _$$PayoutImplFromJson(Map<String, dynamic> json) => _$PayoutImpl(
  id: json['id'] as String,
  creatorId: json['creatorId'] as String,
  amount: (json['amount'] as num).toInt(),
  feeAmount: (json['feeAmount'] as num).toInt(),
  netAmount: (json['netAmount'] as num).toInt(),
  method: $enumDecode(_$PayoutMethodEnumMap, json['method']),
  destination: json['destination'] as String,
  status: $enumDecode(_$PayoutStatusEnumMap, json['status']),
  requestedAt: DateTime.parse(json['requestedAt'] as String),
  completedAt: json['completedAt'] == null
      ? null
      : DateTime.parse(json['completedAt'] as String),
  failureReason: json['failureReason'] as String?,
);

Map<String, dynamic> _$$PayoutImplToJson(_$PayoutImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'creatorId': instance.creatorId,
      'amount': instance.amount,
      'feeAmount': instance.feeAmount,
      'netAmount': instance.netAmount,
      'method': _$PayoutMethodEnumMap[instance.method]!,
      'destination': instance.destination,
      'status': _$PayoutStatusEnumMap[instance.status]!,
      'requestedAt': instance.requestedAt.toIso8601String(),
      'completedAt': instance.completedAt?.toIso8601String(),
      'failureReason': instance.failureReason,
    };

const _$PayoutMethodEnumMap = {
  PayoutMethod.orangeMoney: 'orange_money',
  PayoutMethod.mtnMomo: 'mtn_momo',
  PayoutMethod.wave: 'wave',
  PayoutMethod.bankAccount: 'bank_account',
};

const _$PayoutStatusEnumMap = {
  PayoutStatus.pending: 'pending',
  PayoutStatus.processing: 'processing',
  PayoutStatus.completed: 'completed',
  PayoutStatus.failed: 'failed',
};
