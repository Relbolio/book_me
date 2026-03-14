// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'creator_profile.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreatorProfile {

 String get id; String get userId; String get businessName; String? get businessDescription; String? get businessLogoUrl; Sector get sector; String? get physicalAddress; String? get defaultVisioLink; double get averageRating; int get totalReviews; DateTime get createdAt; DateTime get updatedAt;
/// Create a copy of CreatorProfile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreatorProfileCopyWith<CreatorProfile> get copyWith => _$CreatorProfileCopyWithImpl<CreatorProfile>(this as CreatorProfile, _$identity);

  /// Serializes this CreatorProfile to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreatorProfile&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.businessName, businessName) || other.businessName == businessName)&&(identical(other.businessDescription, businessDescription) || other.businessDescription == businessDescription)&&(identical(other.businessLogoUrl, businessLogoUrl) || other.businessLogoUrl == businessLogoUrl)&&(identical(other.sector, sector) || other.sector == sector)&&(identical(other.physicalAddress, physicalAddress) || other.physicalAddress == physicalAddress)&&(identical(other.defaultVisioLink, defaultVisioLink) || other.defaultVisioLink == defaultVisioLink)&&(identical(other.averageRating, averageRating) || other.averageRating == averageRating)&&(identical(other.totalReviews, totalReviews) || other.totalReviews == totalReviews)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,userId,businessName,businessDescription,businessLogoUrl,sector,physicalAddress,defaultVisioLink,averageRating,totalReviews,createdAt,updatedAt);

@override
String toString() {
  return 'CreatorProfile(id: $id, userId: $userId, businessName: $businessName, businessDescription: $businessDescription, businessLogoUrl: $businessLogoUrl, sector: $sector, physicalAddress: $physicalAddress, defaultVisioLink: $defaultVisioLink, averageRating: $averageRating, totalReviews: $totalReviews, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $CreatorProfileCopyWith<$Res>  {
  factory $CreatorProfileCopyWith(CreatorProfile value, $Res Function(CreatorProfile) _then) = _$CreatorProfileCopyWithImpl;
@useResult
$Res call({
 String id, String userId, String businessName, String? businessDescription, String? businessLogoUrl, Sector sector, String? physicalAddress, String? defaultVisioLink, double averageRating, int totalReviews, DateTime createdAt, DateTime updatedAt
});




}
/// @nodoc
class _$CreatorProfileCopyWithImpl<$Res>
    implements $CreatorProfileCopyWith<$Res> {
  _$CreatorProfileCopyWithImpl(this._self, this._then);

  final CreatorProfile _self;
  final $Res Function(CreatorProfile) _then;

/// Create a copy of CreatorProfile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? userId = null,Object? businessName = null,Object? businessDescription = freezed,Object? businessLogoUrl = freezed,Object? sector = null,Object? physicalAddress = freezed,Object? defaultVisioLink = freezed,Object? averageRating = null,Object? totalReviews = null,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,businessName: null == businessName ? _self.businessName : businessName // ignore: cast_nullable_to_non_nullable
as String,businessDescription: freezed == businessDescription ? _self.businessDescription : businessDescription // ignore: cast_nullable_to_non_nullable
as String?,businessLogoUrl: freezed == businessLogoUrl ? _self.businessLogoUrl : businessLogoUrl // ignore: cast_nullable_to_non_nullable
as String?,sector: null == sector ? _self.sector : sector // ignore: cast_nullable_to_non_nullable
as Sector,physicalAddress: freezed == physicalAddress ? _self.physicalAddress : physicalAddress // ignore: cast_nullable_to_non_nullable
as String?,defaultVisioLink: freezed == defaultVisioLink ? _self.defaultVisioLink : defaultVisioLink // ignore: cast_nullable_to_non_nullable
as String?,averageRating: null == averageRating ? _self.averageRating : averageRating // ignore: cast_nullable_to_non_nullable
as double,totalReviews: null == totalReviews ? _self.totalReviews : totalReviews // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [CreatorProfile].
extension CreatorProfilePatterns on CreatorProfile {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreatorProfile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreatorProfile() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreatorProfile value)  $default,){
final _that = this;
switch (_that) {
case _CreatorProfile():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreatorProfile value)?  $default,){
final _that = this;
switch (_that) {
case _CreatorProfile() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String userId,  String businessName,  String? businessDescription,  String? businessLogoUrl,  Sector sector,  String? physicalAddress,  String? defaultVisioLink,  double averageRating,  int totalReviews,  DateTime createdAt,  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreatorProfile() when $default != null:
return $default(_that.id,_that.userId,_that.businessName,_that.businessDescription,_that.businessLogoUrl,_that.sector,_that.physicalAddress,_that.defaultVisioLink,_that.averageRating,_that.totalReviews,_that.createdAt,_that.updatedAt);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String userId,  String businessName,  String? businessDescription,  String? businessLogoUrl,  Sector sector,  String? physicalAddress,  String? defaultVisioLink,  double averageRating,  int totalReviews,  DateTime createdAt,  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _CreatorProfile():
return $default(_that.id,_that.userId,_that.businessName,_that.businessDescription,_that.businessLogoUrl,_that.sector,_that.physicalAddress,_that.defaultVisioLink,_that.averageRating,_that.totalReviews,_that.createdAt,_that.updatedAt);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String userId,  String businessName,  String? businessDescription,  String? businessLogoUrl,  Sector sector,  String? physicalAddress,  String? defaultVisioLink,  double averageRating,  int totalReviews,  DateTime createdAt,  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _CreatorProfile() when $default != null:
return $default(_that.id,_that.userId,_that.businessName,_that.businessDescription,_that.businessLogoUrl,_that.sector,_that.physicalAddress,_that.defaultVisioLink,_that.averageRating,_that.totalReviews,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreatorProfile implements CreatorProfile {
  const _CreatorProfile({required this.id, required this.userId, required this.businessName, this.businessDescription, this.businessLogoUrl, required this.sector, this.physicalAddress, this.defaultVisioLink, this.averageRating = 0.0, this.totalReviews = 0, required this.createdAt, required this.updatedAt});
  factory _CreatorProfile.fromJson(Map<String, dynamic> json) => _$CreatorProfileFromJson(json);

@override final  String id;
@override final  String userId;
@override final  String businessName;
@override final  String? businessDescription;
@override final  String? businessLogoUrl;
@override final  Sector sector;
@override final  String? physicalAddress;
@override final  String? defaultVisioLink;
@override@JsonKey() final  double averageRating;
@override@JsonKey() final  int totalReviews;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;

/// Create a copy of CreatorProfile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreatorProfileCopyWith<_CreatorProfile> get copyWith => __$CreatorProfileCopyWithImpl<_CreatorProfile>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreatorProfileToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreatorProfile&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.businessName, businessName) || other.businessName == businessName)&&(identical(other.businessDescription, businessDescription) || other.businessDescription == businessDescription)&&(identical(other.businessLogoUrl, businessLogoUrl) || other.businessLogoUrl == businessLogoUrl)&&(identical(other.sector, sector) || other.sector == sector)&&(identical(other.physicalAddress, physicalAddress) || other.physicalAddress == physicalAddress)&&(identical(other.defaultVisioLink, defaultVisioLink) || other.defaultVisioLink == defaultVisioLink)&&(identical(other.averageRating, averageRating) || other.averageRating == averageRating)&&(identical(other.totalReviews, totalReviews) || other.totalReviews == totalReviews)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,userId,businessName,businessDescription,businessLogoUrl,sector,physicalAddress,defaultVisioLink,averageRating,totalReviews,createdAt,updatedAt);

@override
String toString() {
  return 'CreatorProfile(id: $id, userId: $userId, businessName: $businessName, businessDescription: $businessDescription, businessLogoUrl: $businessLogoUrl, sector: $sector, physicalAddress: $physicalAddress, defaultVisioLink: $defaultVisioLink, averageRating: $averageRating, totalReviews: $totalReviews, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$CreatorProfileCopyWith<$Res> implements $CreatorProfileCopyWith<$Res> {
  factory _$CreatorProfileCopyWith(_CreatorProfile value, $Res Function(_CreatorProfile) _then) = __$CreatorProfileCopyWithImpl;
@override @useResult
$Res call({
 String id, String userId, String businessName, String? businessDescription, String? businessLogoUrl, Sector sector, String? physicalAddress, String? defaultVisioLink, double averageRating, int totalReviews, DateTime createdAt, DateTime updatedAt
});




}
/// @nodoc
class __$CreatorProfileCopyWithImpl<$Res>
    implements _$CreatorProfileCopyWith<$Res> {
  __$CreatorProfileCopyWithImpl(this._self, this._then);

  final _CreatorProfile _self;
  final $Res Function(_CreatorProfile) _then;

/// Create a copy of CreatorProfile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? userId = null,Object? businessName = null,Object? businessDescription = freezed,Object? businessLogoUrl = freezed,Object? sector = null,Object? physicalAddress = freezed,Object? defaultVisioLink = freezed,Object? averageRating = null,Object? totalReviews = null,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_CreatorProfile(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,businessName: null == businessName ? _self.businessName : businessName // ignore: cast_nullable_to_non_nullable
as String,businessDescription: freezed == businessDescription ? _self.businessDescription : businessDescription // ignore: cast_nullable_to_non_nullable
as String?,businessLogoUrl: freezed == businessLogoUrl ? _self.businessLogoUrl : businessLogoUrl // ignore: cast_nullable_to_non_nullable
as String?,sector: null == sector ? _self.sector : sector // ignore: cast_nullable_to_non_nullable
as Sector,physicalAddress: freezed == physicalAddress ? _self.physicalAddress : physicalAddress // ignore: cast_nullable_to_non_nullable
as String?,defaultVisioLink: freezed == defaultVisioLink ? _self.defaultVisioLink : defaultVisioLink // ignore: cast_nullable_to_non_nullable
as String?,averageRating: null == averageRating ? _self.averageRating : averageRating // ignore: cast_nullable_to_non_nullable
as double,totalReviews: null == totalReviews ? _self.totalReviews : totalReviews // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
