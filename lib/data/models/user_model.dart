import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_model.freezed.dart';
part 'user_model.g.dart';

@freezed
class UserModel with _$UserModel {
  const factory UserModel({
    required String id,
    required String name,
    String? email,
    String? phone,
    String? password,
    String? avatarUrl,
    @Default('user') String role,
    @Default(false) bool isPremium,
    DateTime? premiumExpiresAt,
    String? fcmToken,
    String? onesignalId,
    @Default({}) Map<String, dynamic> preferences,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);
}
