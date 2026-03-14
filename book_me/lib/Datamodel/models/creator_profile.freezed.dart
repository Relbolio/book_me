// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'creator_profile.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

CreatorProfile _$CreatorProfileFromJson(Map<String, dynamic> json) {
  return _CreatorProfile.fromJson(json);
}

/// @nodoc
mixin _$CreatorProfile {
  String get id => throw _privateConstructorUsedError;
  String get userId => throw _privateConstructorUsedError;
  String get businessName => throw _privateConstructorUsedError;
  String? get businessDescription => throw _privateConstructorUsedError;
  String? get businessLogoUrl => throw _privateConstructorUsedError;
  Sector get sector => throw _privateConstructorUsedError;
  String? get physicalAddress => throw _privateConstructorUsedError;
  String? get defaultVisioLink => throw _privateConstructorUsedError;
  double get averageRating => throw _privateConstructorUsedError;
  int get totalReviews => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  DateTime get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this CreatorProfile to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CreatorProfile
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CreatorProfileCopyWith<CreatorProfile> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CreatorProfileCopyWith<$Res> {
  factory $CreatorProfileCopyWith(
    CreatorProfile value,
    $Res Function(CreatorProfile) then,
  ) = _$CreatorProfileCopyWithImpl<$Res, CreatorProfile>;
  @useResult
  $Res call({
    String id,
    String userId,
    String businessName,
    String? businessDescription,
    String? businessLogoUrl,
    Sector sector,
    String? physicalAddress,
    String? defaultVisioLink,
    double averageRating,
    int totalReviews,
    DateTime createdAt,
    DateTime updatedAt,
  });
}

/// @nodoc
class _$CreatorProfileCopyWithImpl<$Res, $Val extends CreatorProfile>
    implements $CreatorProfileCopyWith<$Res> {
  _$CreatorProfileCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CreatorProfile
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? businessName = null,
    Object? businessDescription = freezed,
    Object? businessLogoUrl = freezed,
    Object? sector = null,
    Object? physicalAddress = freezed,
    Object? defaultVisioLink = freezed,
    Object? averageRating = null,
    Object? totalReviews = null,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            userId: null == userId
                ? _value.userId
                : userId // ignore: cast_nullable_to_non_nullable
                      as String,
            businessName: null == businessName
                ? _value.businessName
                : businessName // ignore: cast_nullable_to_non_nullable
                      as String,
            businessDescription: freezed == businessDescription
                ? _value.businessDescription
                : businessDescription // ignore: cast_nullable_to_non_nullable
                      as String?,
            businessLogoUrl: freezed == businessLogoUrl
                ? _value.businessLogoUrl
                : businessLogoUrl // ignore: cast_nullable_to_non_nullable
                      as String?,
            sector: null == sector
                ? _value.sector
                : sector // ignore: cast_nullable_to_non_nullable
                      as Sector,
            physicalAddress: freezed == physicalAddress
                ? _value.physicalAddress
                : physicalAddress // ignore: cast_nullable_to_non_nullable
                      as String?,
            defaultVisioLink: freezed == defaultVisioLink
                ? _value.defaultVisioLink
                : defaultVisioLink // ignore: cast_nullable_to_non_nullable
                      as String?,
            averageRating: null == averageRating
                ? _value.averageRating
                : averageRating // ignore: cast_nullable_to_non_nullable
                      as double,
            totalReviews: null == totalReviews
                ? _value.totalReviews
                : totalReviews // ignore: cast_nullable_to_non_nullable
                      as int,
            createdAt: null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            updatedAt: null == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CreatorProfileImplCopyWith<$Res>
    implements $CreatorProfileCopyWith<$Res> {
  factory _$$CreatorProfileImplCopyWith(
    _$CreatorProfileImpl value,
    $Res Function(_$CreatorProfileImpl) then,
  ) = __$$CreatorProfileImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String userId,
    String businessName,
    String? businessDescription,
    String? businessLogoUrl,
    Sector sector,
    String? physicalAddress,
    String? defaultVisioLink,
    double averageRating,
    int totalReviews,
    DateTime createdAt,
    DateTime updatedAt,
  });
}

/// @nodoc
class __$$CreatorProfileImplCopyWithImpl<$Res>
    extends _$CreatorProfileCopyWithImpl<$Res, _$CreatorProfileImpl>
    implements _$$CreatorProfileImplCopyWith<$Res> {
  __$$CreatorProfileImplCopyWithImpl(
    _$CreatorProfileImpl _value,
    $Res Function(_$CreatorProfileImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CreatorProfile
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? businessName = null,
    Object? businessDescription = freezed,
    Object? businessLogoUrl = freezed,
    Object? sector = null,
    Object? physicalAddress = freezed,
    Object? defaultVisioLink = freezed,
    Object? averageRating = null,
    Object? totalReviews = null,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(
      _$CreatorProfileImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        userId: null == userId
            ? _value.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as String,
        businessName: null == businessName
            ? _value.businessName
            : businessName // ignore: cast_nullable_to_non_nullable
                  as String,
        businessDescription: freezed == businessDescription
            ? _value.businessDescription
            : businessDescription // ignore: cast_nullable_to_non_nullable
                  as String?,
        businessLogoUrl: freezed == businessLogoUrl
            ? _value.businessLogoUrl
            : businessLogoUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        sector: null == sector
            ? _value.sector
            : sector // ignore: cast_nullable_to_non_nullable
                  as Sector,
        physicalAddress: freezed == physicalAddress
            ? _value.physicalAddress
            : physicalAddress // ignore: cast_nullable_to_non_nullable
                  as String?,
        defaultVisioLink: freezed == defaultVisioLink
            ? _value.defaultVisioLink
            : defaultVisioLink // ignore: cast_nullable_to_non_nullable
                  as String?,
        averageRating: null == averageRating
            ? _value.averageRating
            : averageRating // ignore: cast_nullable_to_non_nullable
                  as double,
        totalReviews: null == totalReviews
            ? _value.totalReviews
            : totalReviews // ignore: cast_nullable_to_non_nullable
                  as int,
        createdAt: null == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        updatedAt: null == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CreatorProfileImpl implements _CreatorProfile {
  const _$CreatorProfileImpl({
    required this.id,
    required this.userId,
    required this.businessName,
    this.businessDescription,
    this.businessLogoUrl,
    required this.sector,
    this.physicalAddress,
    this.defaultVisioLink,
    this.averageRating = 0.0,
    this.totalReviews = 0,
    required this.createdAt,
    required this.updatedAt,
  });

  factory _$CreatorProfileImpl.fromJson(Map<String, dynamic> json) =>
      _$$CreatorProfileImplFromJson(json);

  @override
  final String id;
  @override
  final String userId;
  @override
  final String businessName;
  @override
  final String? businessDescription;
  @override
  final String? businessLogoUrl;
  @override
  final Sector sector;
  @override
  final String? physicalAddress;
  @override
  final String? defaultVisioLink;
  @override
  @JsonKey()
  final double averageRating;
  @override
  @JsonKey()
  final int totalReviews;
  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAt;

  @override
  String toString() {
    return 'CreatorProfile(id: $id, userId: $userId, businessName: $businessName, businessDescription: $businessDescription, businessLogoUrl: $businessLogoUrl, sector: $sector, physicalAddress: $physicalAddress, defaultVisioLink: $defaultVisioLink, averageRating: $averageRating, totalReviews: $totalReviews, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CreatorProfileImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.businessName, businessName) ||
                other.businessName == businessName) &&
            (identical(other.businessDescription, businessDescription) ||
                other.businessDescription == businessDescription) &&
            (identical(other.businessLogoUrl, businessLogoUrl) ||
                other.businessLogoUrl == businessLogoUrl) &&
            (identical(other.sector, sector) || other.sector == sector) &&
            (identical(other.physicalAddress, physicalAddress) ||
                other.physicalAddress == physicalAddress) &&
            (identical(other.defaultVisioLink, defaultVisioLink) ||
                other.defaultVisioLink == defaultVisioLink) &&
            (identical(other.averageRating, averageRating) ||
                other.averageRating == averageRating) &&
            (identical(other.totalReviews, totalReviews) ||
                other.totalReviews == totalReviews) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    userId,
    businessName,
    businessDescription,
    businessLogoUrl,
    sector,
    physicalAddress,
    defaultVisioLink,
    averageRating,
    totalReviews,
    createdAt,
    updatedAt,
  );

  /// Create a copy of CreatorProfile
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CreatorProfileImplCopyWith<_$CreatorProfileImpl> get copyWith =>
      __$$CreatorProfileImplCopyWithImpl<_$CreatorProfileImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$CreatorProfileImplToJson(this);
  }
}

abstract class _CreatorProfile implements CreatorProfile {
  const factory _CreatorProfile({
    required final String id,
    required final String userId,
    required final String businessName,
    final String? businessDescription,
    final String? businessLogoUrl,
    required final Sector sector,
    final String? physicalAddress,
    final String? defaultVisioLink,
    final double averageRating,
    final int totalReviews,
    required final DateTime createdAt,
    required final DateTime updatedAt,
  }) = _$CreatorProfileImpl;

  factory _CreatorProfile.fromJson(Map<String, dynamic> json) =
      _$CreatorProfileImpl.fromJson;

  @override
  String get id;
  @override
  String get userId;
  @override
  String get businessName;
  @override
  String? get businessDescription;
  @override
  String? get businessLogoUrl;
  @override
  Sector get sector;
  @override
  String? get physicalAddress;
  @override
  String? get defaultVisioLink;
  @override
  double get averageRating;
  @override
  int get totalReviews;
  @override
  DateTime get createdAt;
  @override
  DateTime get updatedAt;

  /// Create a copy of CreatorProfile
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CreatorProfileImplCopyWith<_$CreatorProfileImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
