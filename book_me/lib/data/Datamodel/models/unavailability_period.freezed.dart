// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'unavailability_period.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UnavailabilityPeriod {

 String get id; String get sessionId; DateTime get startDate; DateTime get endDate; String? get reason;
/// Create a copy of UnavailabilityPeriod
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UnavailabilityPeriodCopyWith<UnavailabilityPeriod> get copyWith => _$UnavailabilityPeriodCopyWithImpl<UnavailabilityPeriod>(this as UnavailabilityPeriod, _$identity);

  /// Serializes this UnavailabilityPeriod to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UnavailabilityPeriod&&(identical(other.id, id) || other.id == id)&&(identical(other.sessionId, sessionId) || other.sessionId == sessionId)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&(identical(other.reason, reason) || other.reason == reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,sessionId,startDate,endDate,reason);

@override
String toString() {
  return 'UnavailabilityPeriod(id: $id, sessionId: $sessionId, startDate: $startDate, endDate: $endDate, reason: $reason)';
}


}

/// @nodoc
abstract mixin class $UnavailabilityPeriodCopyWith<$Res>  {
  factory $UnavailabilityPeriodCopyWith(UnavailabilityPeriod value, $Res Function(UnavailabilityPeriod) _then) = _$UnavailabilityPeriodCopyWithImpl;
@useResult
$Res call({
 String id, String sessionId, DateTime startDate, DateTime endDate, String? reason
});




}
/// @nodoc
class _$UnavailabilityPeriodCopyWithImpl<$Res>
    implements $UnavailabilityPeriodCopyWith<$Res> {
  _$UnavailabilityPeriodCopyWithImpl(this._self, this._then);

  final UnavailabilityPeriod _self;
  final $Res Function(UnavailabilityPeriod) _then;

/// Create a copy of UnavailabilityPeriod
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? sessionId = null,Object? startDate = null,Object? endDate = null,Object? reason = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,sessionId: null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime,endDate: null == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [UnavailabilityPeriod].
extension UnavailabilityPeriodPatterns on UnavailabilityPeriod {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UnavailabilityPeriod value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UnavailabilityPeriod() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UnavailabilityPeriod value)  $default,){
final _that = this;
switch (_that) {
case _UnavailabilityPeriod():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UnavailabilityPeriod value)?  $default,){
final _that = this;
switch (_that) {
case _UnavailabilityPeriod() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String sessionId,  DateTime startDate,  DateTime endDate,  String? reason)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UnavailabilityPeriod() when $default != null:
return $default(_that.id,_that.sessionId,_that.startDate,_that.endDate,_that.reason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String sessionId,  DateTime startDate,  DateTime endDate,  String? reason)  $default,) {final _that = this;
switch (_that) {
case _UnavailabilityPeriod():
return $default(_that.id,_that.sessionId,_that.startDate,_that.endDate,_that.reason);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String sessionId,  DateTime startDate,  DateTime endDate,  String? reason)?  $default,) {final _that = this;
switch (_that) {
case _UnavailabilityPeriod() when $default != null:
return $default(_that.id,_that.sessionId,_that.startDate,_that.endDate,_that.reason);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UnavailabilityPeriod implements UnavailabilityPeriod {
  const _UnavailabilityPeriod({required this.id, required this.sessionId, required this.startDate, required this.endDate, this.reason});
  factory _UnavailabilityPeriod.fromJson(Map<String, dynamic> json) => _$UnavailabilityPeriodFromJson(json);

@override final  String id;
@override final  String sessionId;
@override final  DateTime startDate;
@override final  DateTime endDate;
@override final  String? reason;

/// Create a copy of UnavailabilityPeriod
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UnavailabilityPeriodCopyWith<_UnavailabilityPeriod> get copyWith => __$UnavailabilityPeriodCopyWithImpl<_UnavailabilityPeriod>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UnavailabilityPeriodToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UnavailabilityPeriod&&(identical(other.id, id) || other.id == id)&&(identical(other.sessionId, sessionId) || other.sessionId == sessionId)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&(identical(other.reason, reason) || other.reason == reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,sessionId,startDate,endDate,reason);

@override
String toString() {
  return 'UnavailabilityPeriod(id: $id, sessionId: $sessionId, startDate: $startDate, endDate: $endDate, reason: $reason)';
}


}

/// @nodoc
abstract mixin class _$UnavailabilityPeriodCopyWith<$Res> implements $UnavailabilityPeriodCopyWith<$Res> {
  factory _$UnavailabilityPeriodCopyWith(_UnavailabilityPeriod value, $Res Function(_UnavailabilityPeriod) _then) = __$UnavailabilityPeriodCopyWithImpl;
@override @useResult
$Res call({
 String id, String sessionId, DateTime startDate, DateTime endDate, String? reason
});




}
/// @nodoc
class __$UnavailabilityPeriodCopyWithImpl<$Res>
    implements _$UnavailabilityPeriodCopyWith<$Res> {
  __$UnavailabilityPeriodCopyWithImpl(this._self, this._then);

  final _UnavailabilityPeriod _self;
  final $Res Function(_UnavailabilityPeriod) _then;

/// Create a copy of UnavailabilityPeriod
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? sessionId = null,Object? startDate = null,Object? endDate = null,Object? reason = freezed,}) {
  return _then(_UnavailabilityPeriod(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,sessionId: null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime,endDate: null == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
