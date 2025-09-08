// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'question.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Question _$QuestionFromJson(Map<String, dynamic> json) => _Question(
  id: (json['id'] as num).toInt(),
  rowNumber: (json['row_number'] as num).toInt(),
  body: json['body'] as String,
  departmentFrom: json['department_from'] as String,
  departmentTo: json['department_to'] as String,
  status: json['status'] as String,
  createdAt: (json['created_at'] as num?)?.toInt(),
  updatedAt: (json['updated_at'] as num?)?.toInt(),
  tagName: json['tag_name'] as String,
  productInfo: Product.fromJson(json['product_info'] as Map<String, dynamic>),
  userInfo: User.fromJson(json['user_info'] as Map<String, dynamic>),
  answers:
      (json['answers'] as List<dynamic>?)
          ?.map((e) => Answer.fromJson(e as Map<String, dynamic>))
          .toList(),
);

Map<String, dynamic> _$QuestionToJson(_Question instance) => <String, dynamic>{
  'id': instance.id,
  'row_number': instance.rowNumber,
  'body': instance.body,
  'department_from': instance.departmentFrom,
  'department_to': instance.departmentTo,
  'status': instance.status,
  'created_at': instance.createdAt,
  'updated_at': instance.updatedAt,
  'tag_name': instance.tagName,
  'product_info': instance.productInfo,
  'user_info': instance.userInfo,
  'answers': instance.answers,
};
