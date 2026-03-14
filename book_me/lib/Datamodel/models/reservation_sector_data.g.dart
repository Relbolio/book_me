// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reservation_sector_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ReservationSectorDataImpl _$$ReservationSectorDataImplFromJson(
  Map<String, dynamic> json,
) => _$ReservationSectorDataImpl(
  reservationId: json['reservationId'] as String,
  medicalNotes: json['medicalNotes'] as String?,
  consultationSubject: json['consultationSubject'] as String?,
  interventionAddress: json['interventionAddress'] as String?,
  needDescription: json['needDescription'] as String?,
  numberOfGuests: (json['numberOfGuests'] as num?)?.toInt(),
  numberOfParticipants: (json['numberOfParticipants'] as num?)?.toInt(),
  arrivalDate: json['arrivalDate'] == null
      ? null
      : DateTime.parse(json['arrivalDate'] as String),
  departureDate: json['departureDate'] == null
      ? null
      : DateTime.parse(json['departureDate'] as String),
);

Map<String, dynamic> _$$ReservationSectorDataImplToJson(
  _$ReservationSectorDataImpl instance,
) => <String, dynamic>{
  'reservationId': instance.reservationId,
  'medicalNotes': instance.medicalNotes,
  'consultationSubject': instance.consultationSubject,
  'interventionAddress': instance.interventionAddress,
  'needDescription': instance.needDescription,
  'numberOfGuests': instance.numberOfGuests,
  'numberOfParticipants': instance.numberOfParticipants,
  'arrivalDate': instance.arrivalDate?.toIso8601String(),
  'departureDate': instance.departureDate?.toIso8601String(),
};
