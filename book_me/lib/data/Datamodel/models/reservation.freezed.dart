// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reservation.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Reservation {

 String get id; String get reference;// "BM-YYYYMMDD-XXXXX"
 String get sessionId; String get reservantId; String get creatorId; String get slotId; ReservationStatus get status; int get totalAmount;// FCFA
 int get commissionAmount;// FCFA
 int get creatorNetAmount;// FCFA
 ConfirmationMode get confirmationMode; String? get notes; DateTime? get cancellationDeadline; CancelledBy? get cancelledBy; String? get cancellationReason; DateTime get createdAt; DateTime? get confirmedAt; DateTime? get cancelledAt; DateTime? get completedAt;
/// Create a copy of Reservation
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReservationCopyWith<Reservation> get copyWith => _$ReservationCopyWithImpl<Reservation>(this as Reservation, _$identity);

  /// Serializes this Reservation to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Reservation&&(identical(other.id, id) || other.id == id)&&(identical(other.reference, reference) || other.reference == reference)&&(identical(other.sessionId, sessionId) || other.sessionId == sessionId)&&(identical(other.reservantId, reservantId) || other.reservantId == reservantId)&&(identical(other.creatorId, creatorId) || other.creatorId == creatorId)&&(identical(other.slotId, slotId) || other.slotId == slotId)&&(identical(other.status, status) || other.status == status)&&(identical(other.totalAmount, totalAmount) || other.totalAmount == totalAmount)&&(identical(other.commissionAmount, commissionAmount) || other.commissionAmount == commissionAmount)&&(identical(other.creatorNetAmount, creatorNetAmount) || other.creatorNetAmount == creatorNetAmount)&&(identical(other.confirmationMode, confirmationMode) || other.confirmationMode == confirmationMode)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.cancellationDeadline, cancellationDeadline) || other.cancellationDeadline == cancellationDeadline)&&(identical(other.cancelledBy, cancelledBy) || other.cancelledBy == cancelledBy)&&(identical(other.cancellationReason, cancellationReason) || other.cancellationReason == cancellationReason)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.confirmedAt, confirmedAt) || other.confirmedAt == confirmedAt)&&(identical(other.cancelledAt, cancelledAt) || other.cancelledAt == cancelledAt)&&(identical(other.completedAt, completedAt) || other.completedAt == completedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,reference,sessionId,reservantId,creatorId,slotId,status,totalAmount,commissionAmount,creatorNetAmount,confirmationMode,notes,cancellationDeadline,cancelledBy,cancellationReason,createdAt,confirmedAt,cancelledAt,completedAt]);

@override
String toString() {
  return 'Reservation(id: $id, reference: $reference, sessionId: $sessionId, reservantId: $reservantId, creatorId: $creatorId, slotId: $slotId, status: $status, totalAmount: $totalAmount, commissionAmount: $commissionAmount, creatorNetAmount: $creatorNetAmount, confirmationMode: $confirmationMode, notes: $notes, cancellationDeadline: $cancellationDeadline, cancelledBy: $cancelledBy, cancellationReason: $cancellationReason, createdAt: $createdAt, confirmedAt: $confirmedAt, cancelledAt: $cancelledAt, completedAt: $completedAt)';
}


}

/// @nodoc
abstract mixin class $ReservationCopyWith<$Res>  {
  factory $ReservationCopyWith(Reservation value, $Res Function(Reservation) _then) = _$ReservationCopyWithImpl;
@useResult
$Res call({
 String id, String reference, String sessionId, String reservantId, String creatorId, String slotId, ReservationStatus status, int totalAmount, int commissionAmount, int creatorNetAmount, ConfirmationMode confirmationMode, String? notes, DateTime? cancellationDeadline, CancelledBy? cancelledBy, String? cancellationReason, DateTime createdAt, DateTime? confirmedAt, DateTime? cancelledAt, DateTime? completedAt
});




}
/// @nodoc
class _$ReservationCopyWithImpl<$Res>
    implements $ReservationCopyWith<$Res> {
  _$ReservationCopyWithImpl(this._self, this._then);

  final Reservation _self;
  final $Res Function(Reservation) _then;

/// Create a copy of Reservation
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? reference = null,Object? sessionId = null,Object? reservantId = null,Object? creatorId = null,Object? slotId = null,Object? status = null,Object? totalAmount = null,Object? commissionAmount = null,Object? creatorNetAmount = null,Object? confirmationMode = null,Object? notes = freezed,Object? cancellationDeadline = freezed,Object? cancelledBy = freezed,Object? cancellationReason = freezed,Object? createdAt = null,Object? confirmedAt = freezed,Object? cancelledAt = freezed,Object? completedAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,reference: null == reference ? _self.reference : reference // ignore: cast_nullable_to_non_nullable
as String,sessionId: null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String,reservantId: null == reservantId ? _self.reservantId : reservantId // ignore: cast_nullable_to_non_nullable
as String,creatorId: null == creatorId ? _self.creatorId : creatorId // ignore: cast_nullable_to_non_nullable
as String,slotId: null == slotId ? _self.slotId : slotId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ReservationStatus,totalAmount: null == totalAmount ? _self.totalAmount : totalAmount // ignore: cast_nullable_to_non_nullable
as int,commissionAmount: null == commissionAmount ? _self.commissionAmount : commissionAmount // ignore: cast_nullable_to_non_nullable
as int,creatorNetAmount: null == creatorNetAmount ? _self.creatorNetAmount : creatorNetAmount // ignore: cast_nullable_to_non_nullable
as int,confirmationMode: null == confirmationMode ? _self.confirmationMode : confirmationMode // ignore: cast_nullable_to_non_nullable
as ConfirmationMode,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,cancellationDeadline: freezed == cancellationDeadline ? _self.cancellationDeadline : cancellationDeadline // ignore: cast_nullable_to_non_nullable
as DateTime?,cancelledBy: freezed == cancelledBy ? _self.cancelledBy : cancelledBy // ignore: cast_nullable_to_non_nullable
as CancelledBy?,cancellationReason: freezed == cancellationReason ? _self.cancellationReason : cancellationReason // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,confirmedAt: freezed == confirmedAt ? _self.confirmedAt : confirmedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,cancelledAt: freezed == cancelledAt ? _self.cancelledAt : cancelledAt // ignore: cast_nullable_to_non_nullable
as DateTime?,completedAt: freezed == completedAt ? _self.completedAt : completedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [Reservation].
extension ReservationPatterns on Reservation {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Reservation value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Reservation() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Reservation value)  $default,){
final _that = this;
switch (_that) {
case _Reservation():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Reservation value)?  $default,){
final _that = this;
switch (_that) {
case _Reservation() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String reference,  String sessionId,  String reservantId,  String creatorId,  String slotId,  ReservationStatus status,  int totalAmount,  int commissionAmount,  int creatorNetAmount,  ConfirmationMode confirmationMode,  String? notes,  DateTime? cancellationDeadline,  CancelledBy? cancelledBy,  String? cancellationReason,  DateTime createdAt,  DateTime? confirmedAt,  DateTime? cancelledAt,  DateTime? completedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Reservation() when $default != null:
return $default(_that.id,_that.reference,_that.sessionId,_that.reservantId,_that.creatorId,_that.slotId,_that.status,_that.totalAmount,_that.commissionAmount,_that.creatorNetAmount,_that.confirmationMode,_that.notes,_that.cancellationDeadline,_that.cancelledBy,_that.cancellationReason,_that.createdAt,_that.confirmedAt,_that.cancelledAt,_that.completedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String reference,  String sessionId,  String reservantId,  String creatorId,  String slotId,  ReservationStatus status,  int totalAmount,  int commissionAmount,  int creatorNetAmount,  ConfirmationMode confirmationMode,  String? notes,  DateTime? cancellationDeadline,  CancelledBy? cancelledBy,  String? cancellationReason,  DateTime createdAt,  DateTime? confirmedAt,  DateTime? cancelledAt,  DateTime? completedAt)  $default,) {final _that = this;
switch (_that) {
case _Reservation():
return $default(_that.id,_that.reference,_that.sessionId,_that.reservantId,_that.creatorId,_that.slotId,_that.status,_that.totalAmount,_that.commissionAmount,_that.creatorNetAmount,_that.confirmationMode,_that.notes,_that.cancellationDeadline,_that.cancelledBy,_that.cancellationReason,_that.createdAt,_that.confirmedAt,_that.cancelledAt,_that.completedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String reference,  String sessionId,  String reservantId,  String creatorId,  String slotId,  ReservationStatus status,  int totalAmount,  int commissionAmount,  int creatorNetAmount,  ConfirmationMode confirmationMode,  String? notes,  DateTime? cancellationDeadline,  CancelledBy? cancelledBy,  String? cancellationReason,  DateTime createdAt,  DateTime? confirmedAt,  DateTime? cancelledAt,  DateTime? completedAt)?  $default,) {final _that = this;
switch (_that) {
case _Reservation() when $default != null:
return $default(_that.id,_that.reference,_that.sessionId,_that.reservantId,_that.creatorId,_that.slotId,_that.status,_that.totalAmount,_that.commissionAmount,_that.creatorNetAmount,_that.confirmationMode,_that.notes,_that.cancellationDeadline,_that.cancelledBy,_that.cancellationReason,_that.createdAt,_that.confirmedAt,_that.cancelledAt,_that.completedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Reservation implements Reservation {
  const _Reservation({required this.id, required this.reference, required this.sessionId, required this.reservantId, required this.creatorId, required this.slotId, required this.status, required this.totalAmount, required this.commissionAmount, required this.creatorNetAmount, required this.confirmationMode, this.notes, this.cancellationDeadline, this.cancelledBy, this.cancellationReason, required this.createdAt, this.confirmedAt, this.cancelledAt, this.completedAt});
  factory _Reservation.fromJson(Map<String, dynamic> json) => _$ReservationFromJson(json);

@override final  String id;
@override final  String reference;
// "BM-YYYYMMDD-XXXXX"
@override final  String sessionId;
@override final  String reservantId;
@override final  String creatorId;
@override final  String slotId;
@override final  ReservationStatus status;
@override final  int totalAmount;
// FCFA
@override final  int commissionAmount;
// FCFA
@override final  int creatorNetAmount;
// FCFA
@override final  ConfirmationMode confirmationMode;
@override final  String? notes;
@override final  DateTime? cancellationDeadline;
@override final  CancelledBy? cancelledBy;
@override final  String? cancellationReason;
@override final  DateTime createdAt;
@override final  DateTime? confirmedAt;
@override final  DateTime? cancelledAt;
@override final  DateTime? completedAt;

/// Create a copy of Reservation
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReservationCopyWith<_Reservation> get copyWith => __$ReservationCopyWithImpl<_Reservation>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReservationToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Reservation&&(identical(other.id, id) || other.id == id)&&(identical(other.reference, reference) || other.reference == reference)&&(identical(other.sessionId, sessionId) || other.sessionId == sessionId)&&(identical(other.reservantId, reservantId) || other.reservantId == reservantId)&&(identical(other.creatorId, creatorId) || other.creatorId == creatorId)&&(identical(other.slotId, slotId) || other.slotId == slotId)&&(identical(other.status, status) || other.status == status)&&(identical(other.totalAmount, totalAmount) || other.totalAmount == totalAmount)&&(identical(other.commissionAmount, commissionAmount) || other.commissionAmount == commissionAmount)&&(identical(other.creatorNetAmount, creatorNetAmount) || other.creatorNetAmount == creatorNetAmount)&&(identical(other.confirmationMode, confirmationMode) || other.confirmationMode == confirmationMode)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.cancellationDeadline, cancellationDeadline) || other.cancellationDeadline == cancellationDeadline)&&(identical(other.cancelledBy, cancelledBy) || other.cancelledBy == cancelledBy)&&(identical(other.cancellationReason, cancellationReason) || other.cancellationReason == cancellationReason)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.confirmedAt, confirmedAt) || other.confirmedAt == confirmedAt)&&(identical(other.cancelledAt, cancelledAt) || other.cancelledAt == cancelledAt)&&(identical(other.completedAt, completedAt) || other.completedAt == completedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,reference,sessionId,reservantId,creatorId,slotId,status,totalAmount,commissionAmount,creatorNetAmount,confirmationMode,notes,cancellationDeadline,cancelledBy,cancellationReason,createdAt,confirmedAt,cancelledAt,completedAt]);

@override
String toString() {
  return 'Reservation(id: $id, reference: $reference, sessionId: $sessionId, reservantId: $reservantId, creatorId: $creatorId, slotId: $slotId, status: $status, totalAmount: $totalAmount, commissionAmount: $commissionAmount, creatorNetAmount: $creatorNetAmount, confirmationMode: $confirmationMode, notes: $notes, cancellationDeadline: $cancellationDeadline, cancelledBy: $cancelledBy, cancellationReason: $cancellationReason, createdAt: $createdAt, confirmedAt: $confirmedAt, cancelledAt: $cancelledAt, completedAt: $completedAt)';
}


}

/// @nodoc
abstract mixin class _$ReservationCopyWith<$Res> implements $ReservationCopyWith<$Res> {
  factory _$ReservationCopyWith(_Reservation value, $Res Function(_Reservation) _then) = __$ReservationCopyWithImpl;
@override @useResult
$Res call({
 String id, String reference, String sessionId, String reservantId, String creatorId, String slotId, ReservationStatus status, int totalAmount, int commissionAmount, int creatorNetAmount, ConfirmationMode confirmationMode, String? notes, DateTime? cancellationDeadline, CancelledBy? cancelledBy, String? cancellationReason, DateTime createdAt, DateTime? confirmedAt, DateTime? cancelledAt, DateTime? completedAt
});




}
/// @nodoc
class __$ReservationCopyWithImpl<$Res>
    implements _$ReservationCopyWith<$Res> {
  __$ReservationCopyWithImpl(this._self, this._then);

  final _Reservation _self;
  final $Res Function(_Reservation) _then;

/// Create a copy of Reservation
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? reference = null,Object? sessionId = null,Object? reservantId = null,Object? creatorId = null,Object? slotId = null,Object? status = null,Object? totalAmount = null,Object? commissionAmount = null,Object? creatorNetAmount = null,Object? confirmationMode = null,Object? notes = freezed,Object? cancellationDeadline = freezed,Object? cancelledBy = freezed,Object? cancellationReason = freezed,Object? createdAt = null,Object? confirmedAt = freezed,Object? cancelledAt = freezed,Object? completedAt = freezed,}) {
  return _then(_Reservation(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,reference: null == reference ? _self.reference : reference // ignore: cast_nullable_to_non_nullable
as String,sessionId: null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String,reservantId: null == reservantId ? _self.reservantId : reservantId // ignore: cast_nullable_to_non_nullable
as String,creatorId: null == creatorId ? _self.creatorId : creatorId // ignore: cast_nullable_to_non_nullable
as String,slotId: null == slotId ? _self.slotId : slotId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ReservationStatus,totalAmount: null == totalAmount ? _self.totalAmount : totalAmount // ignore: cast_nullable_to_non_nullable
as int,commissionAmount: null == commissionAmount ? _self.commissionAmount : commissionAmount // ignore: cast_nullable_to_non_nullable
as int,creatorNetAmount: null == creatorNetAmount ? _self.creatorNetAmount : creatorNetAmount // ignore: cast_nullable_to_non_nullable
as int,confirmationMode: null == confirmationMode ? _self.confirmationMode : confirmationMode // ignore: cast_nullable_to_non_nullable
as ConfirmationMode,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,cancellationDeadline: freezed == cancellationDeadline ? _self.cancellationDeadline : cancellationDeadline // ignore: cast_nullable_to_non_nullable
as DateTime?,cancelledBy: freezed == cancelledBy ? _self.cancelledBy : cancelledBy // ignore: cast_nullable_to_non_nullable
as CancelledBy?,cancellationReason: freezed == cancellationReason ? _self.cancellationReason : cancellationReason // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,confirmedAt: freezed == confirmedAt ? _self.confirmedAt : confirmedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,cancelledAt: freezed == cancelledAt ? _self.cancelledAt : cancelledAt // ignore: cast_nullable_to_non_nullable
as DateTime?,completedAt: freezed == completedAt ? _self.completedAt : completedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
