// ignore: depend_on_referenced_packages
import "package:freezed_annotation/freezed_annotation.dart";
import "package:questionnaire/models/answer.dart";
import "package:questionnaire/models/product.dart";
import "package:questionnaire/models/user.dart";

part 'question.freezed.dart';
part 'question.g.dart';

@freezed
abstract class Question with _$Question {
  // ignore: invalid_annotation_target
  @JsonSerializable(fieldRename: FieldRename.snake)
  const factory Question({
    required final int id,
    required final int rowNumber,
    required final String body,
    required final String departmentFrom,
    required final String departmentTo,
    required final String status,
    final int? createdAt,
    final int? updatedAt,
    required final String tagName,
    required final Product productInfo,
    required final User userInfo,
    final List<Answer>? answers,
  }) = _Question;

  factory Question.fromJson(Map<String, Object?> json) => _$QuestionFromJson(json);
}
