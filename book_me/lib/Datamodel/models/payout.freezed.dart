// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'payout.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

Payout _$PayoutFromJson(Map<String, dynamic> json) {
  return _Payout.fromJson(json);
}

/// @nodoc
mixin _$Payout {
  String get id => throw _privateConstructorUsedError;
  String get creatorId => throw _privateConstructorUsedError;
  int get amount => throw _privateConstructorUsedError; // FCFA
  int get feeAmount => throw _privateConstructorUsedError; // FCFA
  int get netAmount => throw _privateConstructorUsedError; // FCFA
  PayoutMethod get method => throw _privateConstructorUsedError;
  String get destination =>
      throw _privateConstructorUsedError; // telephone ou IBAN
  PayoutStatus get status => throw _privateConstructorUsedError;
  DateTime get requestedAt => throw _privateConstructorUsedError;
  DateTime? get completedAt => throw _privateConstructorUsedError;
  String? get failureReason => throw _privateConstructorUsedError;

  /// Serializes this Payout to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Payout
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PayoutCopyWith<Payout> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PayoutCopyWith<$Res> {
  factory $PayoutCopyWith(Payout value, $Res Function(Payout) then) =
      _$PayoutCopyWithImpl<$Res, Payout>;
  @useResult
  $Res call({
    String id,
    String creatorId,
    int amount,
    int feeAmount,
    int netAmount,
    PayoutMethod method,
    String destination,
    PayoutStatus status,
    DateTime requestedAt,
    DateTime? completedAt,
    String? failureReason,
  });
}

/// @nodoc
class _$PayoutCopyWithImpl<$Res, $Val extends Payout>
    implements $PayoutCopyWith<$Res> {
  _$PayoutCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Payout
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? creatorId = null,
    Object? amount = null,
    Object? feeAmount = null,
    Object? netAmount = null,
    Object? method = null,
    Object? destination = null,
    Object? status = null,
    Object? requestedAt = null,
    Object? completedAt = freezed,
    Object? failureReason = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            creatorId: null == creatorId
                ? _value.creatorId
                : creatorId // ignore: cast_nullable_to_non_nullable
                      as String,
            amount: null == amount
                ? _value.amount
                : amount // ignore: cast_nullable_to_non_nullable
                      as int,
            feeAmount: null == feeAmount
                ? _value.feeAmount
                : feeAmount // ignore: cast_nullable_to_non_nullable
                      as int,
            netAmount: null == netAmount
                ? _value.netAmount
                : netAmount // ignore: cast_nullable_to_non_nullable
                      as int,
            method: null == method
                ? _value.method
                : method // ignore: cast_nullable_to_non_nullable
                      as PayoutMethod,
            destination: null == destination
                ? _value.destination
                : destination // ignore: cast_nullable_to_non_nullable
                      as String,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as PayoutStatus,
            requestedAt: null == requestedAt
                ? _value.requestedAt
                : requestedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            completedAt: freezed == completedAt
                ? _value.completedAt
                : completedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            failureReason: freezed == failureReason
                ? _value.failureReason
                : failureReason // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PayoutImplCopyWith<$Res> implements $PayoutCopyWith<$Res> {
  factory _$$PayoutImplCopyWith(
    _$PayoutImpl value,
    $Res Function(_$PayoutImpl) then,
  ) = __$$PayoutImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String creatorId,
    int amount,
    int feeAmount,
    int netAmount,
    PayoutMethod method,
    String destination,
    PayoutStatus status,
    DateTime requestedAt,
    DateTime? completedAt,
    String? failureReason,
  });
}

/// @nodoc
class __$$PayoutImplCopyWithImpl<$Res>
    extends _$PayoutCopyWithImpl<$Res, _$PayoutImpl>
    implements _$$PayoutImplCopyWith<$Res> {
  __$$PayoutImplCopyWithImpl(
    _$PayoutImpl _value,
    $Res Function(_$PayoutImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Payout
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? creatorId = null,
    Object? amount = null,
    Object? feeAmount = null,
    Object? netAmount = null,
    Object? method = null,
    Object? destination = null,
    Object? status = null,
    Object? requestedAt = null,
    Object? completedAt = freezed,
    Object? failureReason = freezed,
  }) {
    return _then(
      _$PayoutImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        creatorId: null == creatorId
            ? _value.creatorId
            : creatorId // ignore: cast_nullable_to_non_nullable
                  as String,
        amount: null == amount
            ? _value.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as int,
        feeAmount: null == feeAmount
            ? _value.feeAmount
            : feeAmount // ignore: cast_nullable_to_non_nullable
                  as int,
        netAmount: null == netAmount
            ? _value.netAmount
            : netAmount // ignore: cast_nullable_to_non_nullable
                  as int,
        method: null == method
            ? _value.method
            : method // ignore: cast_nullable_to_non_nullable
                  as PayoutMethod,
        destination: null == destination
            ? _value.destination
            : destination // ignore: cast_nullable_to_non_nullable
                  as String,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as PayoutStatus,
        requestedAt: null == requestedAt
            ? _value.requestedAt
            : requestedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        completedAt: freezed == completedAt
            ? _value.completedAt
            : completedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        failureReason: freezed == failureReason
            ? _value.failureReason
            : failureReason // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PayoutImpl implements _Payout {
  const _$PayoutImpl({
    required this.id,
    required this.creatorId,
    required this.amount,
    required this.feeAmount,
    required this.netAmount,
    required this.method,
    required this.destination,
    required this.status,
    required this.requestedAt,
    this.completedAt,
    this.failureReason,
  });

  factory _$PayoutImpl.fromJson(Map<String, dynamic> json) =>
      _$$PayoutImplFromJson(json);

  @override
  final String id;
  @override
  final String creatorId;
  @override
  final int amount;
  // FCFA
  @override
  final int feeAmount;
  // FCFA
  @override
  final int netAmount;
  // FCFA
  @override
  final PayoutMethod method;
  @override
  final String destination;
  // telephone ou IBAN
  @override
  final PayoutStatus status;
  @override
  final DateTime requestedAt;
  @override
  final DateTime? completedAt;
  @override
  final String? failureReason;

  @override
  String toString() {
    return 'Payout(id: $id, creatorId: $creatorId, amount: $amount, feeAmount: $feeAmount, netAmount: $netAmount, method: $method, destination: $destination, status: $status, requestedAt: $requestedAt, completedAt: $completedAt, failureReason: $failureReason)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PayoutImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.creatorId, creatorId) ||
                other.creatorId == creatorId) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.feeAmount, feeAmount) ||
                other.feeAmount == feeAmount) &&
            (identical(other.netAmount, netAmount) ||
                other.netAmount == netAmount) &&
            (identical(other.method, method) || other.method == method) &&
            (identical(other.destination, destination) ||
                other.destination == destination) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.requestedAt, requestedAt) ||
                other.requestedAt == requestedAt) &&
            (identical(other.completedAt, completedAt) ||
                other.completedAt == completedAt) &&
            (identical(other.failureReason, failureReason) ||
                other.failureReason == failureReason));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    creatorId,
    amount,
    feeAmount,
    netAmount,
    method,
    destination,
    status,
    requestedAt,
    completedAt,
    failureReason,
  );

  /// Create a copy of Payout
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PayoutImplCopyWith<_$PayoutImpl> get copyWith =>
      __$$PayoutImplCopyWithImpl<_$PayoutImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PayoutImplToJson(this);
  }
}

abstract class _Payout implements Payout {
  const factory _Payout({
    required final String id,
    required final String creatorId,
    required final int amount,
    required final int feeAmount,
    required final int netAmount,
    required final PayoutMethod method,
    required final String destination,
    required final PayoutStatus status,
    required final DateTime requestedAt,
    final DateTime? completedAt,
    final String? failureReason,
  }) = _$PayoutImpl;

  factory _Payout.fromJson(Map<String, dynamic> json) = _$PayoutImpl.fromJson;

  @override
  String get id;
  @override
  String get creatorId;
  @override
  int get amount; // FCFA
  @override
  int get feeAmount; // FCFA
  @override
  int get netAmount; // FCFA
  @override
  PayoutMethod get method;
  @override
  String get destination; // telephone ou IBAN
  @override
  PayoutStatus get status;
  @override
  DateTime get requestedAt;
  @override
  DateTime? get completedAt;
  @override
  String? get failureReason;

  /// Create a copy of Payout
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PayoutImplCopyWith<_$PayoutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
