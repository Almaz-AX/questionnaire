// ignore: depend_on_referenced_packages
import "package:freezed_annotation/freezed_annotation.dart";
import "package:questionnaire/models/drawing.dart";

part 'drawing_list.freezed.dart';
part 'drawing_list.g.dart';

@freezed
abstract class DrawingList with _$DrawingList {
  // ignore: invalid_annotation_target
  @JsonSerializable(fieldRename: FieldRename.snake)
  const factory DrawingList({
    required String cwd,
    required String breadcrumbs,
    required int total,
    required int page,
    required int perPage,
    required List<Drawing> items
  }) = _DrawingList;
  factory DrawingList.fromJson(Map<String, Object?> json) =>
      _$DrawingListFromJson(json);
}
