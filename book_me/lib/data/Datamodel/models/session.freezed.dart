// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'session.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Session {

 String get id; String get creatorId; String get name; String? get description; String? get coverImageUrl; Sector get sector; SessionVisibility get visibility; SessionStatus get status; String? get uniqueUrl; String? get qrCodeUrl; ReservationType get reservationType; int get capacityPerSlot; ConfirmationMode get confirmationMode; int get cancellationPolicyHours; bool get isRecurrent; String? get recurrencePattern; double? get latitude; double? get longitude; DateTime get createdAt; DateTime? get publishedAt; DateTime get updatedAt;
/// Create a copy of Session
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SessionCopyWith<Session> get copyWith => _$SessionCopyWithImpl<Session>(this as Session, _$identity);

  /// Serializes this Session to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Session&&(identical(other.id, id) || other.id == id)&&(identical(other.creatorId, creatorId) || other.creatorId == creatorId)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.coverImageUrl, coverImageUrl) || other.coverImageUrl == coverImageUrl)&&(identical(other.sector, sector) || other.sector == sector)&&(identical(other.visibility, visibility) || other.visibility == visibility)&&(identical(other.status, status) || other.status == status)&&(identical(other.uniqueUrl, uniqueUrl) || other.uniqueUrl == uniqueUrl)&&(identical(other.qrCodeUrl, qrCodeUrl) || other.qrCodeUrl == qrCodeUrl)&&(identical(other.reservationType, reservationType) || other.reservationType == reservationType)&&(identical(other.capacityPerSlot, capacityPerSlot) || other.capacityPerSlot == capacityPerSlot)&&(identical(other.confirmationMode, confirmationMode) || other.confirmationMode == confirmationMode)&&(identical(other.cancellationPolicyHours, cancellationPolicyHours) || other.cancellationPolicyHours == cancellationPolicyHours)&&(identical(other.isRecurrent, isRecurrent) || other.isRecurrent == isRecurrent)&&(identical(other.recurrencePattern, recurrencePattern) || other.recurrencePattern == recurrencePattern)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.publishedAt, publishedAt) || other.publishedAt == publishedAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,creatorId,name,description,coverImageUrl,sector,visibility,status,uniqueUrl,qrCodeUrl,reservationType,capacityPerSlot,confirmationMode,cancellationPolicyHours,isRecurrent,recurrencePattern,latitude,longitude,createdAt,publishedAt,updatedAt]);

@override
String toString() {
  return 'Session(id: $id, creatorId: $creatorId, name: $name, description: $description, coverImageUrl: $coverImageUrl, sector: $sector, visibility: $visibility, status: $status, uniqueUrl: $uniqueUrl, qrCodeUrl: $qrCodeUrl, reservationType: $reservationType, capacityPerSlot: $capacityPerSlot, confirmationMode: $confirmationMode, cancellationPolicyHours: $cancellationPolicyHours, isRecurrent: $isRecurrent, recurrencePattern: $recurrencePattern, latitude: $latitude, longitude: $longitude, createdAt: $createdAt, publishedAt: $publishedAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $SessionCopyWith<$Res>  {
  factory $SessionCopyWith(Session value, $Res Function(Session) _then) = _$SessionCopyWithImpl;
@useResult
$Res call({
 String id, String creatorId, String name, String? description, String? coverImageUrl, Sector sector, SessionVisibility visibility, SessionStatus status, String? uniqueUrl, String? qrCodeUrl, ReservationType reservationType, int capacityPerSlot, ConfirmationMode confirmationMode, int cancellationPolicyHours, bool isRecurrent, String? recurrencePattern, double? latitude, double? longitude, DateTime createdAt, DateTime? publishedAt, DateTime updatedAt
});




}
/// @nodoc
class _$SessionCopyWithImpl<$Res>
    implements $SessionCopyWith<$Res> {
  _$SessionCopyWithImpl(this._self, this._then);

  final Session _self;
  final $Res Function(Session) _then;

/// Create a copy of Session
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? creatorId = null,Object? name = null,Object? description = freezed,Object? coverImageUrl = freezed,Object? sector = null,Object? visibility = null,Object? status = null,Object? uniqueUrl = freezed,Object? qrCodeUrl = freezed,Object? reservationType = null,Object? capacityPerSlot = null,Object? confirmationMode = null,Object? cancellationPolicyHours = null,Object? isRecurrent = null,Object? recurrencePattern = freezed,Object? latitude = freezed,Object? longitude = freezed,Object? createdAt = null,Object? publishedAt = freezed,Object? updatedAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,creatorId: null == creatorId ? _self.creatorId : creatorId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,coverImageUrl: freezed == coverImageUrl ? _self.coverImageUrl : coverImageUrl // ignore: cast_nullable_to_non_nullable
as String?,sector: null == sector ? _self.sector : sector // ignore: cast_nullable_to_non_nullable
as Sector,visibility: null == visibility ? _self.visibility : visibility // ignore: cast_nullable_to_non_nullable
as SessionVisibility,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as SessionStatus,uniqueUrl: freezed == uniqueUrl ? _self.uniqueUrl : uniqueUrl // ignore: cast_nullable_to_non_nullable
as String?,qrCodeUrl: freezed == qrCodeUrl ? _self.qrCodeUrl : qrCodeUrl // ignore: cast_nullable_to_non_nullable
as String?,reservationType: null == reservationType ? _self.reservationType : reservationType // ignore: cast_nullable_to_non_nullable
as ReservationType,capacityPerSlot: null == capacityPerSlot ? _self.capacityPerSlot : capacityPerSlot // ignore: cast_nullable_to_non_nullable
as int,confirmationMode: null == confirmationMode ? _self.confirmationMode : confirmationMode // ignore: cast_nullable_to_non_nullable
as ConfirmationMode,cancellationPolicyHours: null == cancellationPolicyHours ? _self.cancellationPolicyHours : cancellationPolicyHours // ignore: cast_nullable_to_non_nullable
as int,isRecurrent: null == isRecurrent ? _self.isRecurrent : isRecurrent // ignore: cast_nullable_to_non_nullable
as bool,recurrencePattern: freezed == recurrencePattern ? _self.recurrencePattern : recurrencePattern // ignore: cast_nullable_to_non_nullable
as String?,latitude: freezed == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double?,longitude: freezed == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,publishedAt: freezed == publishedAt ? _self.publishedAt : publishedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [Session].
extension SessionPatterns on Session {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Session value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Session() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Session value)  $default,){
final _that = this;
switch (_that) {
case _Session():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Session value)?  $default,){
final _that = this;
switch (_that) {
case _Session() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String creatorId,  String name,  String? description,  String? coverImageUrl,  Sector sector,  SessionVisibility visibility,  SessionStatus status,  String? uniqueUrl,  String? qrCodeUrl,  ReservationType reservationType,  int capacityPerSlot,  ConfirmationMode confirmationMode,  int cancellationPolicyHours,  bool isRecurrent,  String? recurrencePattern,  double? latitude,  double? longitude,  DateTime createdAt,  DateTime? publishedAt,  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Session() when $default != null:
return $default(_that.id,_that.creatorId,_that.name,_that.description,_that.coverImageUrl,_that.sector,_that.visibility,_that.status,_that.uniqueUrl,_that.qrCodeUrl,_that.reservationType,_that.capacityPerSlot,_that.confirmationMode,_that.cancellationPolicyHours,_that.isRecurrent,_that.recurrencePattern,_that.latitude,_that.longitude,_that.createdAt,_that.publishedAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String creatorId,  String name,  String? description,  String? coverImageUrl,  Sector sector,  SessionVisibility visibility,  SessionStatus status,  String? uniqueUrl,  String? qrCodeUrl,  ReservationType reservationType,  int capacityPerSlot,  ConfirmationMode confirmationMode,  int cancellationPolicyHours,  bool isRecurrent,  String? recurrencePattern,  double? latitude,  double? longitude,  DateTime createdAt,  DateTime? publishedAt,  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _Session():
return $default(_that.id,_that.creatorId,_that.name,_that.description,_that.coverImageUrl,_that.sector,_that.visibility,_that.status,_that.uniqueUrl,_that.qrCodeUrl,_that.reservationType,_that.capacityPerSlot,_that.confirmationMode,_that.cancellationPolicyHours,_that.isRecurrent,_that.recurrencePattern,_that.latitude,_that.longitude,_that.createdAt,_that.publishedAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String creatorId,  String name,  String? description,  String? coverImageUrl,  Sector sector,  SessionVisibility visibility,  SessionStatus status,  String? uniqueUrl,  String? qrCodeUrl,  ReservationType reservationType,  int capacityPerSlot,  ConfirmationMode confirmationMode,  int cancellationPolicyHours,  bool isRecurrent,  String? recurrencePattern,  double? latitude,  double? longitude,  DateTime createdAt,  DateTime? publishedAt,  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _Session() when $default != null:
return $default(_that.id,_that.creatorId,_that.name,_that.description,_that.coverImageUrl,_that.sector,_that.visibility,_that.status,_that.uniqueUrl,_that.qrCodeUrl,_that.reservationType,_that.capacityPerSlot,_that.confirmationMode,_that.cancellationPolicyHours,_that.isRecurrent,_that.recurrencePattern,_that.latitude,_that.longitude,_that.createdAt,_that.publishedAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Session implements Session {
  const _Session({required this.id, required this.creatorId, required this.name, this.description, this.coverImageUrl, required this.sector, required this.visibility, required this.status, this.uniqueUrl, this.qrCodeUrl, required this.reservationType, this.capacityPerSlot = 1, required this.confirmationMode, this.cancellationPolicyHours = 24, this.isRecurrent = false, this.recurrencePattern, this.latitude, this.longitude, required this.createdAt, this.publishedAt, required this.updatedAt});
  factory _Session.fromJson(Map<String, dynamic> json) => _$SessionFromJson(json);

@override final  String id;
@override final  String creatorId;
@override final  String name;
@override final  String? description;
@override final  String? coverImageUrl;
@override final  Sector sector;
@override final  SessionVisibility visibility;
@override final  SessionStatus status;
@override final  String? uniqueUrl;
@override final  String? qrCodeUrl;
@override final  ReservationType reservationType;
@override@JsonKey() final  int capacityPerSlot;
@override final  ConfirmationMode confirmationMode;
@override@JsonKey() final  int cancellationPolicyHours;
@override@JsonKey() final  bool isRecurrent;
@override final  String? recurrencePattern;
@override final  double? latitude;
@override final  double? longitude;
@override final  DateTime createdAt;
@override final  DateTime? publishedAt;
@override final  DateTime updatedAt;

/// Create a copy of Session
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SessionCopyWith<_Session> get copyWith => __$SessionCopyWithImpl<_Session>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SessionToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Session&&(identical(other.id, id) || other.id == id)&&(identical(other.creatorId, creatorId) || other.creatorId == creatorId)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.coverImageUrl, coverImageUrl) || other.coverImageUrl == coverImageUrl)&&(identical(other.sector, sector) || other.sector == sector)&&(identical(other.visibility, visibility) || other.visibility == visibility)&&(identical(other.status, status) || other.status == status)&&(identical(other.uniqueUrl, uniqueUrl) || other.uniqueUrl == uniqueUrl)&&(identical(other.qrCodeUrl, qrCodeUrl) || other.qrCodeUrl == qrCodeUrl)&&(identical(other.reservationType, reservationType) || other.reservationType == reservationType)&&(identical(other.capacityPerSlot, capacityPerSlot) || other.capacityPerSlot == capacityPerSlot)&&(identical(other.confirmationMode, confirmationMode) || other.confirmationMode == confirmationMode)&&(identical(other.cancellationPolicyHours, cancellationPolicyHours) || other.cancellationPolicyHours == cancellationPolicyHours)&&(identical(other.isRecurrent, isRecurrent) || other.isRecurrent == isRecurrent)&&(identical(other.recurrencePattern, recurrencePattern) || other.recurrencePattern == recurrencePattern)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.publishedAt, publishedAt) || other.publishedAt == publishedAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,creatorId,name,description,coverImageUrl,sector,visibility,status,uniqueUrl,qrCodeUrl,reservationType,capacityPerSlot,confirmationMode,cancellationPolicyHours,isRecurrent,recurrencePattern,latitude,longitude,createdAt,publishedAt,updatedAt]);

@override
String toString() {
  return 'Session(id: $id, creatorId: $creatorId, name: $name, description: $description, coverImageUrl: $coverImageUrl, sector: $sector, visibility: $visibility, status: $status, uniqueUrl: $uniqueUrl, qrCodeUrl: $qrCodeUrl, reservationType: $reservationType, capacityPerSlot: $capacityPerSlot, confirmationMode: $confirmationMode, cancellationPolicyHours: $cancellationPolicyHours, isRecurrent: $isRecurrent, recurrencePattern: $recurrencePattern, latitude: $latitude, longitude: $longitude, createdAt: $createdAt, publishedAt: $publishedAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$SessionCopyWith<$Res> implements $SessionCopyWith<$Res> {
  factory _$SessionCopyWith(_Session value, $Res Function(_Session) _then) = __$SessionCopyWithImpl;
@override @useResult
$Res call({
 String id, String creatorId, String name, String? description, String? coverImageUrl, Sector sector, SessionVisibility visibility, SessionStatus status, String? uniqueUrl, String? qrCodeUrl, ReservationType reservationType, int capacityPerSlot, ConfirmationMode confirmationMode, int cancellationPolicyHours, bool isRecurrent, String? recurrencePattern, double? latitude, double? longitude, DateTime createdAt, DateTime? publishedAt, DateTime updatedAt
});




}
/// @nodoc
class __$SessionCopyWithImpl<$Res>
    implements _$SessionCopyWith<$Res> {
  __$SessionCopyWithImpl(this._self, this._then);

  final _Session _self;
  final $Res Function(_Session) _then;

/// Create a copy of Session
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? creatorId = null,Object? name = null,Object? description = freezed,Object? coverImageUrl = freezed,Object? sector = null,Object? visibility = null,Object? status = null,Object? uniqueUrl = freezed,Object? qrCodeUrl = freezed,Object? reservationType = null,Object? capacityPerSlot = null,Object? confirmationMode = null,Object? cancellationPolicyHours = null,Object? isRecurrent = null,Object? recurrencePattern = freezed,Object? latitude = freezed,Object? longitude = freezed,Object? createdAt = null,Object? publishedAt = freezed,Object? updatedAt = null,}) {
  return _then(_Session(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,creatorId: null == creatorId ? _self.creatorId : creatorId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,coverImageUrl: freezed == coverImageUrl ? _self.coverImageUrl : coverImageUrl // ignore: cast_nullable_to_non_nullable
as String?,sector: null == sector ? _self.sector : sector // ignore: cast_nullable_to_non_nullable
as Sector,visibility: null == visibility ? _self.visibility : visibility // ignore: cast_nullable_to_non_nullable
as SessionVisibility,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as SessionStatus,uniqueUrl: freezed == uniqueUrl ? _self.uniqueUrl : uniqueUrl // ignore: cast_nullable_to_non_nullable
as String?,qrCodeUrl: freezed == qrCodeUrl ? _self.qrCodeUrl : qrCodeUrl // ignore: cast_nullable_to_non_nullable
as String?,reservationType: null == reservationType ? _self.reservationType : reservationType // ignore: cast_nullable_to_non_nullable
as ReservationType,capacityPerSlot: null == capacityPerSlot ? _self.capacityPerSlot : capacityPerSlot // ignore: cast_nullable_to_non_nullable
as int,confirmationMode: null == confirmationMode ? _self.confirmationMode : confirmationMode // ignore: cast_nullable_to_non_nullable
as ConfirmationMode,cancellationPolicyHours: null == cancellationPolicyHours ? _self.cancellationPolicyHours : cancellationPolicyHours // ignore: cast_nullable_to_non_nullable
as int,isRecurrent: null == isRecurrent ? _self.isRecurrent : isRecurrent // ignore: cast_nullable_to_non_nullable
as bool,recurrencePattern: freezed == recurrencePattern ? _self.recurrencePattern : recurrencePattern // ignore: cast_nullable_to_non_nullable
as String?,latitude: freezed == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double?,longitude: freezed == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,publishedAt: freezed == publishedAt ? _self.publishedAt : publishedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
