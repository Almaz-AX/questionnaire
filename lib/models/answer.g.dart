// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'answer.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Answer _$AnswerFromJson(Map<String, dynamic> json) => _Answer(
  id: (json['id'] as num).toInt(),
  body: json['body'] as String,
  user: User.fromJson(json['user'] as Map<String, dynamic>),
  questionId: (json['question_id'] as num?)?.toInt(),
  createdAt: (json['created_at'] as num).toInt(),
  updatedAt: (json['updated_at'] as num?)?.toInt(),
  departmentTo: json['department_to'] as String,
);

Map<String, dynamic> _$AnswerToJson(_Answer instance) => <String, dynamic>{
  'id': instance.id,
  'body': instance.body,
  'user': instance.user,
  'question_id': instance.questionId,
  'created_at': instance.createdAt,
  'updated_at': instance.updatedAt,
  'department_to': instance.departmentTo,
};
