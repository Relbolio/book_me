import 'package:freezed_annotation/freezed_annotation.dart';
import '../enums/enums.dart';

part 'creator_profile.freezed.dart';
part 'creator_profile.g.dart';

@freezed
abstract class CreatorProfile with _$CreatorProfile {
  const factory CreatorProfile({
    required String id,
    required String userId,
    required String businessName,
    String? businessDescription,
    String? businessLogoUrl,
    required Sector sector,
    String? physicalAddress,
    String? defaultVisioLink,
    @Default(0.0) double averageRating,
    @Default(0) int totalReviews,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _CreatorProfile;

  factory CreatorProfile.fromJson(Map<String, dynamic> json) =>
      _$CreatorProfileFromJson(json);
}
