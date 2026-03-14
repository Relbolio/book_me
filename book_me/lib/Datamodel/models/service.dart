import 'package:freezed_annotation/freezed_annotation.dart';

part '../../../../Datamodel/models/service.freezed.dart';
part '../../../../Datamodel/models/service.g.dart';

@freezed
class Service with _$Service {
  const factory Service({
    required String id,
    required String sessionId,
    required String name,
    String? description,
    required int durationMinutes,
    @Default(0) int priceInFCFA,
    @Default(0) int displayOrder,
    @Default(true) bool isActive,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _Service;

  factory Service.fromJson(Map<String, dynamic> json) =>
      _$ServiceFromJson(json);
}
