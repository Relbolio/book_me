// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reservation_sector_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReservationSectorData {

 String get reservationId;// Medical
 String? get medicalNotes;// Conseil
 String? get consultationSubject;// Services Domicile
 String? get interventionAddress; String? get needDescription;// Restauration
 int? get numberOfGuests;// Tourisme
 int? get numberOfParticipants;// Hotellerie
 DateTime? get arrivalDate; DateTime? get departureDate;
/// Create a copy of ReservationSectorData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReservationSectorDataCopyWith<ReservationSectorData> get copyWith => _$ReservationSectorDataCopyWithImpl<ReservationSectorData>(this as ReservationSectorData, _$identity);

  /// Serializes this ReservationSectorData to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReservationSectorData&&(identical(other.reservationId, reservationId) || other.reservationId == reservationId)&&(identical(other.medicalNotes, medicalNotes) || other.medicalNotes == medicalNotes)&&(identical(other.consultationSubject, consultationSubject) || other.consultationSubject == consultationSubject)&&(identical(other.interventionAddress, interventionAddress) || other.interventionAddress == interventionAddress)&&(identical(other.needDescription, needDescription) || other.needDescription == needDescription)&&(identical(other.numberOfGuests, numberOfGuests) || other.numberOfGuests == numberOfGuests)&&(identical(other.numberOfParticipants, numberOfParticipants) || other.numberOfParticipants == numberOfParticipants)&&(identical(other.arrivalDate, arrivalDate) || other.arrivalDate == arrivalDate)&&(identical(other.departureDate, departureDate) || other.departureDate == departureDate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,reservationId,medicalNotes,consultationSubject,interventionAddress,needDescription,numberOfGuests,numberOfParticipants,arrivalDate,departureDate);

@override
String toString() {
  return 'ReservationSectorData(reservationId: $reservationId, medicalNotes: $medicalNotes, consultationSubject: $consultationSubject, interventionAddress: $interventionAddress, needDescription: $needDescription, numberOfGuests: $numberOfGuests, numberOfParticipants: $numberOfParticipants, arrivalDate: $arrivalDate, departureDate: $departureDate)';
}


}

/// @nodoc
abstract mixin class $ReservationSectorDataCopyWith<$Res>  {
  factory $ReservationSectorDataCopyWith(ReservationSectorData value, $Res Function(ReservationSectorData) _then) = _$ReservationSectorDataCopyWithImpl;
@useResult
$Res call({
 String reservationId, String? medicalNotes, String? consultationSubject, String? interventionAddress, String? needDescription, int? numberOfGuests, int? numberOfParticipants, DateTime? arrivalDate, DateTime? departureDate
});




}
/// @nodoc
class _$ReservationSectorDataCopyWithImpl<$Res>
    implements $ReservationSectorDataCopyWith<$Res> {
  _$ReservationSectorDataCopyWithImpl(this._self, this._then);

  final ReservationSectorData _self;
  final $Res Function(ReservationSectorData) _then;

/// Create a copy of ReservationSectorData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? reservationId = null,Object? medicalNotes = freezed,Object? consultationSubject = freezed,Object? interventionAddress = freezed,Object? needDescription = freezed,Object? numberOfGuests = freezed,Object? numberOfParticipants = freezed,Object? arrivalDate = freezed,Object? departureDate = freezed,}) {
  return _then(_self.copyWith(
reservationId: null == reservationId ? _self.reservationId : reservationId // ignore: cast_nullable_to_non_nullable
as String,medicalNotes: freezed == medicalNotes ? _self.medicalNotes : medicalNotes // ignore: cast_nullable_to_non_nullable
as String?,consultationSubject: freezed == consultationSubject ? _self.consultationSubject : consultationSubject // ignore: cast_nullable_to_non_nullable
as String?,interventionAddress: freezed == interventionAddress ? _self.interventionAddress : interventionAddress // ignore: cast_nullable_to_non_nullable
as String?,needDescription: freezed == needDescription ? _self.needDescription : needDescription // ignore: cast_nullable_to_non_nullable
as String?,numberOfGuests: freezed == numberOfGuests ? _self.numberOfGuests : numberOfGuests // ignore: cast_nullable_to_non_nullable
as int?,numberOfParticipants: freezed == numberOfParticipants ? _self.numberOfParticipants : numberOfParticipants // ignore: cast_nullable_to_non_nullable
as int?,arrivalDate: freezed == arrivalDate ? _self.arrivalDate : arrivalDate // ignore: cast_nullable_to_non_nullable
as DateTime?,departureDate: freezed == departureDate ? _self.departureDate : departureDate // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [ReservationSectorData].
extension ReservationSectorDataPatterns on ReservationSectorData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReservationSectorData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReservationSectorData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReservationSectorData value)  $default,){
final _that = this;
switch (_that) {
case _ReservationSectorData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReservationSectorData value)?  $default,){
final _that = this;
switch (_that) {
case _ReservationSectorData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String reservationId,  String? medicalNotes,  String? consultationSubject,  String? interventionAddress,  String? needDescription,  int? numberOfGuests,  int? numberOfParticipants,  DateTime? arrivalDate,  DateTime? departureDate)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReservationSectorData() when $default != null:
return $default(_that.reservationId,_that.medicalNotes,_that.consultationSubject,_that.interventionAddress,_that.needDescription,_that.numberOfGuests,_that.numberOfParticipants,_that.arrivalDate,_that.departureDate);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String reservationId,  String? medicalNotes,  String? consultationSubject,  String? interventionAddress,  String? needDescription,  int? numberOfGuests,  int? numberOfParticipants,  DateTime? arrivalDate,  DateTime? departureDate)  $default,) {final _that = this;
switch (_that) {
case _ReservationSectorData():
return $default(_that.reservationId,_that.medicalNotes,_that.consultationSubject,_that.interventionAddress,_that.needDescription,_that.numberOfGuests,_that.numberOfParticipants,_that.arrivalDate,_that.departureDate);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String reservationId,  String? medicalNotes,  String? consultationSubject,  String? interventionAddress,  String? needDescription,  int? numberOfGuests,  int? numberOfParticipants,  DateTime? arrivalDate,  DateTime? departureDate)?  $default,) {final _that = this;
switch (_that) {
case _ReservationSectorData() when $default != null:
return $default(_that.reservationId,_that.medicalNotes,_that.consultationSubject,_that.interventionAddress,_that.needDescription,_that.numberOfGuests,_that.numberOfParticipants,_that.arrivalDate,_that.departureDate);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReservationSectorData implements ReservationSectorData {
  const _ReservationSectorData({required this.reservationId, this.medicalNotes, this.consultationSubject, this.interventionAddress, this.needDescription, this.numberOfGuests, this.numberOfParticipants, this.arrivalDate, this.departureDate});
  factory _ReservationSectorData.fromJson(Map<String, dynamic> json) => _$ReservationSectorDataFromJson(json);

@override final  String reservationId;
// Medical
@override final  String? medicalNotes;
// Conseil
@override final  String? consultationSubject;
// Services Domicile
@override final  String? interventionAddress;
@override final  String? needDescription;
// Restauration
@override final  int? numberOfGuests;
// Tourisme
@override final  int? numberOfParticipants;
// Hotellerie
@override final  DateTime? arrivalDate;
@override final  DateTime? departureDate;

/// Create a copy of ReservationSectorData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReservationSectorDataCopyWith<_ReservationSectorData> get copyWith => __$ReservationSectorDataCopyWithImpl<_ReservationSectorData>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReservationSectorDataToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReservationSectorData&&(identical(other.reservationId, reservationId) || other.reservationId == reservationId)&&(identical(other.medicalNotes, medicalNotes) || other.medicalNotes == medicalNotes)&&(identical(other.consultationSubject, consultationSubject) || other.consultationSubject == consultationSubject)&&(identical(other.interventionAddress, interventionAddress) || other.interventionAddress == interventionAddress)&&(identical(other.needDescription, needDescription) || other.needDescription == needDescription)&&(identical(other.numberOfGuests, numberOfGuests) || other.numberOfGuests == numberOfGuests)&&(identical(other.numberOfParticipants, numberOfParticipants) || other.numberOfParticipants == numberOfParticipants)&&(identical(other.arrivalDate, arrivalDate) || other.arrivalDate == arrivalDate)&&(identical(other.departureDate, departureDate) || other.departureDate == departureDate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,reservationId,medicalNotes,consultationSubject,interventionAddress,needDescription,numberOfGuests,numberOfParticipants,arrivalDate,departureDate);

@override
String toString() {
  return 'ReservationSectorData(reservationId: $reservationId, medicalNotes: $medicalNotes, consultationSubject: $consultationSubject, interventionAddress: $interventionAddress, needDescription: $needDescription, numberOfGuests: $numberOfGuests, numberOfParticipants: $numberOfParticipants, arrivalDate: $arrivalDate, departureDate: $departureDate)';
}


}

/// @nodoc
abstract mixin class _$ReservationSectorDataCopyWith<$Res> implements $ReservationSectorDataCopyWith<$Res> {
  factory _$ReservationSectorDataCopyWith(_ReservationSectorData value, $Res Function(_ReservationSectorData) _then) = __$ReservationSectorDataCopyWithImpl;
@override @useResult
$Res call({
 String reservationId, String? medicalNotes, String? consultationSubject, String? interventionAddress, String? needDescription, int? numberOfGuests, int? numberOfParticipants, DateTime? arrivalDate, DateTime? departureDate
});




}
/// @nodoc
class __$ReservationSectorDataCopyWithImpl<$Res>
    implements _$ReservationSectorDataCopyWith<$Res> {
  __$ReservationSectorDataCopyWithImpl(this._self, this._then);

  final _ReservationSectorData _self;
  final $Res Function(_ReservationSectorData) _then;

/// Create a copy of ReservationSectorData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? reservationId = null,Object? medicalNotes = freezed,Object? consultationSubject = freezed,Object? interventionAddress = freezed,Object? needDescription = freezed,Object? numberOfGuests = freezed,Object? numberOfParticipants = freezed,Object? arrivalDate = freezed,Object? departureDate = freezed,}) {
  return _then(_ReservationSectorData(
reservationId: null == reservationId ? _self.reservationId : reservationId // ignore: cast_nullable_to_non_nullable
as String,medicalNotes: freezed == medicalNotes ? _self.medicalNotes : medicalNotes // ignore: cast_nullable_to_non_nullable
as String?,consultationSubject: freezed == consultationSubject ? _self.consultationSubject : consultationSubject // ignore: cast_nullable_to_non_nullable
as String?,interventionAddress: freezed == interventionAddress ? _self.interventionAddress : interventionAddress // ignore: cast_nullable_to_non_nullable
as String?,needDescription: freezed == needDescription ? _self.needDescription : needDescription // ignore: cast_nullable_to_non_nullable
as String?,numberOfGuests: freezed == numberOfGuests ? _self.numberOfGuests : numberOfGuests // ignore: cast_nullable_to_non_nullable
as int?,numberOfParticipants: freezed == numberOfParticipants ? _self.numberOfParticipants : numberOfParticipants // ignore: cast_nullable_to_non_nullable
as int?,arrivalDate: freezed == arrivalDate ? _self.arrivalDate : arrivalDate // ignore: cast_nullable_to_non_nullable
as DateTime?,departureDate: freezed == departureDate ? _self.departureDate : departureDate // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
