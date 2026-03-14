// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reservation_service.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ReservationService _$ReservationServiceFromJson(Map<String, dynamic> json) =>
    _ReservationService(
      reservationId: json['reservationId'] as String,
      serviceId: json['serviceId'] as String,
    );

Map<String, dynamic> _$ReservationServiceToJson(_ReservationService instance) =>
    <String, dynamic>{
      'reservationId': instance.reservationId,
      'serviceId': instance.serviceId,
    };
