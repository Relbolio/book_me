// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reservation_service.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

ReservationService _$ReservationServiceFromJson(Map<String, dynamic> json) {
  return _ReservationService.fromJson(json);
}

/// @nodoc
mixin _$ReservationService {
  String get reservationId => throw _privateConstructorUsedError;
  String get serviceId => throw _privateConstructorUsedError;

  /// Serializes this ReservationService to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ReservationService
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ReservationServiceCopyWith<ReservationService> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ReservationServiceCopyWith<$Res> {
  factory $ReservationServiceCopyWith(
    ReservationService value,
    $Res Function(ReservationService) then,
  ) = _$ReservationServiceCopyWithImpl<$Res, ReservationService>;
  @useResult
  $Res call({String reservationId, String serviceId});
}

/// @nodoc
class _$ReservationServiceCopyWithImpl<$Res, $Val extends ReservationService>
    implements $ReservationServiceCopyWith<$Res> {
  _$ReservationServiceCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ReservationService
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? reservationId = null, Object? serviceId = null}) {
    return _then(
      _value.copyWith(
            reservationId: null == reservationId
                ? _value.reservationId
                : reservationId // ignore: cast_nullable_to_non_nullable
                      as String,
            serviceId: null == serviceId
                ? _value.serviceId
                : serviceId // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ReservationServiceImplCopyWith<$Res>
    implements $ReservationServiceCopyWith<$Res> {
  factory _$$ReservationServiceImplCopyWith(
    _$ReservationServiceImpl value,
    $Res Function(_$ReservationServiceImpl) then,
  ) = __$$ReservationServiceImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String reservationId, String serviceId});
}

/// @nodoc
class __$$ReservationServiceImplCopyWithImpl<$Res>
    extends _$ReservationServiceCopyWithImpl<$Res, _$ReservationServiceImpl>
    implements _$$ReservationServiceImplCopyWith<$Res> {
  __$$ReservationServiceImplCopyWithImpl(
    _$ReservationServiceImpl _value,
    $Res Function(_$ReservationServiceImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ReservationService
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? reservationId = null, Object? serviceId = null}) {
    return _then(
      _$ReservationServiceImpl(
        reservationId: null == reservationId
            ? _value.reservationId
            : reservationId // ignore: cast_nullable_to_non_nullable
                  as String,
        serviceId: null == serviceId
            ? _value.serviceId
            : serviceId // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ReservationServiceImpl implements _ReservationService {
  const _$ReservationServiceImpl({
    required this.reservationId,
    required this.serviceId,
  });

  factory _$ReservationServiceImpl.fromJson(Map<String, dynamic> json) =>
      _$$ReservationServiceImplFromJson(json);

  @override
  final String reservationId;
  @override
  final String serviceId;

  @override
  String toString() {
    return 'ReservationService(reservationId: $reservationId, serviceId: $serviceId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReservationServiceImpl &&
            (identical(other.reservationId, reservationId) ||
                other.reservationId == reservationId) &&
            (identical(other.serviceId, serviceId) ||
                other.serviceId == serviceId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, reservationId, serviceId);

  /// Create a copy of ReservationService
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ReservationServiceImplCopyWith<_$ReservationServiceImpl> get copyWith =>
      __$$ReservationServiceImplCopyWithImpl<_$ReservationServiceImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ReservationServiceImplToJson(this);
  }
}

abstract class _ReservationService implements ReservationService {
  const factory _ReservationService({
    required final String reservationId,
    required final String serviceId,
  }) = _$ReservationServiceImpl;

  factory _ReservationService.fromJson(Map<String, dynamic> json) =
      _$ReservationServiceImpl.fromJson;

  @override
  String get reservationId;
  @override
  String get serviceId;

  /// Create a copy of ReservationService
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ReservationServiceImplCopyWith<_$ReservationServiceImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
