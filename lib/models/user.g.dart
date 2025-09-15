// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_User _$UserFromJson(Map<String, dynamic> json) => _User(
  id: (json['id'] as num).toInt(),
  firstName: json['first_name'] as String,
  lastName: json['last_name'] as String,
  middleName: json['middle_name'] as String,
  username: json['username'] as String,
  email: json['email'] as String,
  isFreeze: json['is_freeze'] as bool?,
  roleId: (json['role_id'] as num?)?.toInt(),
  role:
      json['role'] == null
          ? null
          : Role.fromJson(json['role'] as Map<String, dynamic>),
  departmentFrom: json['department_from'] as String?,
  departmentId: (json['department_id'] as num?)?.toInt(),
  department:
      json['department'] == null
          ? null
          : Department.fromJson(json['department'] as Map<String, dynamic>),
);

Map<String, dynamic> _$UserToJson(_User instance) => <String, dynamic>{
  'id': instance.id,
  'first_name': instance.firstName,
  'last_name': instance.lastName,
  'middle_name': instance.middleName,
  'username': instance.username,
  'email': instance.email,
  'is_freeze': instance.isFreeze,
  'role_id': instance.roleId,
  'role': instance.role,
  'department_from': instance.departmentFrom,
  'department_id': instance.departmentId,
  'department': instance.department,
};

_Role _$RoleFromJson(Map<String, dynamic> json) =>
    _Role(id: (json['id'] as num).toInt(), name: json['name'] as String);

Map<String, dynamic> _$RoleToJson(_Role instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
};
