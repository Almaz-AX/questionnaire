// ignore: depend_on_referenced_packages
import "package:freezed_annotation/freezed_annotation.dart";
import "package:questionnaire/models/department.dart";

part 'user.freezed.dart';
part 'user.g.dart';

@freezed
abstract class User with _$User {
  // ignore: invalid_annotation_target
  @JsonSerializable(fieldRename: FieldRename.snake)
  const factory User({
    required int id,
    required String firstName,
    required String lastName,
    required String middleName,
    required String username,
    required String email,
    bool? isFreeze,
    int? roleId,
    Role? role,
    String? departmentFrom,
    Department? department
  }) = _User;

  factory User.fromJson(Map<String, Object?> json) => _$UserFromJson(json);
}

@freezed
abstract class Role with _$Role {
  const factory Role({required int id, required String name}) = _Role;

  factory Role.fromJson(Map<String, Object?> json) => _$RoleFromJson(json);

}
