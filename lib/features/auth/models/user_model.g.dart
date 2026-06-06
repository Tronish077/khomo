// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserModel _$UserModelFromJson(Map<String, dynamic> json) => _UserModel(
  id: json['id'] as String,
  role: $enumDecode(_$UserRoleEnumMap, json['role']),
  email: json['email'] as String,
  name: json['name'] as String,
  avatarUrl: json['avatarUrl'] as String?,
  phone: json['phone'] as String,
);

Map<String, dynamic> _$UserModelToJson(_UserModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'role': _$UserRoleEnumMap[instance.role]!,
      'email': instance.email,
      'name': instance.name,
      'avatarUrl': instance.avatarUrl,
      'phone': instance.phone,
    };

const _$UserRoleEnumMap = {
  UserRole.consumer: 'consumer',
  UserRole.producer: 'producer',
  UserRole.admin: 'admin',
};
