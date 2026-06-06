import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_model.freezed.dart';
part 'user_model.g.dart';

enum UserRole {
  consumer,
  producer,
  admin,
}

@freezed
abstract class UserModel with _$UserModel {
  const factory UserModel({
    required String id,
    required UserRole role,
    required String email,
    required String name,
    String? avatarUrl,
    required String phone,
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);

}