// ignore: depend_on_referenced_packages
import "package:freezed_annotation/freezed_annotation.dart";
import "package:questionnaire/models/user.dart";

part 'answer.freezed.dart';
part 'answer.g.dart';

@freezed
abstract class Answer with _$Answer {
  // ignore: invalid_annotation_target
  @JsonSerializable(fieldRename: FieldRename.snake)
  const factory Answer({
    required final int id,
    required final String body,
    required final User user,
    final int? questionId,
    required final int createdAt,
    final int? updatedAt,
    required final String departmentTo,
  }) = _Answer;

  factory Answer.fromJson(Map<String, Object?> json) => _$AnswerFromJson(json);
}
