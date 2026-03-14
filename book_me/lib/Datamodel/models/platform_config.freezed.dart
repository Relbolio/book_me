// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'platform_config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

PlatformConfig _$PlatformConfigFromJson(Map<String, dynamic> json) {
  return _PlatformConfig.fromJson(json);
}

/// @nodoc
mixin _$PlatformConfig {
  String get key => throw _privateConstructorUsedError; // PK
  String get value => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;

  /// Serializes this PlatformConfig to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PlatformConfig
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PlatformConfigCopyWith<PlatformConfig> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PlatformConfigCopyWith<$Res> {
  factory $PlatformConfigCopyWith(
    PlatformConfig value,
    $Res Function(PlatformConfig) then,
  ) = _$PlatformConfigCopyWithImpl<$Res, PlatformConfig>;
  @useResult
  $Res call({String key, String value, String? description});
}

/// @nodoc
class _$PlatformConfigCopyWithImpl<$Res, $Val extends PlatformConfig>
    implements $PlatformConfigCopyWith<$Res> {
  _$PlatformConfigCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PlatformConfig
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? key = null,
    Object? value = null,
    Object? description = freezed,
  }) {
    return _then(
      _value.copyWith(
            key: null == key
                ? _value.key
                : key // ignore: cast_nullable_to_non_nullable
                      as String,
            value: null == value
                ? _value.value
                : value // ignore: cast_nullable_to_non_nullable
                      as String,
            description: freezed == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PlatformConfigImplCopyWith<$Res>
    implements $PlatformConfigCopyWith<$Res> {
  factory _$$PlatformConfigImplCopyWith(
    _$PlatformConfigImpl value,
    $Res Function(_$PlatformConfigImpl) then,
  ) = __$$PlatformConfigImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String key, String value, String? description});
}

/// @nodoc
class __$$PlatformConfigImplCopyWithImpl<$Res>
    extends _$PlatformConfigCopyWithImpl<$Res, _$PlatformConfigImpl>
    implements _$$PlatformConfigImplCopyWith<$Res> {
  __$$PlatformConfigImplCopyWithImpl(
    _$PlatformConfigImpl _value,
    $Res Function(_$PlatformConfigImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PlatformConfig
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? key = null,
    Object? value = null,
    Object? description = freezed,
  }) {
    return _then(
      _$PlatformConfigImpl(
        key: null == key
            ? _value.key
            : key // ignore: cast_nullable_to_non_nullable
                  as String,
        value: null == value
            ? _value.value
            : value // ignore: cast_nullable_to_non_nullable
                  as String,
        description: freezed == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PlatformConfigImpl implements _PlatformConfig {
  const _$PlatformConfigImpl({
    required this.key,
    required this.value,
    this.description,
  });

  factory _$PlatformConfigImpl.fromJson(Map<String, dynamic> json) =>
      _$$PlatformConfigImplFromJson(json);

  @override
  final String key;
  // PK
  @override
  final String value;
  @override
  final String? description;

  @override
  String toString() {
    return 'PlatformConfig(key: $key, value: $value, description: $description)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PlatformConfigImpl &&
            (identical(other.key, key) || other.key == key) &&
            (identical(other.value, value) || other.value == value) &&
            (identical(other.description, description) ||
                other.description == description));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, key, value, description);

  /// Create a copy of PlatformConfig
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PlatformConfigImplCopyWith<_$PlatformConfigImpl> get copyWith =>
      __$$PlatformConfigImplCopyWithImpl<_$PlatformConfigImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$PlatformConfigImplToJson(this);
  }
}

abstract class _PlatformConfig implements PlatformConfig {
  const factory _PlatformConfig({
    required final String key,
    required final String value,
    final String? description,
  }) = _$PlatformConfigImpl;

  factory _PlatformConfig.fromJson(Map<String, dynamic> json) =
      _$PlatformConfigImpl.fromJson;

  @override
  String get key; // PK
  @override
  String get value;
  @override
  String? get description;

  /// Create a copy of PlatformConfig
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PlatformConfigImplCopyWith<_$PlatformConfigImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
