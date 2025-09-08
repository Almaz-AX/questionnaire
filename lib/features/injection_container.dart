import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:questionnaire/features/all_questions/bloc/all_questions_bloc/all_questions_bloc.dart';
import 'package:questionnaire/features/all_questions/bloc/filter_bloc/filter_bloc.dart';
import 'package:questionnaire/features/create_question/bloc/create_question_bloc.dart';
import 'package:questionnaire/features/detail/bloc/detail_bloc.dart';
import 'package:questionnaire/features/my_questions/screens/bloc/my_questions_bloc.dart';
import 'package:questionnaire/features/questionnaire_repository/questionnaire_repository.dart';

import 'departament_questions/bloc/departament_questions_bloc.dart';

final container = GetIt.instance;

Future<String> loadEnv() async {
  if (kReleaseMode) {
    try {
      final response = (await Dio().get('/.env'));
      final envContent = response.data as String;
      final baseUrl = envContent.split('=')[1].trim();
      return baseUrl;
    } catch (e) {
      print('Failed to load .env from root: $e');
      rethrow;
    }
  } else {
    return 'http://192.168.0.106:8000/api/v1';
  }
}

Future<void> init() async {
  final baseUrl = await loadEnv();
  //external
  container.registerLazySingleton<Dio>(
    () => Dio(
      BaseOptions(
        //baseUrl: "http://localhost:8000/api/v1",
        baseUrl: baseUrl,
        headers: {
          'accept': 'application/json',
          'Content-Type': 'application/json',
        },
        connectTimeout: Duration(seconds: 5),
      ),
    ),
  );
  //repository
  container.registerLazySingleton<QuestionnaireRepository>(
    () => QuestionnaireRepositoryImpl(client: container<Dio>()),
  );

  //create_question
  container.registerFactory(
    () => CreateQuestionBloc(repository: container<QuestionnaireRepository>()),
  );

  //deparatment_questions
  container.registerFactory(
    () => DepartamentQuestionsBloc(
      repository: container<QuestionnaireRepository>(),
    ),
  );

  //my_questions
  container.registerFactory(
    () => MyQuestionsBloc(repository: container<QuestionnaireRepository>()),
  );

  //detail
  container.registerFactory(
    () => DetailBloc(repository: container<QuestionnaireRepository>()),
  );

  //all_ questions
  container.registerFactory(
    () => AllQuestionsBloc(repository: container<QuestionnaireRepository>()),
  );
  container.registerFactory(
    () => FilterBloc(repository: container<QuestionnaireRepository>()),
  );
}
