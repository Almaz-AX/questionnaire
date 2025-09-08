// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'answer_create.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AnswerCreate _$AnswerCreateFromJson(Map<String, dynamic> json) =>
    _AnswerCreate(
      body: json['body'] as String,
      departmentTo: (json['department_to'] as num).toInt(),
      questionId: (json['question_id'] as num).toInt(),
      userId: (json['user_id'] as num).toInt(),
    );

Map<String, dynamic> _$AnswerCreateToJson(_AnswerCreate instance) =>
    <String, dynamic>{
      'body': instance.body,
      'department_to': instance.departmentTo,
      'question_id': instance.questionId,
      'user_id': instance.userId,
    };
