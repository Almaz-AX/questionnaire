import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:questionnaire/features/all_questions/bloc/all_questions_bloc/all_questions_bloc.dart';
import 'package:questionnaire/features/all_questions/bloc/filter_bloc/filter_bloc.dart';
import 'package:questionnaire/features/archive/bloc/archive_bloc.dart';
import 'package:questionnaire/features/auth/bloc/auth_bloc.dart';
import 'package:questionnaire/features/create_question/bloc/create_question_bloc.dart';
import 'package:questionnaire/features/detail/bloc/detail_bloc.dart';
import 'package:questionnaire/features/main/widgets/bloc/user_bloc.dart';
import 'package:questionnaire/features/my_questions/screens/bloc/my_questions_bloc.dart';
import 'package:questionnaire/features/repository/auth_repository/auth_interceptor.dart';
import 'package:questionnaire/features/repository/auth_repository/auth_repository.dart';
import 'package:questionnaire/features/repository/auth_repository/simple_storage.dart';
import 'package:questionnaire/features/repository/questionnaire_repository/questionnaire_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';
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
  //EXTERNAL
  final tempDio = Dio(
    BaseOptions(
      //baseUrl: "http://localhost:8000/api/v1",
      baseUrl: baseUrl,
      //validateStatus: (status) => status != null && status < 500,
      headers: {
        'accept': 'application/json',
        'Content-Type': 'application/json',
      },
      connectTimeout: Duration(seconds: 5),
    ),
  );

  //shared_preferenses
  final sharedPreferences = await SharedPreferences.getInstance();

  container.registerLazySingleton<StorageInterface>(
    () => WebStorage(prefs: sharedPreferences),
  );

  //REPOSITORY
  //auth
  container.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      client: tempDio,
      storage: container<StorageInterface>(),
    ),
  );

  //добавляем интерсептор в dio

  final authInterceptor = AuthInterceptor(
    authRepository: container<AuthRepository>(),
    storage: container<StorageInterface>(),
    client: tempDio, // Передаем тот же экземпляр Dio
  );

  tempDio.interceptors.add(authInterceptor);

  //регистрируем dio в контейнере

  container.registerLazySingleton<Dio>(() => tempDio);

  //questionnare
  container.registerLazySingleton<QuestionnaireRepository>(
    () => QuestionnaireRepositoryImpl(client: container<Dio>()),
  );

  ///BLOC
  //auth
  container.registerFactory(
    () => AuthBloc(authRepository: container<AuthRepository>()),
  );

  //
  container.registerFactory(
    () => UserMenuBloc(
      repository: container<AuthRepository>(),
  ));

  //create_question
  container.registerFactory(
    () => CreateQuestionBloc(
      authRepository: container<AuthRepository>(),
      repository: container<QuestionnaireRepository>()),
  );

  //deparatment_questions
  container.registerFactory(
    () => DepartamentQuestionsBloc(
      authRepository: container<AuthRepository>(),
      repository: container<QuestionnaireRepository>(),
    ),
  );

  //my_questions
  container.registerFactory(
    () => MyQuestionsBloc(
      authRepository: container<AuthRepository>(),
      repository: container<QuestionnaireRepository>()),
  );

  //detail
  container.registerFactory(
    () => DetailBloc(
      repository: container<QuestionnaireRepository>(),
      authRepository: container<AuthRepository>()
      ),
  );

  //all_ questions
  container.registerFactory(
    () => AllQuestionsBloc(repository: container<QuestionnaireRepository>()),
  );
  container.registerFactory(
    () => FilterBloc(repository: container<QuestionnaireRepository>()),
  );

  //archive
  container.registerFactory(
    () => ArchiveBloc(repository: container<QuestionnaireRepository>()),
  );
}
