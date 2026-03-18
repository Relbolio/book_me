// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'service.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Service _$ServiceFromJson(Map<String, dynamic> json) => _Service(
  id: json['id'] as String,
  sessionId: json['sessionId'] as String,
  name: json['name'] as String,
  description: json['description'] as String?,
  durationMinutes: (json['durationMinutes'] as num?)?.toInt(),
  priceInFCFA: (json['priceInFCFA'] as num?)?.toInt(),
  displayOrder: (json['displayOrder'] as num?)?.toInt() ?? 0,
  isActive: json['isActive'] as bool? ?? true,
  sectorData: json['sectorData'] as Map<String, dynamic>?,
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$ServiceToJson(_Service instance) => <String, dynamic>{
  'id': instance.id,
  'sessionId': instance.sessionId,
  'name': instance.name,
  'description': instance.description,
  'durationMinutes': instance.durationMinutes,
  'priceInFCFA': instance.priceInFCFA,
  'displayOrder': instance.displayOrder,
  'isActive': instance.isActive,
  'sectorData': instance.sectorData,
  'createdAt': instance.createdAt.toIso8601String(),
  'updatedAt': instance.updatedAt.toIso8601String(),
};
