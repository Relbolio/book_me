// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reservation_sector_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

ReservationSectorData _$ReservationSectorDataFromJson(
  Map<String, dynamic> json,
) {
  return _ReservationSectorData.fromJson(json);
}

/// @nodoc
mixin _$ReservationSectorData {
  String get reservationId => throw _privateConstructorUsedError; // Medical
  String? get medicalNotes => throw _privateConstructorUsedError; // Conseil
  String? get consultationSubject =>
      throw _privateConstructorUsedError; // Services Domicile
  String? get interventionAddress => throw _privateConstructorUsedError;
  String? get needDescription =>
      throw _privateConstructorUsedError; // Restauration
  int? get numberOfGuests => throw _privateConstructorUsedError; // Tourisme
  int? get numberOfParticipants =>
      throw _privateConstructorUsedError; // Hotellerie
  DateTime? get arrivalDate => throw _privateConstructorUsedError;
  DateTime? get departureDate => throw _privateConstructorUsedError;

  /// Serializes this ReservationSectorData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ReservationSectorData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ReservationSectorDataCopyWith<ReservationSectorData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ReservationSectorDataCopyWith<$Res> {
  factory $ReservationSectorDataCopyWith(
    ReservationSectorData value,
    $Res Function(ReservationSectorData) then,
  ) = _$ReservationSectorDataCopyWithImpl<$Res, ReservationSectorData>;
  @useResult
  $Res call({
    String reservationId,
    String? medicalNotes,
    String? consultationSubject,
    String? interventionAddress,
    String? needDescription,
    int? numberOfGuests,
    int? numberOfParticipants,
    DateTime? arrivalDate,
    DateTime? departureDate,
  });
}

/// @nodoc
class _$ReservationSectorDataCopyWithImpl<
  $Res,
  $Val extends ReservationSectorData
>
    implements $ReservationSectorDataCopyWith<$Res> {
  _$ReservationSectorDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ReservationSectorData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? reservationId = null,
    Object? medicalNotes = freezed,
    Object? consultationSubject = freezed,
    Object? interventionAddress = freezed,
    Object? needDescription = freezed,
    Object? numberOfGuests = freezed,
    Object? numberOfParticipants = freezed,
    Object? arrivalDate = freezed,
    Object? departureDate = freezed,
  }) {
    return _then(
      _value.copyWith(
            reservationId: null == reservationId
                ? _value.reservationId
                : reservationId // ignore: cast_nullable_to_non_nullable
                      as String,
            medicalNotes: freezed == medicalNotes
                ? _value.medicalNotes
                : medicalNotes // ignore: cast_nullable_to_non_nullable
                      as String?,
            consultationSubject: freezed == consultationSubject
                ? _value.consultationSubject
                : consultationSubject // ignore: cast_nullable_to_non_nullable
                      as String?,
            interventionAddress: freezed == interventionAddress
                ? _value.interventionAddress
                : interventionAddress // ignore: cast_nullable_to_non_nullable
                      as String?,
            needDescription: freezed == needDescription
                ? _value.needDescription
                : needDescription // ignore: cast_nullable_to_non_nullable
                      as String?,
            numberOfGuests: freezed == numberOfGuests
                ? _value.numberOfGuests
                : numberOfGuests // ignore: cast_nullable_to_non_nullable
                      as int?,
            numberOfParticipants: freezed == numberOfParticipants
                ? _value.numberOfParticipants
                : numberOfParticipants // ignore: cast_nullable_to_non_nullable
                      as int?,
            arrivalDate: freezed == arrivalDate
                ? _value.arrivalDate
                : arrivalDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            departureDate: freezed == departureDate
                ? _value.departureDate
                : departureDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ReservationSectorDataImplCopyWith<$Res>
    implements $ReservationSectorDataCopyWith<$Res> {
  factory _$$ReservationSectorDataImplCopyWith(
    _$ReservationSectorDataImpl value,
    $Res Function(_$ReservationSectorDataImpl) then,
  ) = __$$ReservationSectorDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String reservationId,
    String? medicalNotes,
    String? consultationSubject,
    String? interventionAddress,
    String? needDescription,
    int? numberOfGuests,
    int? numberOfParticipants,
    DateTime? arrivalDate,
    DateTime? departureDate,
  });
}

/// @nodoc
class __$$ReservationSectorDataImplCopyWithImpl<$Res>
    extends
        _$ReservationSectorDataCopyWithImpl<$Res, _$ReservationSectorDataImpl>
    implements _$$ReservationSectorDataImplCopyWith<$Res> {
  __$$ReservationSectorDataImplCopyWithImpl(
    _$ReservationSectorDataImpl _value,
    $Res Function(_$ReservationSectorDataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ReservationSectorData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? reservationId = null,
    Object? medicalNotes = freezed,
    Object? consultationSubject = freezed,
    Object? interventionAddress = freezed,
    Object? needDescription = freezed,
    Object? numberOfGuests = freezed,
    Object? numberOfParticipants = freezed,
    Object? arrivalDate = freezed,
    Object? departureDate = freezed,
  }) {
    return _then(
      _$ReservationSectorDataImpl(
        reservationId: null == reservationId
            ? _value.reservationId
            : reservationId // ignore: cast_nullable_to_non_nullable
                  as String,
        medicalNotes: freezed == medicalNotes
            ? _value.medicalNotes
            : medicalNotes // ignore: cast_nullable_to_non_nullable
                  as String?,
        consultationSubject: freezed == consultationSubject
            ? _value.consultationSubject
            : consultationSubject // ignore: cast_nullable_to_non_nullable
                  as String?,
        interventionAddress: freezed == interventionAddress
            ? _value.interventionAddress
            : interventionAddress // ignore: cast_nullable_to_non_nullable
                  as String?,
        needDescription: freezed == needDescription
            ? _value.needDescription
            : needDescription // ignore: cast_nullable_to_non_nullable
                  as String?,
        numberOfGuests: freezed == numberOfGuests
            ? _value.numberOfGuests
            : numberOfGuests // ignore: cast_nullable_to_non_nullable
                  as int?,
        numberOfParticipants: freezed == numberOfParticipants
            ? _value.numberOfParticipants
            : numberOfParticipants // ignore: cast_nullable_to_non_nullable
                  as int?,
        arrivalDate: freezed == arrivalDate
            ? _value.arrivalDate
            : arrivalDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        departureDate: freezed == departureDate
            ? _value.departureDate
            : departureDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ReservationSectorDataImpl implements _ReservationSectorData {
  const _$ReservationSectorDataImpl({
    required this.reservationId,
    this.medicalNotes,
    this.consultationSubject,
    this.interventionAddress,
    this.needDescription,
    this.numberOfGuests,
    this.numberOfParticipants,
    this.arrivalDate,
    this.departureDate,
  });

  factory _$ReservationSectorDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$ReservationSectorDataImplFromJson(json);

  @override
  final String reservationId;
  // Medical
  @override
  final String? medicalNotes;
  // Conseil
  @override
  final String? consultationSubject;
  // Services Domicile
  @override
  final String? interventionAddress;
  @override
  final String? needDescription;
  // Restauration
  @override
  final int? numberOfGuests;
  // Tourisme
  @override
  final int? numberOfParticipants;
  // Hotellerie
  @override
  final DateTime? arrivalDate;
  @override
  final DateTime? departureDate;

  @override
  String toString() {
    return 'ReservationSectorData(reservationId: $reservationId, medicalNotes: $medicalNotes, consultationSubject: $consultationSubject, interventionAddress: $interventionAddress, needDescription: $needDescription, numberOfGuests: $numberOfGuests, numberOfParticipants: $numberOfParticipants, arrivalDate: $arrivalDate, departureDate: $departureDate)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReservationSectorDataImpl &&
            (identical(other.reservationId, reservationId) ||
                other.reservationId == reservationId) &&
            (identical(other.medicalNotes, medicalNotes) ||
                other.medicalNotes == medicalNotes) &&
            (identical(other.consultationSubject, consultationSubject) ||
                other.consultationSubject == consultationSubject) &&
            (identical(other.interventionAddress, interventionAddress) ||
                other.interventionAddress == interventionAddress) &&
            (identical(other.needDescription, needDescription) ||
                other.needDescription == needDescription) &&
            (identical(other.numberOfGuests, numberOfGuests) ||
                other.numberOfGuests == numberOfGuests) &&
            (identical(other.numberOfParticipants, numberOfParticipants) ||
                other.numberOfParticipants == numberOfParticipants) &&
            (identical(other.arrivalDate, arrivalDate) ||
                other.arrivalDate == arrivalDate) &&
            (identical(other.departureDate, departureDate) ||
                other.departureDate == departureDate));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    reservationId,
    medicalNotes,
    consultationSubject,
    interventionAddress,
    needDescription,
    numberOfGuests,
    numberOfParticipants,
    arrivalDate,
    departureDate,
  );

  /// Create a copy of ReservationSectorData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ReservationSectorDataImplCopyWith<_$ReservationSectorDataImpl>
  get copyWith =>
      __$$ReservationSectorDataImplCopyWithImpl<_$ReservationSectorDataImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ReservationSectorDataImplToJson(this);
  }
}

abstract class _ReservationSectorData implements ReservationSectorData {
  const factory _ReservationSectorData({
    required final String reservationId,
    final String? medicalNotes,
    final String? consultationSubject,
    final String? interventionAddress,
    final String? needDescription,
    final int? numberOfGuests,
    final int? numberOfParticipants,
    final DateTime? arrivalDate,
    final DateTime? departureDate,
  }) = _$ReservationSectorDataImpl;

  factory _ReservationSectorData.fromJson(Map<String, dynamic> json) =
      _$ReservationSectorDataImpl.fromJson;

  @override
  String get reservationId; // Medical
  @override
  String? get medicalNotes; // Conseil
  @override
  String? get consultationSubject; // Services Domicile
  @override
  String? get interventionAddress;
  @override
  String? get needDescription; // Restauration
  @override
  int? get numberOfGuests; // Tourisme
  @override
  int? get numberOfParticipants; // Hotellerie
  @override
  DateTime? get arrivalDate;
  @override
  DateTime? get departureDate;

  /// Create a copy of ReservationSectorData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ReservationSectorDataImplCopyWith<_$ReservationSectorDataImpl>
  get copyWith => throw _privateConstructorUsedError;
}
