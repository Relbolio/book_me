import 'package:freezed_annotation/freezed_annotation.dart';
import '../enums/enums.dart';

part 'user.freezed.dart';
part 'user.g.dart';

@freezed
abstract class User with _$User {
  const factory User({
    required String id,
    String? email,
    String? phone,
    required String firstName,
    required String lastName,
    required UserRole role,
    required AuthProvider authProvider,
    String? profilePhotoUrl,
    @Default(false) bool emailVerified,
    @Default(false) bool phoneVerified,
    @Default(false) bool onboardingCompleted,
    @Default(false) bool roleSelected,
    String? fcmToken,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _User;

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
}
