import 'package:questionnaire/models/question.dart';
// ignore: depend_on_referenced_packages
import "package:freezed_annotation/freezed_annotation.dart";
part 'response_questions.freezed.dart';
part 'response_questions.g.dart';

@freezed
abstract class ResponseQuestions with _$ResponseQuestions {
  // ignore: invalid_annotation_target
  @JsonSerializable(fieldRename: FieldRename.snake)
  const factory ResponseQuestions({
    required final int totalRows,
    required final List<Question> items,
  }) = _ResponseQuestions;

  factory ResponseQuestions.fromJson(Map<String, Object?> json) => _$ResponseQuestionsFromJson(json);
}
