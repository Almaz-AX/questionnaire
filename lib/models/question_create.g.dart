// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'question_create.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_QuestionCreate _$QuestionCreateFromJson(Map<String, dynamic> json) =>
    _QuestionCreate(
      title: json['title'] as String,
      body: json['body'] as String,
      departmentFrom: (json['department_from'] as num).toInt(),
      departmentTo: (json['department_to'] as num).toInt(),
      status: json['status'] as String? ?? 'open',
      userId: (json['user_id'] as num).toInt(),
      productId: (json['product_id'] as num).toInt(),
      tagId: (json['tag_id'] as num).toInt(),
    );

Map<String, dynamic> _$QuestionCreateToJson(_QuestionCreate instance) =>
    <String, dynamic>{
      'title': instance.title,
      'body': instance.body,
      'department_from': instance.departmentFrom,
      'department_to': instance.departmentTo,
      'status': instance.status,
      'user_id': instance.userId,
      'product_id': instance.productId,
      'tag_id': instance.tagId,
    };
