// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'session.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SessionImpl _$$SessionImplFromJson(Map<String, dynamic> json) =>
    _$SessionImpl(
      id: json['id'] as String,
      creatorId: json['creatorId'] as String,
      name: json['name'] as String,
      description: json['description'] as String?,
      coverImageUrl: json['coverImageUrl'] as String?,
      sector: $enumDecode(_$SectorEnumMap, json['sector']),
      visibility: $enumDecode(_$SessionVisibilityEnumMap, json['visibility']),
      status: $enumDecode(_$SessionStatusEnumMap, json['status']),
      uniqueUrl: json['uniqueUrl'] as String?,
      qrCodeUrl: json['qrCodeUrl'] as String?,
      reservationType: $enumDecode(
        _$ReservationTypeEnumMap,
        json['reservationType'],
      ),
      capacityPerSlot: (json['capacityPerSlot'] as num?)?.toInt() ?? 1,
      confirmationMode: $enumDecode(
        _$ConfirmationModeEnumMap,
        json['confirmationMode'],
      ),
      cancellationPolicyHours:
          (json['cancellationPolicyHours'] as num?)?.toInt() ?? 24,
      isRecurrent: json['isRecurrent'] as bool? ?? false,
      recurrencePattern: json['recurrencePattern'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
      publishedAt: json['publishedAt'] == null
          ? null
          : DateTime.parse(json['publishedAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$$SessionImplToJson(_$SessionImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'creatorId': instance.creatorId,
      'name': instance.name,
      'description': instance.description,
      'coverImageUrl': instance.coverImageUrl,
      'sector': _$SectorEnumMap[instance.sector]!,
      'visibility': _$SessionVisibilityEnumMap[instance.visibility]!,
      'status': _$SessionStatusEnumMap[instance.status]!,
      'uniqueUrl': instance.uniqueUrl,
      'qrCodeUrl': instance.qrCodeUrl,
      'reservationType': _$ReservationTypeEnumMap[instance.reservationType]!,
      'capacityPerSlot': instance.capacityPerSlot,
      'confirmationMode': _$ConfirmationModeEnumMap[instance.confirmationMode]!,
      'cancellationPolicyHours': instance.cancellationPolicyHours,
      'isRecurrent': instance.isRecurrent,
      'recurrencePattern': instance.recurrencePattern,
      'createdAt': instance.createdAt.toIso8601String(),
      'publishedAt': instance.publishedAt?.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
    };

const _$SectorEnumMap = {
  Sector.hotellerie: 'hotellerie',
  Sector.restauration: 'restauration',
  Sector.medical: 'medical',
  Sector.beaute: 'beaute',
  Sector.sport: 'sport',
  Sector.formation: 'formation',
  Sector.conseil: 'conseil',
  Sector.servicesDomicile: 'services_domicile',
  Sector.tourisme: 'tourisme',
};

const _$SessionVisibilityEnumMap = {
  SessionVisibility.public_: 'public',
  SessionVisibility.private_: 'private',
};

const _$SessionStatusEnumMap = {
  SessionStatus.draft: 'draft',
  SessionStatus.published: 'published',
  SessionStatus.archived: 'archived',
};

const _$ReservationTypeEnumMap = {
  ReservationType.presentiel: 'presentiel',
  ReservationType.enLigne: 'en_ligne',
  ReservationType.hybride: 'hybride',
};

const _$ConfirmationModeEnumMap = {
  ConfirmationMode.instant: 'instant',
  ConfirmationMode.manual: 'manual',
};
