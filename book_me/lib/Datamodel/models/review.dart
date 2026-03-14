import 'package:freezed_annotation/freezed_annotation.dart';

part '../../../../Datamodel/models/review.freezed.dart';
part '../../../../Datamodel/models/review.g.dart';

@freezed
class Review with _$Review {
  const factory Review({
    required String id,
    required String reservationId, // unique
    required String reviewerId,
    required String creatorId,
    required String sessionId,
    required int rating, // 1-5
    String? comment, // max 500 chars
    required DateTime createdAt,
  }) = _Review;

  factory Review.fromJson(Map<String, dynamic> json) => _$ReviewFromJson(json);
}
