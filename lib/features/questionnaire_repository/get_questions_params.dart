// ignore: depend_on_referenced_packages
// ignore_for_file: invalid_annotation_target, constant_identifier_names

import "package:freezed_annotation/freezed_annotation.dart";

part 'get_questions_params.freezed.dart';
part 'get_questions_params.g.dart';

enum Status{
  open,
  closed,
  canceled;
}

enum SortBy{
  product_name,
  product_number,
  department_from,
  created_at;
}

enum SortDir{
  asc,
  desc,
  date_from
}

@freezed
abstract class GetQuestionsParams with _$GetQuestionsParams {
  @JsonSerializable(fieldRename: FieldRename.snake)
  const factory GetQuestionsParams({
    @JsonKey(includeIfNull: false)
    final int? userId,
    @JsonKey(includeIfNull: false)
    final int? departmentId,
    @Default(5) int limit, //max 100
    @Default(0) int offset,
    @JsonKey(includeIfNull: false)
    final String? productName,
    @JsonKey(includeIfNull: false)
    final int? productNumber,
    @JsonKey(includeIfNull: false)
    final String? departmentFrom,
    @JsonKey(includeIfNull: false)
    final String? authorFio,
    @JsonKey(includeIfNull: false)
    final Status? status,
    @JsonKey(includeIfNull: false)
    final SortBy? sortBy,
    @JsonKey(includeIfNull: false)
    final SortDir? sortDir,
    @JsonKey(includeIfNull: false)
    final int? dateFrom,
    @JsonKey(includeIfNull: false)
    final int? dateTo,
  }) = _GetQuestionsParams;

  factory GetQuestionsParams.fromJson(Map<String, Object?> json) =>
      _$GetQuestionsParamsFromJson(json);
}


