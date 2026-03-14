import 'package:freezed_annotation/freezed_annotation.dart';
import '../enums/enums.dart';

part '../../../../Datamodel/models/session.freezed.dart';
part '../../../../Datamodel/models/session.g.dart';

@freezed
class Session with _$Session {
  const factory Session({
    required String id,
    required String creatorId,
    required String name,
    String? description,
    String? coverImageUrl,
    required Sector sector,
    required SessionVisibility visibility,
    required SessionStatus status,
    String? uniqueUrl,
    String? qrCodeUrl,
    required ReservationType reservationType,
    @Default(1) int capacityPerSlot,
    required ConfirmationMode confirmationMode,
    @Default(24) int cancellationPolicyHours,
    @Default(false) bool isRecurrent,
    String? recurrencePattern,
    required DateTime createdAt,
    DateTime? publishedAt,
    required DateTime updatedAt,
  }) = _Session;

  factory Session.fromJson(Map<String, dynamic> json) =>
      _$SessionFromJson(json);
}
