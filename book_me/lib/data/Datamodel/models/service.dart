import 'package:freezed_annotation/freezed_annotation.dart';

part 'service.freezed.dart';
part 'service.g.dart';

@freezed
abstract class Service with _$Service {
  const factory Service({
    required String id,
    required String sessionId,
    required String name,
    String? description,
    int? durationMinutes,
    int? priceInFCFA,
    @Default(0) int displayOrder,
    @Default(true) bool isActive,
    Map<String, dynamic>? sectorData,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _Service;

  factory Service.fromJson(Map<String, dynamic> json) =>
      _$ServiceFromJson(json);
}
