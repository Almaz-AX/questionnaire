// ignore: depend_on_referenced_packages
import "package:freezed_annotation/freezed_annotation.dart";


part 'product.freezed.dart';
part 'product.g.dart';

@freezed
abstract class Product with _$Product {
  // ignore: invalid_annotation_target
  @JsonSerializable(
    fieldRename: FieldRename.snake)
  const factory Product({
    required int id,
    required String name,
    required int number,
    int? createdAt
  }) = _Product;

  factory Product.fromJson(Map<String, Object?> json) => _$ProductFromJson(json);
  
}
