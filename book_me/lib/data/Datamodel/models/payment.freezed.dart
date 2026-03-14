// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'payment.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Payment {

 String get id; String get reservationId; String get reservantId; int get amount;// FCFA
 int get commissionAmount;// FCFA
 int get creatorNetAmount;// FCFA
 String get currency; PaymentMethod get paymentMethod; MobileMoneyOperator? get mobileMoneyOperator; PaymentStatus get status; String? get pspReference; DateTime get createdAt; DateTime? get completedAt; int? get refundAmount; PaymentStatus? get refundStatus; DateTime? get refundedAt;
/// Create a copy of Payment
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaymentCopyWith<Payment> get copyWith => _$PaymentCopyWithImpl<Payment>(this as Payment, _$identity);

  /// Serializes this Payment to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Payment&&(identical(other.id, id) || other.id == id)&&(identical(other.reservationId, reservationId) || other.reservationId == reservationId)&&(identical(other.reservantId, reservantId) || other.reservantId == reservantId)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.commissionAmount, commissionAmount) || other.commissionAmount == commissionAmount)&&(identical(other.creatorNetAmount, creatorNetAmount) || other.creatorNetAmount == creatorNetAmount)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.paymentMethod, paymentMethod) || other.paymentMethod == paymentMethod)&&(identical(other.mobileMoneyOperator, mobileMoneyOperator) || other.mobileMoneyOperator == mobileMoneyOperator)&&(identical(other.status, status) || other.status == status)&&(identical(other.pspReference, pspReference) || other.pspReference == pspReference)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.completedAt, completedAt) || other.completedAt == completedAt)&&(identical(other.refundAmount, refundAmount) || other.refundAmount == refundAmount)&&(identical(other.refundStatus, refundStatus) || other.refundStatus == refundStatus)&&(identical(other.refundedAt, refundedAt) || other.refundedAt == refundedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,reservationId,reservantId,amount,commissionAmount,creatorNetAmount,currency,paymentMethod,mobileMoneyOperator,status,pspReference,createdAt,completedAt,refundAmount,refundStatus,refundedAt);

@override
String toString() {
  return 'Payment(id: $id, reservationId: $reservationId, reservantId: $reservantId, amount: $amount, commissionAmount: $commissionAmount, creatorNetAmount: $creatorNetAmount, currency: $currency, paymentMethod: $paymentMethod, mobileMoneyOperator: $mobileMoneyOperator, status: $status, pspReference: $pspReference, createdAt: $createdAt, completedAt: $completedAt, refundAmount: $refundAmount, refundStatus: $refundStatus, refundedAt: $refundedAt)';
}


}

/// @nodoc
abstract mixin class $PaymentCopyWith<$Res>  {
  factory $PaymentCopyWith(Payment value, $Res Function(Payment) _then) = _$PaymentCopyWithImpl;
@useResult
$Res call({
 String id, String reservationId, String reservantId, int amount, int commissionAmount, int creatorNetAmount, String currency, PaymentMethod paymentMethod, MobileMoneyOperator? mobileMoneyOperator, PaymentStatus status, String? pspReference, DateTime createdAt, DateTime? completedAt, int? refundAmount, PaymentStatus? refundStatus, DateTime? refundedAt
});




}
/// @nodoc
class _$PaymentCopyWithImpl<$Res>
    implements $PaymentCopyWith<$Res> {
  _$PaymentCopyWithImpl(this._self, this._then);

  final Payment _self;
  final $Res Function(Payment) _then;

/// Create a copy of Payment
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? reservationId = null,Object? reservantId = null,Object? amount = null,Object? commissionAmount = null,Object? creatorNetAmount = null,Object? currency = null,Object? paymentMethod = null,Object? mobileMoneyOperator = freezed,Object? status = null,Object? pspReference = freezed,Object? createdAt = null,Object? completedAt = freezed,Object? refundAmount = freezed,Object? refundStatus = freezed,Object? refundedAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,reservationId: null == reservationId ? _self.reservationId : reservationId // ignore: cast_nullable_to_non_nullable
as String,reservantId: null == reservantId ? _self.reservantId : reservantId // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int,commissionAmount: null == commissionAmount ? _self.commissionAmount : commissionAmount // ignore: cast_nullable_to_non_nullable
as int,creatorNetAmount: null == creatorNetAmount ? _self.creatorNetAmount : creatorNetAmount // ignore: cast_nullable_to_non_nullable
as int,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,paymentMethod: null == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as PaymentMethod,mobileMoneyOperator: freezed == mobileMoneyOperator ? _self.mobileMoneyOperator : mobileMoneyOperator // ignore: cast_nullable_to_non_nullable
as MobileMoneyOperator?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as PaymentStatus,pspReference: freezed == pspReference ? _self.pspReference : pspReference // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,completedAt: freezed == completedAt ? _self.completedAt : completedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,refundAmount: freezed == refundAmount ? _self.refundAmount : refundAmount // ignore: cast_nullable_to_non_nullable
as int?,refundStatus: freezed == refundStatus ? _self.refundStatus : refundStatus // ignore: cast_nullable_to_non_nullable
as PaymentStatus?,refundedAt: freezed == refundedAt ? _self.refundedAt : refundedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [Payment].
extension PaymentPatterns on Payment {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Payment value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Payment() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Payment value)  $default,){
final _that = this;
switch (_that) {
case _Payment():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Payment value)?  $default,){
final _that = this;
switch (_that) {
case _Payment() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String reservationId,  String reservantId,  int amount,  int commissionAmount,  int creatorNetAmount,  String currency,  PaymentMethod paymentMethod,  MobileMoneyOperator? mobileMoneyOperator,  PaymentStatus status,  String? pspReference,  DateTime createdAt,  DateTime? completedAt,  int? refundAmount,  PaymentStatus? refundStatus,  DateTime? refundedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Payment() when $default != null:
return $default(_that.id,_that.reservationId,_that.reservantId,_that.amount,_that.commissionAmount,_that.creatorNetAmount,_that.currency,_that.paymentMethod,_that.mobileMoneyOperator,_that.status,_that.pspReference,_that.createdAt,_that.completedAt,_that.refundAmount,_that.refundStatus,_that.refundedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String reservationId,  String reservantId,  int amount,  int commissionAmount,  int creatorNetAmount,  String currency,  PaymentMethod paymentMethod,  MobileMoneyOperator? mobileMoneyOperator,  PaymentStatus status,  String? pspReference,  DateTime createdAt,  DateTime? completedAt,  int? refundAmount,  PaymentStatus? refundStatus,  DateTime? refundedAt)  $default,) {final _that = this;
switch (_that) {
case _Payment():
return $default(_that.id,_that.reservationId,_that.reservantId,_that.amount,_that.commissionAmount,_that.creatorNetAmount,_that.currency,_that.paymentMethod,_that.mobileMoneyOperator,_that.status,_that.pspReference,_that.createdAt,_that.completedAt,_that.refundAmount,_that.refundStatus,_that.refundedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String reservationId,  String reservantId,  int amount,  int commissionAmount,  int creatorNetAmount,  String currency,  PaymentMethod paymentMethod,  MobileMoneyOperator? mobileMoneyOperator,  PaymentStatus status,  String? pspReference,  DateTime createdAt,  DateTime? completedAt,  int? refundAmount,  PaymentStatus? refundStatus,  DateTime? refundedAt)?  $default,) {final _that = this;
switch (_that) {
case _Payment() when $default != null:
return $default(_that.id,_that.reservationId,_that.reservantId,_that.amount,_that.commissionAmount,_that.creatorNetAmount,_that.currency,_that.paymentMethod,_that.mobileMoneyOperator,_that.status,_that.pspReference,_that.createdAt,_that.completedAt,_that.refundAmount,_that.refundStatus,_that.refundedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Payment implements Payment {
  const _Payment({required this.id, required this.reservationId, required this.reservantId, required this.amount, required this.commissionAmount, required this.creatorNetAmount, this.currency = 'FCFA', required this.paymentMethod, this.mobileMoneyOperator, required this.status, this.pspReference, required this.createdAt, this.completedAt, this.refundAmount, this.refundStatus, this.refundedAt});
  factory _Payment.fromJson(Map<String, dynamic> json) => _$PaymentFromJson(json);

@override final  String id;
@override final  String reservationId;
@override final  String reservantId;
@override final  int amount;
// FCFA
@override final  int commissionAmount;
// FCFA
@override final  int creatorNetAmount;
// FCFA
@override@JsonKey() final  String currency;
@override final  PaymentMethod paymentMethod;
@override final  MobileMoneyOperator? mobileMoneyOperator;
@override final  PaymentStatus status;
@override final  String? pspReference;
@override final  DateTime createdAt;
@override final  DateTime? completedAt;
@override final  int? refundAmount;
@override final  PaymentStatus? refundStatus;
@override final  DateTime? refundedAt;

/// Create a copy of Payment
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PaymentCopyWith<_Payment> get copyWith => __$PaymentCopyWithImpl<_Payment>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PaymentToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Payment&&(identical(other.id, id) || other.id == id)&&(identical(other.reservationId, reservationId) || other.reservationId == reservationId)&&(identical(other.reservantId, reservantId) || other.reservantId == reservantId)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.commissionAmount, commissionAmount) || other.commissionAmount == commissionAmount)&&(identical(other.creatorNetAmount, creatorNetAmount) || other.creatorNetAmount == creatorNetAmount)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.paymentMethod, paymentMethod) || other.paymentMethod == paymentMethod)&&(identical(other.mobileMoneyOperator, mobileMoneyOperator) || other.mobileMoneyOperator == mobileMoneyOperator)&&(identical(other.status, status) || other.status == status)&&(identical(other.pspReference, pspReference) || other.pspReference == pspReference)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.completedAt, completedAt) || other.completedAt == completedAt)&&(identical(other.refundAmount, refundAmount) || other.refundAmount == refundAmount)&&(identical(other.refundStatus, refundStatus) || other.refundStatus == refundStatus)&&(identical(other.refundedAt, refundedAt) || other.refundedAt == refundedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,reservationId,reservantId,amount,commissionAmount,creatorNetAmount,currency,paymentMethod,mobileMoneyOperator,status,pspReference,createdAt,completedAt,refundAmount,refundStatus,refundedAt);

@override
String toString() {
  return 'Payment(id: $id, reservationId: $reservationId, reservantId: $reservantId, amount: $amount, commissionAmount: $commissionAmount, creatorNetAmount: $creatorNetAmount, currency: $currency, paymentMethod: $paymentMethod, mobileMoneyOperator: $mobileMoneyOperator, status: $status, pspReference: $pspReference, createdAt: $createdAt, completedAt: $completedAt, refundAmount: $refundAmount, refundStatus: $refundStatus, refundedAt: $refundedAt)';
}


}

/// @nodoc
abstract mixin class _$PaymentCopyWith<$Res> implements $PaymentCopyWith<$Res> {
  factory _$PaymentCopyWith(_Payment value, $Res Function(_Payment) _then) = __$PaymentCopyWithImpl;
@override @useResult
$Res call({
 String id, String reservationId, String reservantId, int amount, int commissionAmount, int creatorNetAmount, String currency, PaymentMethod paymentMethod, MobileMoneyOperator? mobileMoneyOperator, PaymentStatus status, String? pspReference, DateTime createdAt, DateTime? completedAt, int? refundAmount, PaymentStatus? refundStatus, DateTime? refundedAt
});




}
/// @nodoc
class __$PaymentCopyWithImpl<$Res>
    implements _$PaymentCopyWith<$Res> {
  __$PaymentCopyWithImpl(this._self, this._then);

  final _Payment _self;
  final $Res Function(_Payment) _then;

/// Create a copy of Payment
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? reservationId = null,Object? reservantId = null,Object? amount = null,Object? commissionAmount = null,Object? creatorNetAmount = null,Object? currency = null,Object? paymentMethod = null,Object? mobileMoneyOperator = freezed,Object? status = null,Object? pspReference = freezed,Object? createdAt = null,Object? completedAt = freezed,Object? refundAmount = freezed,Object? refundStatus = freezed,Object? refundedAt = freezed,}) {
  return _then(_Payment(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,reservationId: null == reservationId ? _self.reservationId : reservationId // ignore: cast_nullable_to_non_nullable
as String,reservantId: null == reservantId ? _self.reservantId : reservantId // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int,commissionAmount: null == commissionAmount ? _self.commissionAmount : commissionAmount // ignore: cast_nullable_to_non_nullable
as int,creatorNetAmount: null == creatorNetAmount ? _self.creatorNetAmount : creatorNetAmount // ignore: cast_nullable_to_non_nullable
as int,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,paymentMethod: null == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as PaymentMethod,mobileMoneyOperator: freezed == mobileMoneyOperator ? _self.mobileMoneyOperator : mobileMoneyOperator // ignore: cast_nullable_to_non_nullable
as MobileMoneyOperator?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as PaymentStatus,pspReference: freezed == pspReference ? _self.pspReference : pspReference // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,completedAt: freezed == completedAt ? _self.completedAt : completedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,refundAmount: freezed == refundAmount ? _self.refundAmount : refundAmount // ignore: cast_nullable_to_non_nullable
as int?,refundStatus: freezed == refundStatus ? _self.refundStatus : refundStatus // ignore: cast_nullable_to_non_nullable
as PaymentStatus?,refundedAt: freezed == refundedAt ? _self.refundedAt : refundedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
