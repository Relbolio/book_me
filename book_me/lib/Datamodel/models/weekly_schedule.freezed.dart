// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'weekly_schedule.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

WeeklySchedule _$WeeklyScheduleFromJson(Map<String, dynamic> json) {
  return _WeeklySchedule.fromJson(json);
}

/// @nodoc
mixin _$WeeklySchedule {
  String get id => throw _privateConstructorUsedError;
  String get sessionId => throw _privateConstructorUsedError;
  DayOfWeek get dayOfWeek => throw _privateConstructorUsedError;
  String get startTime => throw _privateConstructorUsedError; // "HH:mm"
  String get endTime => throw _privateConstructorUsedError; // "HH:mm"
  bool get isOpen => throw _privateConstructorUsedError;

  /// Serializes this WeeklySchedule to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WeeklySchedule
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WeeklyScheduleCopyWith<WeeklySchedule> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WeeklyScheduleCopyWith<$Res> {
  factory $WeeklyScheduleCopyWith(
    WeeklySchedule value,
    $Res Function(WeeklySchedule) then,
  ) = _$WeeklyScheduleCopyWithImpl<$Res, WeeklySchedule>;
  @useResult
  $Res call({
    String id,
    String sessionId,
    DayOfWeek dayOfWeek,
    String startTime,
    String endTime,
    bool isOpen,
  });
}

/// @nodoc
class _$WeeklyScheduleCopyWithImpl<$Res, $Val extends WeeklySchedule>
    implements $WeeklyScheduleCopyWith<$Res> {
  _$WeeklyScheduleCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WeeklySchedule
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? sessionId = null,
    Object? dayOfWeek = null,
    Object? startTime = null,
    Object? endTime = null,
    Object? isOpen = null,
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
            dayOfWeek: null == dayOfWeek
                ? _value.dayOfWeek
                : dayOfWeek // ignore: cast_nullable_to_non_nullable
                      as DayOfWeek,
            startTime: null == startTime
                ? _value.startTime
                : startTime // ignore: cast_nullable_to_non_nullable
                      as String,
            endTime: null == endTime
                ? _value.endTime
                : endTime // ignore: cast_nullable_to_non_nullable
                      as String,
            isOpen: null == isOpen
                ? _value.isOpen
                : isOpen // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WeeklyScheduleImplCopyWith<$Res>
    implements $WeeklyScheduleCopyWith<$Res> {
  factory _$$WeeklyScheduleImplCopyWith(
    _$WeeklyScheduleImpl value,
    $Res Function(_$WeeklyScheduleImpl) then,
  ) = __$$WeeklyScheduleImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String sessionId,
    DayOfWeek dayOfWeek,
    String startTime,
    String endTime,
    bool isOpen,
  });
}

/// @nodoc
class __$$WeeklyScheduleImplCopyWithImpl<$Res>
    extends _$WeeklyScheduleCopyWithImpl<$Res, _$WeeklyScheduleImpl>
    implements _$$WeeklyScheduleImplCopyWith<$Res> {
  __$$WeeklyScheduleImplCopyWithImpl(
    _$WeeklyScheduleImpl _value,
    $Res Function(_$WeeklyScheduleImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WeeklySchedule
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? sessionId = null,
    Object? dayOfWeek = null,
    Object? startTime = null,
    Object? endTime = null,
    Object? isOpen = null,
  }) {
    return _then(
      _$WeeklyScheduleImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        sessionId: null == sessionId
            ? _value.sessionId
            : sessionId // ignore: cast_nullable_to_non_nullable
                  as String,
        dayOfWeek: null == dayOfWeek
            ? _value.dayOfWeek
            : dayOfWeek // ignore: cast_nullable_to_non_nullable
                  as DayOfWeek,
        startTime: null == startTime
            ? _value.startTime
            : startTime // ignore: cast_nullable_to_non_nullable
                  as String,
        endTime: null == endTime
            ? _value.endTime
            : endTime // ignore: cast_nullable_to_non_nullable
                  as String,
        isOpen: null == isOpen
            ? _value.isOpen
            : isOpen // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$WeeklyScheduleImpl implements _WeeklySchedule {
  const _$WeeklyScheduleImpl({
    required this.id,
    required this.sessionId,
    required this.dayOfWeek,
    required this.startTime,
    required this.endTime,
    this.isOpen = true,
  });

  factory _$WeeklyScheduleImpl.fromJson(Map<String, dynamic> json) =>
      _$$WeeklyScheduleImplFromJson(json);

  @override
  final String id;
  @override
  final String sessionId;
  @override
  final DayOfWeek dayOfWeek;
  @override
  final String startTime;
  // "HH:mm"
  @override
  final String endTime;
  // "HH:mm"
  @override
  @JsonKey()
  final bool isOpen;

  @override
  String toString() {
    return 'WeeklySchedule(id: $id, sessionId: $sessionId, dayOfWeek: $dayOfWeek, startTime: $startTime, endTime: $endTime, isOpen: $isOpen)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WeeklyScheduleImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.sessionId, sessionId) ||
                other.sessionId == sessionId) &&
            (identical(other.dayOfWeek, dayOfWeek) ||
                other.dayOfWeek == dayOfWeek) &&
            (identical(other.startTime, startTime) ||
                other.startTime == startTime) &&
            (identical(other.endTime, endTime) || other.endTime == endTime) &&
            (identical(other.isOpen, isOpen) || other.isOpen == isOpen));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    sessionId,
    dayOfWeek,
    startTime,
    endTime,
    isOpen,
  );

  /// Create a copy of WeeklySchedule
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WeeklyScheduleImplCopyWith<_$WeeklyScheduleImpl> get copyWith =>
      __$$WeeklyScheduleImplCopyWithImpl<_$WeeklyScheduleImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$WeeklyScheduleImplToJson(this);
  }
}

abstract class _WeeklySchedule implements WeeklySchedule {
  const factory _WeeklySchedule({
    required final String id,
    required final String sessionId,
    required final DayOfWeek dayOfWeek,
    required final String startTime,
    required final String endTime,
    final bool isOpen,
  }) = _$WeeklyScheduleImpl;

  factory _WeeklySchedule.fromJson(Map<String, dynamic> json) =
      _$WeeklyScheduleImpl.fromJson;

  @override
  String get id;
  @override
  String get sessionId;
  @override
  DayOfWeek get dayOfWeek;
  @override
  String get startTime; // "HH:mm"
  @override
  String get endTime; // "HH:mm"
  @override
  bool get isOpen;

  /// Create a copy of WeeklySchedule
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WeeklyScheduleImplCopyWith<_$WeeklyScheduleImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
