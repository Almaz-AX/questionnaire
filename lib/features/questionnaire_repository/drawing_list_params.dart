// ignore_for_file: invalid_annotation_target, constant_identifier_names

// ignore: depend_on_referenced_packages
import "package:freezed_annotation/freezed_annotation.dart";

part 'drawing_list_params.freezed.dart';
part 'drawing_list_params.g.dart';

enum Status { open, closed, canceled }


enum SortBy { name, size, mtime, type }

enum SortDir { asc, desc }

enum Only { files, dirs }

@freezed
abstract class DrawingListParams with _$DrawingListParams {
  @JsonSerializable(fieldRename: FieldRename.snake)
  const factory DrawingListParams({
    @JsonKey(includeIfNull: false) final String? path,
    @JsonKey(includeIfNull: false) final String? q,
    @JsonKey(includeIfNull: false) final SortBy? sortBy,
    @JsonKey(includeIfNull: false) final SortDir? sortDir,
    @JsonKey(includeIfNull: false) final Only? only,
    @Default(1) int page, //max 1000
    @Default(100) int perPage,
  }) = _DrawingListParams;

  factory DrawingListParams.fromJson(Map<String, Object?> json) =>
      _$DrawingListParamsFromJson(json);
}
