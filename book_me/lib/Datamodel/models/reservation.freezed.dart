// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reservation.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

Reservation _$ReservationFromJson(Map<String, dynamic> json) {
  return _Reservation.fromJson(json);
}

/// @nodoc
mixin _$Reservation {
  String get id => throw _privateConstructorUsedError;
  String get reference =>
      throw _privateConstructorUsedError; // "BM-YYYYMMDD-XXXXX"
  String get sessionId => throw _privateConstructorUsedError;
  String get reservantId => throw _privateConstructorUsedError;
  String get creatorId => throw _privateConstructorUsedError;
  String get slotId => throw _privateConstructorUsedError;
  ReservationStatus get status => throw _privateConstructorUsedError;
  int get totalAmount => throw _privateConstructorUsedError; // FCFA
  int get commissionAmount => throw _privateConstructorUsedError; // FCFA
  int get creatorNetAmount => throw _privateConstructorUsedError; // FCFA
  ConfirmationMode get confirmationMode => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;
  DateTime? get cancellationDeadline => throw _privateConstructorUsedError;
  CancelledBy? get cancelledBy => throw _privateConstructorUsedError;
  String? get cancellationReason => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  DateTime? get confirmedAt => throw _privateConstructorUsedError;
  DateTime? get cancelledAt => throw _privateConstructorUsedError;
  DateTime? get completedAt => throw _privateConstructorUsedError;

  /// Serializes this Reservation to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Reservation
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ReservationCopyWith<Reservation> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ReservationCopyWith<$Res> {
  factory $ReservationCopyWith(
    Reservation value,
    $Res Function(Reservation) then,
  ) = _$ReservationCopyWithImpl<$Res, Reservation>;
  @useResult
  $Res call({
    String id,
    String reference,
    String sessionId,
    String reservantId,
    String creatorId,
    String slotId,
    ReservationStatus status,
    int totalAmount,
    int commissionAmount,
    int creatorNetAmount,
    ConfirmationMode confirmationMode,
    String? notes,
    DateTime? cancellationDeadline,
    CancelledBy? cancelledBy,
    String? cancellationReason,
    DateTime createdAt,
    DateTime? confirmedAt,
    DateTime? cancelledAt,
    DateTime? completedAt,
  });
}

/// @nodoc
class _$ReservationCopyWithImpl<$Res, $Val extends Reservation>
    implements $ReservationCopyWith<$Res> {
  _$ReservationCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Reservation
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? reference = null,
    Object? sessionId = null,
    Object? reservantId = null,
    Object? creatorId = null,
    Object? slotId = null,
    Object? status = null,
    Object? totalAmount = null,
    Object? commissionAmount = null,
    Object? creatorNetAmount = null,
    Object? confirmationMode = null,
    Object? notes = freezed,
    Object? cancellationDeadline = freezed,
    Object? cancelledBy = freezed,
    Object? cancellationReason = freezed,
    Object? createdAt = null,
    Object? confirmedAt = freezed,
    Object? cancelledAt = freezed,
    Object? completedAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            reference: null == reference
                ? _value.reference
                : reference // ignore: cast_nullable_to_non_nullable
                      as String,
            sessionId: null == sessionId
                ? _value.sessionId
                : sessionId // ignore: cast_nullable_to_non_nullable
                      as String,
            reservantId: null == reservantId
                ? _value.reservantId
                : reservantId // ignore: cast_nullable_to_non_nullable
                      as String,
            creatorId: null == creatorId
                ? _value.creatorId
                : creatorId // ignore: cast_nullable_to_non_nullable
                      as String,
            slotId: null == slotId
                ? _value.slotId
                : slotId // ignore: cast_nullable_to_non_nullable
                      as String,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as ReservationStatus,
            totalAmount: null == totalAmount
                ? _value.totalAmount
                : totalAmount // ignore: cast_nullable_to_non_nullable
                      as int,
            commissionAmount: null == commissionAmount
                ? _value.commissionAmount
                : commissionAmount // ignore: cast_nullable_to_non_nullable
                      as int,
            creatorNetAmount: null == creatorNetAmount
                ? _value.creatorNetAmount
                : creatorNetAmount // ignore: cast_nullable_to_non_nullable
                      as int,
            confirmationMode: null == confirmationMode
                ? _value.confirmationMode
                : confirmationMode // ignore: cast_nullable_to_non_nullable
                      as ConfirmationMode,
            notes: freezed == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String?,
            cancellationDeadline: freezed == cancellationDeadline
                ? _value.cancellationDeadline
                : cancellationDeadline // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            cancelledBy: freezed == cancelledBy
                ? _value.cancelledBy
                : cancelledBy // ignore: cast_nullable_to_non_nullable
                      as CancelledBy?,
            cancellationReason: freezed == cancellationReason
                ? _value.cancellationReason
                : cancellationReason // ignore: cast_nullable_to_non_nullable
                      as String?,
            createdAt: null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            confirmedAt: freezed == confirmedAt
                ? _value.confirmedAt
                : confirmedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            cancelledAt: freezed == cancelledAt
                ? _value.cancelledAt
                : cancelledAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            completedAt: freezed == completedAt
                ? _value.completedAt
                : completedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ReservationImplCopyWith<$Res>
    implements $ReservationCopyWith<$Res> {
  factory _$$ReservationImplCopyWith(
    _$ReservationImpl value,
    $Res Function(_$ReservationImpl) then,
  ) = __$$ReservationImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String reference,
    String sessionId,
    String reservantId,
    String creatorId,
    String slotId,
    ReservationStatus status,
    int totalAmount,
    int commissionAmount,
    int creatorNetAmount,
    ConfirmationMode confirmationMode,
    String? notes,
    DateTime? cancellationDeadline,
    CancelledBy? cancelledBy,
    String? cancellationReason,
    DateTime createdAt,
    DateTime? confirmedAt,
    DateTime? cancelledAt,
    DateTime? completedAt,
  });
}

/// @nodoc
class __$$ReservationImplCopyWithImpl<$Res>
    extends _$ReservationCopyWithImpl<$Res, _$ReservationImpl>
    implements _$$ReservationImplCopyWith<$Res> {
  __$$ReservationImplCopyWithImpl(
    _$ReservationImpl _value,
    $Res Function(_$ReservationImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Reservation
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? reference = null,
    Object? sessionId = null,
    Object? reservantId = null,
    Object? creatorId = null,
    Object? slotId = null,
    Object? status = null,
    Object? totalAmount = null,
    Object? commissionAmount = null,
    Object? creatorNetAmount = null,
    Object? confirmationMode = null,
    Object? notes = freezed,
    Object? cancellationDeadline = freezed,
    Object? cancelledBy = freezed,
    Object? cancellationReason = freezed,
    Object? createdAt = null,
    Object? confirmedAt = freezed,
    Object? cancelledAt = freezed,
    Object? completedAt = freezed,
  }) {
    return _then(
      _$ReservationImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        reference: null == reference
            ? _value.reference
            : reference // ignore: cast_nullable_to_non_nullable
                  as String,
        sessionId: null == sessionId
            ? _value.sessionId
            : sessionId // ignore: cast_nullable_to_non_nullable
                  as String,
        reservantId: null == reservantId
            ? _value.reservantId
            : reservantId // ignore: cast_nullable_to_non_nullable
                  as String,
        creatorId: null == creatorId
            ? _value.creatorId
            : creatorId // ignore: cast_nullable_to_non_nullable
                  as String,
        slotId: null == slotId
            ? _value.slotId
            : slotId // ignore: cast_nullable_to_non_nullable
                  as String,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as ReservationStatus,
        totalAmount: null == totalAmount
            ? _value.totalAmount
            : totalAmount // ignore: cast_nullable_to_non_nullable
                  as int,
        commissionAmount: null == commissionAmount
            ? _value.commissionAmount
            : commissionAmount // ignore: cast_nullable_to_non_nullable
                  as int,
        creatorNetAmount: null == creatorNetAmount
            ? _value.creatorNetAmount
            : creatorNetAmount // ignore: cast_nullable_to_non_nullable
                  as int,
        confirmationMode: null == confirmationMode
            ? _value.confirmationMode
            : confirmationMode // ignore: cast_nullable_to_non_nullable
                  as ConfirmationMode,
        notes: freezed == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
        cancellationDeadline: freezed == cancellationDeadline
            ? _value.cancellationDeadline
            : cancellationDeadline // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        cancelledBy: freezed == cancelledBy
            ? _value.cancelledBy
            : cancelledBy // ignore: cast_nullable_to_non_nullable
                  as CancelledBy?,
        cancellationReason: freezed == cancellationReason
            ? _value.cancellationReason
            : cancellationReason // ignore: cast_nullable_to_non_nullable
                  as String?,
        createdAt: null == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        confirmedAt: freezed == confirmedAt
            ? _value.confirmedAt
            : confirmedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        cancelledAt: freezed == cancelledAt
            ? _value.cancelledAt
            : cancelledAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        completedAt: freezed == completedAt
            ? _value.completedAt
            : completedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ReservationImpl implements _Reservation {
  const _$ReservationImpl({
    required this.id,
    required this.reference,
    required this.sessionId,
    required this.reservantId,
    required this.creatorId,
    required this.slotId,
    required this.status,
    required this.totalAmount,
    required this.commissionAmount,
    required this.creatorNetAmount,
    required this.confirmationMode,
    this.notes,
    this.cancellationDeadline,
    this.cancelledBy,
    this.cancellationReason,
    required this.createdAt,
    this.confirmedAt,
    this.cancelledAt,
    this.completedAt,
  });

  factory _$ReservationImpl.fromJson(Map<String, dynamic> json) =>
      _$$ReservationImplFromJson(json);

  @override
  final String id;
  @override
  final String reference;
  // "BM-YYYYMMDD-XXXXX"
  @override
  final String sessionId;
  @override
  final String reservantId;
  @override
  final String creatorId;
  @override
  final String slotId;
  @override
  final ReservationStatus status;
  @override
  final int totalAmount;
  // FCFA
  @override
  final int commissionAmount;
  // FCFA
  @override
  final int creatorNetAmount;
  // FCFA
  @override
  final ConfirmationMode confirmationMode;
  @override
  final String? notes;
  @override
  final DateTime? cancellationDeadline;
  @override
  final CancelledBy? cancelledBy;
  @override
  final String? cancellationReason;
  @override
  final DateTime createdAt;
  @override
  final DateTime? confirmedAt;
  @override
  final DateTime? cancelledAt;
  @override
  final DateTime? completedAt;

  @override
  String toString() {
    return 'Reservation(id: $id, reference: $reference, sessionId: $sessionId, reservantId: $reservantId, creatorId: $creatorId, slotId: $slotId, status: $status, totalAmount: $totalAmount, commissionAmount: $commissionAmount, creatorNetAmount: $creatorNetAmount, confirmationMode: $confirmationMode, notes: $notes, cancellationDeadline: $cancellationDeadline, cancelledBy: $cancelledBy, cancellationReason: $cancellationReason, createdAt: $createdAt, confirmedAt: $confirmedAt, cancelledAt: $cancelledAt, completedAt: $completedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReservationImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.reference, reference) ||
                other.reference == reference) &&
            (identical(other.sessionId, sessionId) ||
                other.sessionId == sessionId) &&
            (identical(other.reservantId, reservantId) ||
                other.reservantId == reservantId) &&
            (identical(other.creatorId, creatorId) ||
                other.creatorId == creatorId) &&
            (identical(other.slotId, slotId) || other.slotId == slotId) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.totalAmount, totalAmount) ||
                other.totalAmount == totalAmount) &&
            (identical(other.commissionAmount, commissionAmount) ||
                other.commissionAmount == commissionAmount) &&
            (identical(other.creatorNetAmount, creatorNetAmount) ||
                other.creatorNetAmount == creatorNetAmount) &&
            (identical(other.confirmationMode, confirmationMode) ||
                other.confirmationMode == confirmationMode) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.cancellationDeadline, cancellationDeadline) ||
                other.cancellationDeadline == cancellationDeadline) &&
            (identical(other.cancelledBy, cancelledBy) ||
                other.cancelledBy == cancelledBy) &&
            (identical(other.cancellationReason, cancellationReason) ||
                other.cancellationReason == cancellationReason) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.confirmedAt, confirmedAt) ||
                other.confirmedAt == confirmedAt) &&
            (identical(other.cancelledAt, cancelledAt) ||
                other.cancelledAt == cancelledAt) &&
            (identical(other.completedAt, completedAt) ||
                other.completedAt == completedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    id,
    reference,
    sessionId,
    reservantId,
    creatorId,
    slotId,
    status,
    totalAmount,
    commissionAmount,
    creatorNetAmount,
    confirmationMode,
    notes,
    cancellationDeadline,
    cancelledBy,
    cancellationReason,
    createdAt,
    confirmedAt,
    cancelledAt,
    completedAt,
  ]);

  /// Create a copy of Reservation
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ReservationImplCopyWith<_$ReservationImpl> get copyWith =>
      __$$ReservationImplCopyWithImpl<_$ReservationImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ReservationImplToJson(this);
  }
}

abstract class _Reservation implements Reservation {
  const factory _Reservation({
    required final String id,
    required final String reference,
    required final String sessionId,
    required final String reservantId,
    required final String creatorId,
    required final String slotId,
    required final ReservationStatus status,
    required final int totalAmount,
    required final int commissionAmount,
    required final int creatorNetAmount,
    required final ConfirmationMode confirmationMode,
    final String? notes,
    final DateTime? cancellationDeadline,
    final CancelledBy? cancelledBy,
    final String? cancellationReason,
    required final DateTime createdAt,
    final DateTime? confirmedAt,
    final DateTime? cancelledAt,
    final DateTime? completedAt,
  }) = _$ReservationImpl;

  factory _Reservation.fromJson(Map<String, dynamic> json) =
      _$ReservationImpl.fromJson;

  @override
  String get id;
  @override
  String get reference; // "BM-YYYYMMDD-XXXXX"
  @override
  String get sessionId;
  @override
  String get reservantId;
  @override
  String get creatorId;
  @override
  String get slotId;
  @override
  ReservationStatus get status;
  @override
  int get totalAmount; // FCFA
  @override
  int get commissionAmount; // FCFA
  @override
  int get creatorNetAmount; // FCFA
  @override
  ConfirmationMode get confirmationMode;
  @override
  String? get notes;
  @override
  DateTime? get cancellationDeadline;
  @override
  CancelledBy? get cancelledBy;
  @override
  String? get cancellationReason;
  @override
  DateTime get createdAt;
  @override
  DateTime? get confirmedAt;
  @override
  DateTime? get cancelledAt;
  @override
  DateTime? get completedAt;

  /// Create a copy of Reservation
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ReservationImplCopyWith<_$ReservationImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
