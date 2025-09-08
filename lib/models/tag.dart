// ignore: depend_on_referenced_packages
import "package:freezed_annotation/freezed_annotation.dart";

part 'tag.freezed.dart';
part 'tag.g.dart';

@freezed
abstract class Tag with _$Tag {
  const factory Tag({
    required final int value,
    required final String label,
  }) = _Tag;

  factory Tag.fromJson(Map<String, Object?> json) => _$TagFromJson(json);
}