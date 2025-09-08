// ignore: depend_on_referenced_packages
import "package:freezed_annotation/freezed_annotation.dart";

part 'answer_create.freezed.dart';
part 'answer_create.g.dart';

@freezed
abstract class AnswerCreate with _$AnswerCreate {
  // ignore: invalid_annotation_target
  @JsonSerializable(fieldRename: FieldRename.snake)
  const factory AnswerCreate({
    required final String body,
    required final int departmentTo,
    required final int questionId,
    required final int userId,
  }) = _AnswerCreate;
  factory AnswerCreate.fromJson(Map<String, Object?> json) =>
      _$AnswerCreateFromJson(json);
}
