import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:questionnaire/features/repository/questionnaire_repository/questionnaire_repository.dart';
import 'package:questionnaire/models/question_create.dart';
import 'package:questionnaire/models/user.dart';

import '../../../models/department.dart';
import '../../../models/product.dart';
import '../../../models/tag.dart';
import '../../repository/auth_repository/auth_repository.dart';

part 'create_question_event.dart';
part 'create_question_state.dart';

class CreateQuestionBloc
    extends Bloc<CreateQuestionEvent, CreateQuestionState> {
  final QuestionnaireRepository repository;
  final AuthRepository authRepository;
  CreateQuestionBloc({required this.repository, required this.authRepository})
    : super(CreateQuestionInitial()) {
    on<SubmitQuestionEvent>(_onCreateQuestionEvent);
    on<GetQuestionParamsEvent>(_onGetQuestionParamsEvent);
  }

  Future<void> _onCreateQuestionEvent(
    SubmitQuestionEvent event,
    Emitter<CreateQuestionState> emit,
  ) async {
    try {
      emit(CreateQuestionLoading());
      await repository.createQuestion(event.question);
      emit(CreateQuestionSubmitSuccess());
    } on DioException catch (e) {
      debugPrint(e.toString());
      emit(CreateQuestionFailure());
    }
  }

  Future<void> _onGetQuestionParamsEvent(
    GetQuestionParamsEvent event,
    Emitter<CreateQuestionState> emit,
  ) async {
    try {
      emit(CreateQuestionLoading());
      final products = await repository.getProducts();
      final departments = await repository.getDepartments();
      final tags = await repository.getTags();
      final user = await authRepository.getCurrentUser();
      emit(
        CreateQuestionParamsGetSuccess(
          products: products,
          departments: departments,
          tags: tags,
          currentUser: user
        ),
      );
    } on DioException catch (e) {
      debugPrint(e.toString());
      emit(CreateQuestionFailure());
    }
  }
}
