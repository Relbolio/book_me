// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'creator_profile.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CreatorProfile _$CreatorProfileFromJson(Map<String, dynamic> json) =>
    _CreatorProfile(
      id: json['id'] as String,
      userId: json['userId'] as String,
      businessName: json['businessName'] as String,
      businessDescription: json['businessDescription'] as String?,
      businessLogoUrl: json['businessLogoUrl'] as String?,
      sector: $enumDecode(_$SectorEnumMap, json['sector']),
      physicalAddress: json['physicalAddress'] as String?,
      defaultVisioLink: json['defaultVisioLink'] as String?,
      averageRating: (json['averageRating'] as num?)?.toDouble() ?? 0.0,
      totalReviews: (json['totalReviews'] as num?)?.toInt() ?? 0,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$CreatorProfileToJson(_CreatorProfile instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'businessName': instance.businessName,
      'businessDescription': instance.businessDescription,
      'businessLogoUrl': instance.businessLogoUrl,
      'sector': _$SectorEnumMap[instance.sector]!,
      'physicalAddress': instance.physicalAddress,
      'defaultVisioLink': instance.defaultVisioLink,
      'averageRating': instance.averageRating,
      'totalReviews': instance.totalReviews,
      'createdAt': instance.createdAt.toIso8601String(),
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
