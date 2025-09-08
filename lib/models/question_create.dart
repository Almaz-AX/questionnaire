// ignore: depend_on_referenced_packages
import "package:freezed_annotation/freezed_annotation.dart";

part 'question_create.freezed.dart';
part 'question_create.g.dart';

@freezed
abstract class QuestionCreate with _$QuestionCreate {
  // ignore: invalid_annotation_target
  @JsonSerializable(fieldRename: FieldRename.snake)
  const factory QuestionCreate({
    required final String title,
    required final String body,
    required final int departmentFrom,
    required final int departmentTo,
    @Default('open') final String status,
    required final int userId,
    required final int productId,
    required final int tagId
  }) = _QuestionCreate;
  factory QuestionCreate.fromJson(Map<String, Object?> json) =>
      _$QuestionCreateFromJson(json);
}
