// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'time_slot.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

TimeSlot _$TimeSlotFromJson(Map<String, dynamic> json) {
  return _TimeSlot.fromJson(json);
}

/// @nodoc
mixin _$TimeSlot {
  String get id => throw _privateConstructorUsedError;
  String get sessionId => throw _privateConstructorUsedError;
  String? get serviceId => throw _privateConstructorUsedError;
  DateTime get startDateTime => throw _privateConstructorUsedError;
  DateTime get endDateTime => throw _privateConstructorUsedError;
  int get capacityTotal => throw _privateConstructorUsedError;
  int get capacityBooked => throw _privateConstructorUsedError;
  SlotStatus get status => throw _privateConstructorUsedError;

  /// Serializes this TimeSlot to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TimeSlot
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TimeSlotCopyWith<TimeSlot> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TimeSlotCopyWith<$Res> {
  factory $TimeSlotCopyWith(TimeSlot value, $Res Function(TimeSlot) then) =
      _$TimeSlotCopyWithImpl<$Res, TimeSlot>;
  @useResult
  $Res call({
    String id,
    String sessionId,
    String? serviceId,
    DateTime startDateTime,
    DateTime endDateTime,
    int capacityTotal,
    int capacityBooked,
    SlotStatus status,
  });
}

/// @nodoc
class _$TimeSlotCopyWithImpl<$Res, $Val extends TimeSlot>
    implements $TimeSlotCopyWith<$Res> {
  _$TimeSlotCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TimeSlot
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? sessionId = null,
    Object? serviceId = freezed,
    Object? startDateTime = null,
    Object? endDateTime = null,
    Object? capacityTotal = null,
    Object? capacityBooked = null,
    Object? status = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            sessionId: null == sessionId
                ? _value.sessionId
                : sessionId // ignore: cast_nullable_to_non_nullable
                      as String,
            serviceId: freezed == serviceId
                ? _value.serviceId
                : serviceId // ignore: cast_nullable_to_non_nullable
                      as String?,
            startDateTime: null == startDateTime
                ? _value.startDateTime
                : startDateTime // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            endDateTime: null == endDateTime
                ? _value.endDateTime
                : endDateTime // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            capacityTotal: null == capacityTotal
                ? _value.capacityTotal
                : capacityTotal // ignore: cast_nullable_to_non_nullable
                      as int,
            capacityBooked: null == capacityBooked
                ? _value.capacityBooked
                : capacityBooked // ignore: cast_nullable_to_non_nullable
                      as int,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as SlotStatus,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TimeSlotImplCopyWith<$Res>
    implements $TimeSlotCopyWith<$Res> {
  factory _$$TimeSlotImplCopyWith(
    _$TimeSlotImpl value,
    $Res Function(_$TimeSlotImpl) then,
  ) = __$$TimeSlotImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String sessionId,
    String? serviceId,
    DateTime startDateTime,
    DateTime endDateTime,
    int capacityTotal,
    int capacityBooked,
    SlotStatus status,
  });
}

/// @nodoc
class __$$TimeSlotImplCopyWithImpl<$Res>
    extends _$TimeSlotCopyWithImpl<$Res, _$TimeSlotImpl>
    implements _$$TimeSlotImplCopyWith<$Res> {
  __$$TimeSlotImplCopyWithImpl(
    _$TimeSlotImpl _value,
    $Res Function(_$TimeSlotImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TimeSlot
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? sessionId = null,
    Object? serviceId = freezed,
    Object? startDateTime = null,
    Object? endDateTime = null,
    Object? capacityTotal = null,
    Object? capacityBooked = null,
    Object? status = null,
  }) {
    return _then(
      _$TimeSlotImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        sessionId: null == sessionId
            ? _value.sessionId
            : sessionId // ignore: cast_nullable_to_non_nullable
                  as String,
        serviceId: freezed == serviceId
            ? _value.serviceId
            : serviceId // ignore: cast_nullable_to_non_nullable
                  as String?,
        startDateTime: null == startDateTime
            ? _value.startDateTime
            : startDateTime // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        endDateTime: null == endDateTime
            ? _value.endDateTime
            : endDateTime // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        capacityTotal: null == capacityTotal
            ? _value.capacityTotal
            : capacityTotal // ignore: cast_nullable_to_non_nullable
                  as int,
        capacityBooked: null == capacityBooked
            ? _value.capacityBooked
            : capacityBooked // ignore: cast_nullable_to_non_nullable
                  as int,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as SlotStatus,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TimeSlotImpl implements _TimeSlot {
  const _$TimeSlotImpl({
    required this.id,
    required this.sessionId,
    this.serviceId,
    required this.startDateTime,
    required this.endDateTime,
    required this.capacityTotal,
    this.capacityBooked = 0,
    required this.status,
  });

  factory _$TimeSlotImpl.fromJson(Map<String, dynamic> json) =>
      _$$TimeSlotImplFromJson(json);

  @override
  final String id;
  @override
  final String sessionId;
  @override
  final String? serviceId;
  @override
  final DateTime startDateTime;
  @override
  final DateTime endDateTime;
  @override
  final int capacityTotal;
  @override
  @JsonKey()
  final int capacityBooked;
  @override
  final SlotStatus status;

  @override
  String toString() {
    return 'TimeSlot(id: $id, sessionId: $sessionId, serviceId: $serviceId, startDateTime: $startDateTime, endDateTime: $endDateTime, capacityTotal: $capacityTotal, capacityBooked: $capacityBooked, status: $status)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TimeSlotImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.sessionId, sessionId) ||
                other.sessionId == sessionId) &&
            (identical(other.serviceId, serviceId) ||
                other.serviceId == serviceId) &&
            (identical(other.startDateTime, startDateTime) ||
                other.startDateTime == startDateTime) &&
            (identical(other.endDateTime, endDateTime) ||
                other.endDateTime == endDateTime) &&
            (identical(other.capacityTotal, capacityTotal) ||
                other.capacityTotal == capacityTotal) &&
            (identical(other.capacityBooked, capacityBooked) ||
                other.capacityBooked == capacityBooked) &&
            (identical(other.status, status) || other.status == status));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    sessionId,
    serviceId,
    startDateTime,
    endDateTime,
    capacityTotal,
    capacityBooked,
    status,
  );

  /// Create a copy of TimeSlot
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TimeSlotImplCopyWith<_$TimeSlotImpl> get copyWith =>
      __$$TimeSlotImplCopyWithImpl<_$TimeSlotImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TimeSlotImplToJson(this);
  }
}

abstract class _TimeSlot implements TimeSlot {
  const factory _TimeSlot({
    required final String id,
    required final String sessionId,
    final String? serviceId,
    required final DateTime startDateTime,
    required final DateTime endDateTime,
    required final int capacityTotal,
    final int capacityBooked,
    required final SlotStatus status,
  }) = _$TimeSlotImpl;

  factory _TimeSlot.fromJson(Map<String, dynamic> json) =
      _$TimeSlotImpl.fromJson;

  @override
  String get id;
  @override
  String get sessionId;
  @override
  String? get serviceId;
  @override
  DateTime get startDateTime;
  @override
  DateTime get endDateTime;
  @override
  int get capacityTotal;
  @override
  int get capacityBooked;
  @override
  SlotStatus get status;

  /// Create a copy of TimeSlot
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TimeSlotImplCopyWith<_$TimeSlotImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
