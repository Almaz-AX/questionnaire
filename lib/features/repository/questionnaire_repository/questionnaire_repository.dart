import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:questionnaire/features/repository/questionnaire_repository/drawing_list_params.dart';
import 'package:questionnaire/models/answer_create.dart';
import 'package:questionnaire/models/drawing_list.dart';
import 'package:questionnaire/models/question_create.dart';
import 'package:questionnaire/models/response_questions.dart';

import '../../../models/department.dart';
import '../../../models/product.dart';
import '../../../models/question.dart';
import '../../../models/tag.dart';
import 'questions_params.dart';

abstract interface class QuestionnaireRepository {
  //question
  Future<ResponseQuestions> getQuestions({required QuestionsParams params});
  Future<int> createQuestion(QuestionCreate params);
  Future<Question> getQuestion(int qiestionId);
  Future<List<Department>> getDepartments();
  Future<List<Tag>> getTags();
  Future<List<Product>> getProducts();
  Future<int> createAnswer(AnswerCreate params);
  Future<DrawingList> getGrawingList(DrawingListParams params);
  Future<String> viewDrawing(String path);
  Future<int> closeQuestion({
    required int questionId,
    required QuestionStatus status,
  });
}

class QuestionnaireRepositoryImpl implements QuestionnaireRepository {
  final Dio client;

  QuestionnaireRepositoryImpl({required this.client});

  @override
  Future<int> createQuestion(QuestionCreate params) async {
    final path = 'question/';
    final json = params.toJson();
    final responseData =
        (await client.post(path, data: json)).data as Map<String, dynamic>;
    return responseData['id'] as int;
  }

  @override
  Future<ResponseQuestions> getQuestions({
    QuestionsParams params = const QuestionsParams(),
  }) async {
    final path = 'question/extended/questions';
    final responseData =
        (await client.get(path, queryParameters: params.toJson())).data as Map;
    final responseQuestions = ResponseQuestions.fromJson(
      responseData as Map<String, dynamic>,
    );
    return responseQuestions;
  }

  @override
  Future<Question> getQuestion(int questionId) async {
    final path = 'question/extended/$questionId';
    final response = (await client.get(
      path,
      options: Options(followRedirects: false),
    ));
    final responseData = response.data as Map<String, dynamic>;
    return Question.fromJson(responseData);
  }

  @override
  Future<List<Department>> getDepartments() async {
    final path = 'department/';
    final responseData = (await client.get(path)).data as List;
    final departments =
        responseData.map((data) => Department.fromJson(data)).toList();
    return departments;
  }

  @override
  Future<List<Tag>> getTags() async {
    final path = 'tag/tag_list';
    final responseData = (await client.get(path)).data as List;
    final tags = responseData.map((data) => Tag.fromJson(data)).toList();
    return tags;
  }

  @override
  Future<List<Product>> getProducts() async {
    final path = 'product/';
    final responseData = (await client.get(path)).data as List;
    final products =
        responseData.map((data) => Product.fromJson(data)).toList();
    return products;
  }

  @override
  Future<int> createAnswer(AnswerCreate params) async {
    final path = 'answer/';
    final json = params.toJson();
    final responseData =
        (await client.post(path, data: json)).data as Map<String, dynamic>;
    return responseData['id'] as int;
  }

  @override
  Future<DrawingList> getGrawingList(DrawingListParams params) async {
    final path = 'drawing/list';
    final responseData =
        (await client.get(path, queryParameters: params.toJson())).data as Map;
    final drawingList = DrawingList.fromJson(
      responseData as Map<String, dynamic>,
    );
    return drawingList;
  }

  Future<String> viewDrawing(String path) async {
    final urlPath = 'drawing/view/';
    final responseData = await client.get('$urlPath/$path');
    return responseData.data as String;
  }

  @override
  Future<int> closeQuestion({
    required int questionId,
    required QuestionStatus status,
  }) async {
    final path = 'question/?id=$questionId';
    final responseData =
        (await client.put(
              path,
              data: jsonEncode({
                'status': QuestionStatus.closed.name,
                'updated_at': (DateTime.now().millisecondsSinceEpoch ~/ 1000),
              }),
            )).data
            as Map<String, dynamic>;
    return responseData['id'] as int;
  }
}

enum QuestionStatus { open, closed, canceled }
