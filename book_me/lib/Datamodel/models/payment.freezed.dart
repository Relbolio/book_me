// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'payment.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

Payment _$PaymentFromJson(Map<String, dynamic> json) {
  return _Payment.fromJson(json);
}

/// @nodoc
mixin _$Payment {
  String get id => throw _privateConstructorUsedError;
  String get reservationId => throw _privateConstructorUsedError;
  String get reservantId => throw _privateConstructorUsedError;
  int get amount => throw _privateConstructorUsedError; // FCFA
  int get commissionAmount => throw _privateConstructorUsedError; // FCFA
  int get creatorNetAmount => throw _privateConstructorUsedError; // FCFA
  String get currency => throw _privateConstructorUsedError;
  PaymentMethod get paymentMethod => throw _privateConstructorUsedError;
  MobileMoneyOperator? get mobileMoneyOperator =>
      throw _privateConstructorUsedError;
  PaymentStatus get status => throw _privateConstructorUsedError;
  String? get pspReference => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  DateTime? get completedAt => throw _privateConstructorUsedError;
  int? get refundAmount => throw _privateConstructorUsedError;
  PaymentStatus? get refundStatus => throw _privateConstructorUsedError;
  DateTime? get refundedAt => throw _privateConstructorUsedError;

  /// Serializes this Payment to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Payment
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PaymentCopyWith<Payment> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PaymentCopyWith<$Res> {
  factory $PaymentCopyWith(Payment value, $Res Function(Payment) then) =
      _$PaymentCopyWithImpl<$Res, Payment>;
  @useResult
  $Res call({
    String id,
    String reservationId,
    String reservantId,
    int amount,
    int commissionAmount,
    int creatorNetAmount,
    String currency,
    PaymentMethod paymentMethod,
    MobileMoneyOperator? mobileMoneyOperator,
    PaymentStatus status,
    String? pspReference,
    DateTime createdAt,
    DateTime? completedAt,
    int? refundAmount,
    PaymentStatus? refundStatus,
    DateTime? refundedAt,
  });
}

/// @nodoc
class _$PaymentCopyWithImpl<$Res, $Val extends Payment>
    implements $PaymentCopyWith<$Res> {
  _$PaymentCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Payment
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? reservationId = null,
    Object? reservantId = null,
    Object? amount = null,
    Object? commissionAmount = null,
    Object? creatorNetAmount = null,
    Object? currency = null,
    Object? paymentMethod = null,
    Object? mobileMoneyOperator = freezed,
    Object? status = null,
    Object? pspReference = freezed,
    Object? createdAt = null,
    Object? completedAt = freezed,
    Object? refundAmount = freezed,
    Object? refundStatus = freezed,
    Object? refundedAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            reservationId: null == reservationId
                ? _value.reservationId
                : reservationId // ignore: cast_nullable_to_non_nullable
                      as String,
            reservantId: null == reservantId
                ? _value.reservantId
                : reservantId // ignore: cast_nullable_to_non_nullable
                      as String,
            amount: null == amount
                ? _value.amount
                : amount // ignore: cast_nullable_to_non_nullable
                      as int,
            commissionAmount: null == commissionAmount
                ? _value.commissionAmount
                : commissionAmount // ignore: cast_nullable_to_non_nullable
                      as int,
            creatorNetAmount: null == creatorNetAmount
                ? _value.creatorNetAmount
                : creatorNetAmount // ignore: cast_nullable_to_non_nullable
                      as int,
            currency: null == currency
                ? _value.currency
                : currency // ignore: cast_nullable_to_non_nullable
                      as String,
            paymentMethod: null == paymentMethod
                ? _value.paymentMethod
                : paymentMethod // ignore: cast_nullable_to_non_nullable
                      as PaymentMethod,
            mobileMoneyOperator: freezed == mobileMoneyOperator
                ? _value.mobileMoneyOperator
                : mobileMoneyOperator // ignore: cast_nullable_to_non_nullable
                      as MobileMoneyOperator?,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as PaymentStatus,
            pspReference: freezed == pspReference
                ? _value.pspReference
                : pspReference // ignore: cast_nullable_to_non_nullable
                      as String?,
            createdAt: null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            completedAt: freezed == completedAt
                ? _value.completedAt
                : completedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            refundAmount: freezed == refundAmount
                ? _value.refundAmount
                : refundAmount // ignore: cast_nullable_to_non_nullable
                      as int?,
            refundStatus: freezed == refundStatus
                ? _value.refundStatus
                : refundStatus // ignore: cast_nullable_to_non_nullable
                      as PaymentStatus?,
            refundedAt: freezed == refundedAt
                ? _value.refundedAt
                : refundedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PaymentImplCopyWith<$Res> implements $PaymentCopyWith<$Res> {
  factory _$$PaymentImplCopyWith(
    _$PaymentImpl value,
    $Res Function(_$PaymentImpl) then,
  ) = __$$PaymentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String reservationId,
    String reservantId,
    int amount,
    int commissionAmount,
    int creatorNetAmount,
    String currency,
    PaymentMethod paymentMethod,
    MobileMoneyOperator? mobileMoneyOperator,
    PaymentStatus status,
    String? pspReference,
    DateTime createdAt,
    DateTime? completedAt,
    int? refundAmount,
    PaymentStatus? refundStatus,
    DateTime? refundedAt,
  });
}

/// @nodoc
class __$$PaymentImplCopyWithImpl<$Res>
    extends _$PaymentCopyWithImpl<$Res, _$PaymentImpl>
    implements _$$PaymentImplCopyWith<$Res> {
  __$$PaymentImplCopyWithImpl(
    _$PaymentImpl _value,
    $Res Function(_$PaymentImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Payment
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? reservationId = null,
    Object? reservantId = null,
    Object? amount = null,
    Object? commissionAmount = null,
    Object? creatorNetAmount = null,
    Object? currency = null,
    Object? paymentMethod = null,
    Object? mobileMoneyOperator = freezed,
    Object? status = null,
    Object? pspReference = freezed,
    Object? createdAt = null,
    Object? completedAt = freezed,
    Object? refundAmount = freezed,
    Object? refundStatus = freezed,
    Object? refundedAt = freezed,
  }) {
    return _then(
      _$PaymentImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        reservationId: null == reservationId
            ? _value.reservationId
            : reservationId // ignore: cast_nullable_to_non_nullable
                  as String,
        reservantId: null == reservantId
            ? _value.reservantId
            : reservantId // ignore: cast_nullable_to_non_nullable
                  as String,
        amount: null == amount
            ? _value.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as int,
        commissionAmount: null == commissionAmount
            ? _value.commissionAmount
            : commissionAmount // ignore: cast_nullable_to_non_nullable
                  as int,
        creatorNetAmount: null == creatorNetAmount
            ? _value.creatorNetAmount
            : creatorNetAmount // ignore: cast_nullable_to_non_nullable
                  as int,
        currency: null == currency
            ? _value.currency
            : currency // ignore: cast_nullable_to_non_nullable
                  as String,
        paymentMethod: null == paymentMethod
            ? _value.paymentMethod
            : paymentMethod // ignore: cast_nullable_to_non_nullable
                  as PaymentMethod,
        mobileMoneyOperator: freezed == mobileMoneyOperator
            ? _value.mobileMoneyOperator
            : mobileMoneyOperator // ignore: cast_nullable_to_non_nullable
                  as MobileMoneyOperator?,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as PaymentStatus,
        pspReference: freezed == pspReference
            ? _value.pspReference
            : pspReference // ignore: cast_nullable_to_non_nullable
                  as String?,
        createdAt: null == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        completedAt: freezed == completedAt
            ? _value.completedAt
            : completedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        refundAmount: freezed == refundAmount
            ? _value.refundAmount
            : refundAmount // ignore: cast_nullable_to_non_nullable
                  as int?,
        refundStatus: freezed == refundStatus
            ? _value.refundStatus
            : refundStatus // ignore: cast_nullable_to_non_nullable
                  as PaymentStatus?,
        refundedAt: freezed == refundedAt
            ? _value.refundedAt
            : refundedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PaymentImpl implements _Payment {
  const _$PaymentImpl({
    required this.id,
    required this.reservationId,
    required this.reservantId,
    required this.amount,
    required this.commissionAmount,
    required this.creatorNetAmount,
    this.currency = 'FCFA',
    required this.paymentMethod,
    this.mobileMoneyOperator,
    required this.status,
    this.pspReference,
    required this.createdAt,
    this.completedAt,
    this.refundAmount,
    this.refundStatus,
    this.refundedAt,
  });

  factory _$PaymentImpl.fromJson(Map<String, dynamic> json) =>
      _$$PaymentImplFromJson(json);

  @override
  final String id;
  @override
  final String reservationId;
  @override
  final String reservantId;
  @override
  final int amount;
  // FCFA
  @override
  final int commissionAmount;
  // FCFA
  @override
  final int creatorNetAmount;
  // FCFA
  @override
  @JsonKey()
  final String currency;
  @override
  final PaymentMethod paymentMethod;
  @override
  final MobileMoneyOperator? mobileMoneyOperator;
  @override
  final PaymentStatus status;
  @override
  final String? pspReference;
  @override
  final DateTime createdAt;
  @override
  final DateTime? completedAt;
  @override
  final int? refundAmount;
  @override
  final PaymentStatus? refundStatus;
  @override
  final DateTime? refundedAt;

  @override
  String toString() {
    return 'Payment(id: $id, reservationId: $reservationId, reservantId: $reservantId, amount: $amount, commissionAmount: $commissionAmount, creatorNetAmount: $creatorNetAmount, currency: $currency, paymentMethod: $paymentMethod, mobileMoneyOperator: $mobileMoneyOperator, status: $status, pspReference: $pspReference, createdAt: $createdAt, completedAt: $completedAt, refundAmount: $refundAmount, refundStatus: $refundStatus, refundedAt: $refundedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PaymentImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.reservationId, reservationId) ||
                other.reservationId == reservationId) &&
            (identical(other.reservantId, reservantId) ||
                other.reservantId == reservantId) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.commissionAmount, commissionAmount) ||
                other.commissionAmount == commissionAmount) &&
            (identical(other.creatorNetAmount, creatorNetAmount) ||
                other.creatorNetAmount == creatorNetAmount) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.paymentMethod, paymentMethod) ||
                other.paymentMethod == paymentMethod) &&
            (identical(other.mobileMoneyOperator, mobileMoneyOperator) ||
                other.mobileMoneyOperator == mobileMoneyOperator) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.pspReference, pspReference) ||
                other.pspReference == pspReference) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.completedAt, completedAt) ||
                other.completedAt == completedAt) &&
            (identical(other.refundAmount, refundAmount) ||
                other.refundAmount == refundAmount) &&
            (identical(other.refundStatus, refundStatus) ||
                other.refundStatus == refundStatus) &&
            (identical(other.refundedAt, refundedAt) ||
                other.refundedAt == refundedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    reservationId,
    reservantId,
    amount,
    commissionAmount,
    creatorNetAmount,
    currency,
    paymentMethod,
    mobileMoneyOperator,
    status,
    pspReference,
    createdAt,
    completedAt,
    refundAmount,
    refundStatus,
    refundedAt,
  );

  /// Create a copy of Payment
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PaymentImplCopyWith<_$PaymentImpl> get copyWith =>
      __$$PaymentImplCopyWithImpl<_$PaymentImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PaymentImplToJson(this);
  }
}

abstract class _Payment implements Payment {
  const factory _Payment({
    required final String id,
    required final String reservationId,
    required final String reservantId,
    required final int amount,
    required final int commissionAmount,
    required final int creatorNetAmount,
    final String currency,
    required final PaymentMethod paymentMethod,
    final MobileMoneyOperator? mobileMoneyOperator,
    required final PaymentStatus status,
    final String? pspReference,
    required final DateTime createdAt,
    final DateTime? completedAt,
    final int? refundAmount,
    final PaymentStatus? refundStatus,
    final DateTime? refundedAt,
  }) = _$PaymentImpl;

  factory _Payment.fromJson(Map<String, dynamic> json) = _$PaymentImpl.fromJson;

  @override
  String get id;
  @override
  String get reservationId;
  @override
  String get reservantId;
  @override
  int get amount; // FCFA
  @override
  int get commissionAmount; // FCFA
  @override
  int get creatorNetAmount; // FCFA
  @override
  String get currency;
  @override
  PaymentMethod get paymentMethod;
  @override
  MobileMoneyOperator? get mobileMoneyOperator;
  @override
  PaymentStatus get status;
  @override
  String? get pspReference;
  @override
  DateTime get createdAt;
  @override
  DateTime? get completedAt;
  @override
  int? get refundAmount;
  @override
  PaymentStatus? get refundStatus;
  @override
  DateTime? get refundedAt;

  /// Create a copy of Payment
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PaymentImplCopyWith<_$PaymentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
