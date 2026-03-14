// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'session.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

Session _$SessionFromJson(Map<String, dynamic> json) {
  return _Session.fromJson(json);
}

/// @nodoc
mixin _$Session {
  String get id => throw _privateConstructorUsedError;
  String get creatorId => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  String? get coverImageUrl => throw _privateConstructorUsedError;
  Sector get sector => throw _privateConstructorUsedError;
  SessionVisibility get visibility => throw _privateConstructorUsedError;
  SessionStatus get status => throw _privateConstructorUsedError;
  String? get uniqueUrl => throw _privateConstructorUsedError;
  String? get qrCodeUrl => throw _privateConstructorUsedError;
  ReservationType get reservationType => throw _privateConstructorUsedError;
  int get capacityPerSlot => throw _privateConstructorUsedError;
  ConfirmationMode get confirmationMode => throw _privateConstructorUsedError;
  int get cancellationPolicyHours => throw _privateConstructorUsedError;
  bool get isRecurrent => throw _privateConstructorUsedError;
  String? get recurrencePattern => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  DateTime? get publishedAt => throw _privateConstructorUsedError;
  DateTime get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this Session to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Session
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SessionCopyWith<Session> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SessionCopyWith<$Res> {
  factory $SessionCopyWith(Session value, $Res Function(Session) then) =
      _$SessionCopyWithImpl<$Res, Session>;
  @useResult
  $Res call({
    String id,
    String creatorId,
    String name,
    String? description,
    String? coverImageUrl,
    Sector sector,
    SessionVisibility visibility,
    SessionStatus status,
    String? uniqueUrl,
    String? qrCodeUrl,
    ReservationType reservationType,
    int capacityPerSlot,
    ConfirmationMode confirmationMode,
    int cancellationPolicyHours,
    bool isRecurrent,
    String? recurrencePattern,
    DateTime createdAt,
    DateTime? publishedAt,
    DateTime updatedAt,
  });
}

/// @nodoc
class _$SessionCopyWithImpl<$Res, $Val extends Session>
    implements $SessionCopyWith<$Res> {
  _$SessionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Session
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? creatorId = null,
    Object? name = null,
    Object? description = freezed,
    Object? coverImageUrl = freezed,
    Object? sector = null,
    Object? visibility = null,
    Object? status = null,
    Object? uniqueUrl = freezed,
    Object? qrCodeUrl = freezed,
    Object? reservationType = null,
    Object? capacityPerSlot = null,
    Object? confirmationMode = null,
    Object? cancellationPolicyHours = null,
    Object? isRecurrent = null,
    Object? recurrencePattern = freezed,
    Object? createdAt = null,
    Object? publishedAt = freezed,
    Object? updatedAt = null,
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
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            description: freezed == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String?,
            coverImageUrl: freezed == coverImageUrl
                ? _value.coverImageUrl
                : coverImageUrl // ignore: cast_nullable_to_non_nullable
                      as String?,
            sector: null == sector
                ? _value.sector
                : sector // ignore: cast_nullable_to_non_nullable
                      as Sector,
            visibility: null == visibility
                ? _value.visibility
                : visibility // ignore: cast_nullable_to_non_nullable
                      as SessionVisibility,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as SessionStatus,
            uniqueUrl: freezed == uniqueUrl
                ? _value.uniqueUrl
                : uniqueUrl // ignore: cast_nullable_to_non_nullable
                      as String?,
            qrCodeUrl: freezed == qrCodeUrl
                ? _value.qrCodeUrl
                : qrCodeUrl // ignore: cast_nullable_to_non_nullable
                      as String?,
            reservationType: null == reservationType
                ? _value.reservationType
                : reservationType // ignore: cast_nullable_to_non_nullable
                      as ReservationType,
            capacityPerSlot: null == capacityPerSlot
                ? _value.capacityPerSlot
                : capacityPerSlot // ignore: cast_nullable_to_non_nullable
                      as int,
            confirmationMode: null == confirmationMode
                ? _value.confirmationMode
                : confirmationMode // ignore: cast_nullable_to_non_nullable
                      as ConfirmationMode,
            cancellationPolicyHours: null == cancellationPolicyHours
                ? _value.cancellationPolicyHours
                : cancellationPolicyHours // ignore: cast_nullable_to_non_nullable
                      as int,
            isRecurrent: null == isRecurrent
                ? _value.isRecurrent
                : isRecurrent // ignore: cast_nullable_to_non_nullable
                      as bool,
            recurrencePattern: freezed == recurrencePattern
                ? _value.recurrencePattern
                : recurrencePattern // ignore: cast_nullable_to_non_nullable
                      as String?,
            createdAt: null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            publishedAt: freezed == publishedAt
                ? _value.publishedAt
                : publishedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            updatedAt: null == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SessionImplCopyWith<$Res> implements $SessionCopyWith<$Res> {
  factory _$$SessionImplCopyWith(
    _$SessionImpl value,
    $Res Function(_$SessionImpl) then,
  ) = __$$SessionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String creatorId,
    String name,
    String? description,
    String? coverImageUrl,
    Sector sector,
    SessionVisibility visibility,
    SessionStatus status,
    String? uniqueUrl,
    String? qrCodeUrl,
    ReservationType reservationType,
    int capacityPerSlot,
    ConfirmationMode confirmationMode,
    int cancellationPolicyHours,
    bool isRecurrent,
    String? recurrencePattern,
    DateTime createdAt,
    DateTime? publishedAt,
    DateTime updatedAt,
  });
}

/// @nodoc
class __$$SessionImplCopyWithImpl<$Res>
    extends _$SessionCopyWithImpl<$Res, _$SessionImpl>
    implements _$$SessionImplCopyWith<$Res> {
  __$$SessionImplCopyWithImpl(
    _$SessionImpl _value,
    $Res Function(_$SessionImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Session
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? creatorId = null,
    Object? name = null,
    Object? description = freezed,
    Object? coverImageUrl = freezed,
    Object? sector = null,
    Object? visibility = null,
    Object? status = null,
    Object? uniqueUrl = freezed,
    Object? qrCodeUrl = freezed,
    Object? reservationType = null,
    Object? capacityPerSlot = null,
    Object? confirmationMode = null,
    Object? cancellationPolicyHours = null,
    Object? isRecurrent = null,
    Object? recurrencePattern = freezed,
    Object? createdAt = null,
    Object? publishedAt = freezed,
    Object? updatedAt = null,
  }) {
    return _then(
      _$SessionImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        creatorId: null == creatorId
            ? _value.creatorId
            : creatorId // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        description: freezed == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        coverImageUrl: freezed == coverImageUrl
            ? _value.coverImageUrl
            : coverImageUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        sector: null == sector
            ? _value.sector
            : sector // ignore: cast_nullable_to_non_nullable
                  as Sector,
        visibility: null == visibility
            ? _value.visibility
            : visibility // ignore: cast_nullable_to_non_nullable
                  as SessionVisibility,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as SessionStatus,
        uniqueUrl: freezed == uniqueUrl
            ? _value.uniqueUrl
            : uniqueUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        qrCodeUrl: freezed == qrCodeUrl
            ? _value.qrCodeUrl
            : qrCodeUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        reservationType: null == reservationType
            ? _value.reservationType
            : reservationType // ignore: cast_nullable_to_non_nullable
                  as ReservationType,
        capacityPerSlot: null == capacityPerSlot
            ? _value.capacityPerSlot
            : capacityPerSlot // ignore: cast_nullable_to_non_nullable
                  as int,
        confirmationMode: null == confirmationMode
            ? _value.confirmationMode
            : confirmationMode // ignore: cast_nullable_to_non_nullable
                  as ConfirmationMode,
        cancellationPolicyHours: null == cancellationPolicyHours
            ? _value.cancellationPolicyHours
            : cancellationPolicyHours // ignore: cast_nullable_to_non_nullable
                  as int,
        isRecurrent: null == isRecurrent
            ? _value.isRecurrent
            : isRecurrent // ignore: cast_nullable_to_non_nullable
                  as bool,
        recurrencePattern: freezed == recurrencePattern
            ? _value.recurrencePattern
            : recurrencePattern // ignore: cast_nullable_to_non_nullable
                  as String?,
        createdAt: null == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        publishedAt: freezed == publishedAt
            ? _value.publishedAt
            : publishedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        updatedAt: null == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SessionImpl implements _Session {
  const _$SessionImpl({
    required this.id,
    required this.creatorId,
    required this.name,
    this.description,
    this.coverImageUrl,
    required this.sector,
    required this.visibility,
    required this.status,
    this.uniqueUrl,
    this.qrCodeUrl,
    required this.reservationType,
    this.capacityPerSlot = 1,
    required this.confirmationMode,
    this.cancellationPolicyHours = 24,
    this.isRecurrent = false,
    this.recurrencePattern,
    required this.createdAt,
    this.publishedAt,
    required this.updatedAt,
  });

  factory _$SessionImpl.fromJson(Map<String, dynamic> json) =>
      _$$SessionImplFromJson(json);

  @override
  final String id;
  @override
  final String creatorId;
  @override
  final String name;
  @override
  final String? description;
  @override
  final String? coverImageUrl;
  @override
  final Sector sector;
  @override
  final SessionVisibility visibility;
  @override
  final SessionStatus status;
  @override
  final String? uniqueUrl;
  @override
  final String? qrCodeUrl;
  @override
  final ReservationType reservationType;
  @override
  @JsonKey()
  final int capacityPerSlot;
  @override
  final ConfirmationMode confirmationMode;
  @override
  @JsonKey()
  final int cancellationPolicyHours;
  @override
  @JsonKey()
  final bool isRecurrent;
  @override
  final String? recurrencePattern;
  @override
  final DateTime createdAt;
  @override
  final DateTime? publishedAt;
  @override
  final DateTime updatedAt;

  @override
  String toString() {
    return 'Session(id: $id, creatorId: $creatorId, name: $name, description: $description, coverImageUrl: $coverImageUrl, sector: $sector, visibility: $visibility, status: $status, uniqueUrl: $uniqueUrl, qrCodeUrl: $qrCodeUrl, reservationType: $reservationType, capacityPerSlot: $capacityPerSlot, confirmationMode: $confirmationMode, cancellationPolicyHours: $cancellationPolicyHours, isRecurrent: $isRecurrent, recurrencePattern: $recurrencePattern, createdAt: $createdAt, publishedAt: $publishedAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SessionImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.creatorId, creatorId) ||
                other.creatorId == creatorId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.coverImageUrl, coverImageUrl) ||
                other.coverImageUrl == coverImageUrl) &&
            (identical(other.sector, sector) || other.sector == sector) &&
            (identical(other.visibility, visibility) ||
                other.visibility == visibility) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.uniqueUrl, uniqueUrl) ||
                other.uniqueUrl == uniqueUrl) &&
            (identical(other.qrCodeUrl, qrCodeUrl) ||
                other.qrCodeUrl == qrCodeUrl) &&
            (identical(other.reservationType, reservationType) ||
                other.reservationType == reservationType) &&
            (identical(other.capacityPerSlot, capacityPerSlot) ||
                other.capacityPerSlot == capacityPerSlot) &&
            (identical(other.confirmationMode, confirmationMode) ||
                other.confirmationMode == confirmationMode) &&
            (identical(
                  other.cancellationPolicyHours,
                  cancellationPolicyHours,
                ) ||
                other.cancellationPolicyHours == cancellationPolicyHours) &&
            (identical(other.isRecurrent, isRecurrent) ||
                other.isRecurrent == isRecurrent) &&
            (identical(other.recurrencePattern, recurrencePattern) ||
                other.recurrencePattern == recurrencePattern) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.publishedAt, publishedAt) ||
                other.publishedAt == publishedAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    id,
    creatorId,
    name,
    description,
    coverImageUrl,
    sector,
    visibility,
    status,
    uniqueUrl,
    qrCodeUrl,
    reservationType,
    capacityPerSlot,
    confirmationMode,
    cancellationPolicyHours,
    isRecurrent,
    recurrencePattern,
    createdAt,
    publishedAt,
    updatedAt,
  ]);

  /// Create a copy of Session
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SessionImplCopyWith<_$SessionImpl> get copyWith =>
      __$$SessionImplCopyWithImpl<_$SessionImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SessionImplToJson(this);
  }
}

abstract class _Session implements Session {
  const factory _Session({
    required final String id,
    required final String creatorId,
    required final String name,
    final String? description,
    final String? coverImageUrl,
    required final Sector sector,
    required final SessionVisibility visibility,
    required final SessionStatus status,
    final String? uniqueUrl,
    final String? qrCodeUrl,
    required final ReservationType reservationType,
    final int capacityPerSlot,
    required final ConfirmationMode confirmationMode,
    final int cancellationPolicyHours,
    final bool isRecurrent,
    final String? recurrencePattern,
    required final DateTime createdAt,
    final DateTime? publishedAt,
    required final DateTime updatedAt,
  }) = _$SessionImpl;

  factory _Session.fromJson(Map<String, dynamic> json) = _$SessionImpl.fromJson;

  @override
  String get id;
  @override
  String get creatorId;
  @override
  String get name;
  @override
  String? get description;
  @override
  String? get coverImageUrl;
  @override
  Sector get sector;
  @override
  SessionVisibility get visibility;
  @override
  SessionStatus get status;
  @override
  String? get uniqueUrl;
  @override
  String? get qrCodeUrl;
  @override
  ReservationType get reservationType;
  @override
  int get capacityPerSlot;
  @override
  ConfirmationMode get confirmationMode;
  @override
  int get cancellationPolicyHours;
  @override
  bool get isRecurrent;
  @override
  String? get recurrencePattern;
  @override
  DateTime get createdAt;
  @override
  DateTime? get publishedAt;
  @override
  DateTime get updatedAt;

  /// Create a copy of Session
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SessionImplCopyWith<_$SessionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
