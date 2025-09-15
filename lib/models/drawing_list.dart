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
    required List<Breadcrumb> breadcrumbs,
    required int total,
    required int page,
    required int perPage,
    required List<Drawing> items
  }) = _DrawingList;
  factory DrawingList.fromJson(Map<String, Object?> json) =>
      _$DrawingListFromJson(json);
}

@freezed
abstract class Breadcrumb with _$Breadcrumb {
  const factory Breadcrumb({
    required String label,
    required String path,
  }) = _Breadcrumb;
  factory Breadcrumb.fromJson(Map<String, Object?> json) =>
      _$BreadcrumbFromJson(json);
}