// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reservation.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ReservationImpl _$$ReservationImplFromJson(Map<String, dynamic> json) =>
    _$ReservationImpl(
      id: json['id'] as String,
      reference: json['reference'] as String,
      sessionId: json['sessionId'] as String,
      reservantId: json['reservantId'] as String,
      creatorId: json['creatorId'] as String,
      slotId: json['slotId'] as String,
      status: $enumDecode(_$ReservationStatusEnumMap, json['status']),
      totalAmount: (json['totalAmount'] as num).toInt(),
      commissionAmount: (json['commissionAmount'] as num).toInt(),
      creatorNetAmount: (json['creatorNetAmount'] as num).toInt(),
      confirmationMode: $enumDecode(
        _$ConfirmationModeEnumMap,
        json['confirmationMode'],
      ),
      notes: json['notes'] as String?,
      cancellationDeadline: json['cancellationDeadline'] == null
          ? null
          : DateTime.parse(json['cancellationDeadline'] as String),
      cancelledBy: $enumDecodeNullable(
        _$CancelledByEnumMap,
        json['cancelledBy'],
      ),
      cancellationReason: json['cancellationReason'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
      confirmedAt: json['confirmedAt'] == null
          ? null
          : DateTime.parse(json['confirmedAt'] as String),
      cancelledAt: json['cancelledAt'] == null
          ? null
          : DateTime.parse(json['cancelledAt'] as String),
      completedAt: json['completedAt'] == null
          ? null
          : DateTime.parse(json['completedAt'] as String),
    );

Map<String, dynamic> _$$ReservationImplToJson(_$ReservationImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'reference': instance.reference,
      'sessionId': instance.sessionId,
      'reservantId': instance.reservantId,
      'creatorId': instance.creatorId,
      'slotId': instance.slotId,
      'status': _$ReservationStatusEnumMap[instance.status]!,
      'totalAmount': instance.totalAmount,
      'commissionAmount': instance.commissionAmount,
      'creatorNetAmount': instance.creatorNetAmount,
      'confirmationMode': _$ConfirmationModeEnumMap[instance.confirmationMode]!,
      'notes': instance.notes,
      'cancellationDeadline': instance.cancellationDeadline?.toIso8601String(),
      'cancelledBy': _$CancelledByEnumMap[instance.cancelledBy],
      'cancellationReason': instance.cancellationReason,
      'createdAt': instance.createdAt.toIso8601String(),
      'confirmedAt': instance.confirmedAt?.toIso8601String(),
      'cancelledAt': instance.cancelledAt?.toIso8601String(),
      'completedAt': instance.completedAt?.toIso8601String(),
    };

const _$ReservationStatusEnumMap = {
  ReservationStatus.pending: 'pending',
  ReservationStatus.confirmed: 'confirmed',
  ReservationStatus.refused: 'refused',
  ReservationStatus.cancelled: 'cancelled',
  ReservationStatus.completed: 'completed',
};

const _$ConfirmationModeEnumMap = {
  ConfirmationMode.instant: 'instant',
  ConfirmationMode.manual: 'manual',
};

const _$CancelledByEnumMap = {
  CancelledBy.creator: 'creator',
  CancelledBy.reservant: 'reservant',
};
