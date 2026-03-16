// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_User _$UserFromJson(Map<String, dynamic> json) => _User(
  id: json['id'] as String,
  email: json['email'] as String?,
  phone: json['phone'] as String?,
  firstName: json['firstName'] as String,
  lastName: json['lastName'] as String,
  role: $enumDecode(_$UserRoleEnumMap, json['role']),
  authProvider: $enumDecode(_$AuthProviderEnumMap, json['authProvider']),
  profilePhotoUrl: json['profilePhotoUrl'] as String?,
  emailVerified: json['emailVerified'] as bool? ?? false,
  phoneVerified: json['phoneVerified'] as bool? ?? false,
  onboardingCompleted: json['onboardingCompleted'] as bool? ?? false,
  roleSelected: json['roleSelected'] as bool? ?? false,
  fcmToken: json['fcmToken'] as String?,
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$UserToJson(_User instance) => <String, dynamic>{
  'id': instance.id,
  'email': instance.email,
  'phone': instance.phone,
  'firstName': instance.firstName,
  'lastName': instance.lastName,
  'role': _$UserRoleEnumMap[instance.role]!,
  'authProvider': _$AuthProviderEnumMap[instance.authProvider]!,
  'profilePhotoUrl': instance.profilePhotoUrl,
  'emailVerified': instance.emailVerified,
  'phoneVerified': instance.phoneVerified,
  'onboardingCompleted': instance.onboardingCompleted,
  'roleSelected': instance.roleSelected,
  'fcmToken': instance.fcmToken,
  'createdAt': instance.createdAt.toIso8601String(),
  'updatedAt': instance.updatedAt.toIso8601String(),
};

const _$UserRoleEnumMap = {
  UserRole.creator: 'creator',
  UserRole.booker: 'booker',
  UserRole.dual: 'dual',
};

const _$AuthProviderEnumMap = {
  AuthProvider.email: 'email',
  AuthProvider.phone: 'phone',
  AuthProvider.google: 'google',
};
