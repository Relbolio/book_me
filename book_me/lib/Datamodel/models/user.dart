import 'package:freezed_annotation/freezed_annotation.dart';
import '../enums/enums.dart';

part '../../../../Datamodel/models/user.freezed.dart';
part '../../../../Datamodel/models/user.g.dart';

@freezed
class User with _$User {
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
    String? fcmToken,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _User;

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
}
