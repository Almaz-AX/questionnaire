// ignore_for_file: depend_on_referenced_packages

import "package:freezed_annotation/freezed_annotation.dart";

part 'drawing.freezed.dart';
part 'drawing.g.dart';

@freezed
abstract class Drawing with _$Drawing {
  // ignore: invalid_annotation_target
  @JsonSerializable(fieldRename: FieldRename.snake)
  const factory Drawing({
    required String name,
    required bool isDir,
    required int size,
    required int mtime,
    required String mtimeH,
    required String ext,
    required String path,
    String? viewUrl,
    String? downloadUrl
  }) = _Drawing;
  factory Drawing.fromJson(Map<String, Object?> json) =>
      _$DrawingFromJson(json);
}
