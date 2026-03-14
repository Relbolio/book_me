// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'platform_config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PlatformConfig {

 String get key;// PK
 String get value; String? get description;
/// Create a copy of PlatformConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlatformConfigCopyWith<PlatformConfig> get copyWith => _$PlatformConfigCopyWithImpl<PlatformConfig>(this as PlatformConfig, _$identity);

  /// Serializes this PlatformConfig to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlatformConfig&&(identical(other.key, key) || other.key == key)&&(identical(other.value, value) || other.value == value)&&(identical(other.description, description) || other.description == description));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,key,value,description);

@override
String toString() {
  return 'PlatformConfig(key: $key, value: $value, description: $description)';
}


}

/// @nodoc
abstract mixin class $PlatformConfigCopyWith<$Res>  {
  factory $PlatformConfigCopyWith(PlatformConfig value, $Res Function(PlatformConfig) _then) = _$PlatformConfigCopyWithImpl;
@useResult
$Res call({
 String key, String value, String? description
});




}
/// @nodoc
class _$PlatformConfigCopyWithImpl<$Res>
    implements $PlatformConfigCopyWith<$Res> {
  _$PlatformConfigCopyWithImpl(this._self, this._then);

  final PlatformConfig _self;
  final $Res Function(PlatformConfig) _then;

/// Create a copy of PlatformConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? key = null,Object? value = null,Object? description = freezed,}) {
  return _then(_self.copyWith(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PlatformConfig].
extension PlatformConfigPatterns on PlatformConfig {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PlatformConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PlatformConfig() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PlatformConfig value)  $default,){
final _that = this;
switch (_that) {
case _PlatformConfig():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PlatformConfig value)?  $default,){
final _that = this;
switch (_that) {
case _PlatformConfig() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String key,  String value,  String? description)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PlatformConfig() when $default != null:
return $default(_that.key,_that.value,_that.description);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String key,  String value,  String? description)  $default,) {final _that = this;
switch (_that) {
case _PlatformConfig():
return $default(_that.key,_that.value,_that.description);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String key,  String value,  String? description)?  $default,) {final _that = this;
switch (_that) {
case _PlatformConfig() when $default != null:
return $default(_that.key,_that.value,_that.description);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PlatformConfig implements PlatformConfig {
  const _PlatformConfig({required this.key, required this.value, this.description});
  factory _PlatformConfig.fromJson(Map<String, dynamic> json) => _$PlatformConfigFromJson(json);

@override final  String key;
// PK
@override final  String value;
@override final  String? description;

/// Create a copy of PlatformConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlatformConfigCopyWith<_PlatformConfig> get copyWith => __$PlatformConfigCopyWithImpl<_PlatformConfig>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PlatformConfigToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlatformConfig&&(identical(other.key, key) || other.key == key)&&(identical(other.value, value) || other.value == value)&&(identical(other.description, description) || other.description == description));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,key,value,description);

@override
String toString() {
  return 'PlatformConfig(key: $key, value: $value, description: $description)';
}


}

/// @nodoc
abstract mixin class _$PlatformConfigCopyWith<$Res> implements $PlatformConfigCopyWith<$Res> {
  factory _$PlatformConfigCopyWith(_PlatformConfig value, $Res Function(_PlatformConfig) _then) = __$PlatformConfigCopyWithImpl;
@override @useResult
$Res call({
 String key, String value, String? description
});




}
/// @nodoc
class __$PlatformConfigCopyWithImpl<$Res>
    implements _$PlatformConfigCopyWith<$Res> {
  __$PlatformConfigCopyWithImpl(this._self, this._then);

  final _PlatformConfig _self;
  final $Res Function(_PlatformConfig) _then;

/// Create a copy of PlatformConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? key = null,Object? value = null,Object? description = freezed,}) {
  return _then(_PlatformConfig(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
