// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'response_questions.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ResponseQuestions _$ResponseQuestionsFromJson(Map<String, dynamic> json) =>
    _ResponseQuestions(
      totalRows: (json['total_rows'] as num).toInt(),
      items:
          (json['items'] as List<dynamic>)
              .map((e) => Question.fromJson(e as Map<String, dynamic>))
              .toList(),
    );

Map<String, dynamic> _$ResponseQuestionsToJson(_ResponseQuestions instance) =>
    <String, dynamic>{
      'total_rows': instance.totalRows,
      'items': instance.items,
    };
