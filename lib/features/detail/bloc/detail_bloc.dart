import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:questionnaire/features/repository/auth_repository/auth_repository.dart';
import 'package:questionnaire/features/repository/questionnaire_repository/questionnaire_repository.dart';
import 'package:questionnaire/models/answer_create.dart';
import 'package:questionnaire/models/department.dart';
import 'package:questionnaire/models/user.dart' show User;

import '../../../models/question.dart';

part 'detail_event.dart';
part 'detail_state.dart';

class DetailBloc extends Bloc<DetailEvent, DetailState> {
  final QuestionnaireRepository repository;
  final AuthRepository authRepository;

  DetailBloc({required this.repository, required this.authRepository})
    : super(DetailInitial()) {
    on<DetailQuestionGetEvent>(_onDetailQuestionGetEvent);
    on<SubmitAnswerEvent>(_onSubmitAnswerEvent);
    on<SubmitChangeStatusQuestionEvent>(_onChangeStatusQuestionEvent);
  }

  Future<void> _onDetailQuestionGetEvent(
    DetailQuestionGetEvent event,
    Emitter<DetailState> emit,
  ) async {
    try {
      emit(DetailLoading());
      final question = await repository.getQuestion(event.queestionId);
      final departments = await repository.getDepartments();
      final user = await authRepository.getCurrentUser();
      emit(
        DetailSuccess(
          question: question,
          departments: departments,
          currenUser: user,
        ),
      );
    } catch (e) {
      emit(DetailFailure(message: 'Что то пошло не так('));
      rethrow;
    }
  }

  Future<void> _onSubmitAnswerEvent(
    SubmitAnswerEvent event,
    Emitter<DetailState> emit,
  ) async {
    try {
      await repository.createAnswer(event.answer);
      emit(DetailSumbitAnswerSuccess());
      add(DetailQuestionGetEvent(queestionId: event.answer.questionId));
    } catch (e) {
      emit(DetailFailure(message: 'Что то пошло не так('));
      rethrow;
    }
  }

  Future<void> _onChangeStatusQuestionEvent(SubmitChangeStatusQuestionEvent event,
    Emitter<DetailState> emit,
  ) async {
    try {
      await repository.closeQuestion(questionId: event.questionId, status: event.status);
      emit(DetailSumbitAnswerSuccess());
      add(DetailQuestionGetEvent(queestionId: event.questionId));
    } catch (e) {
      emit(DetailFailure(message: 'Что то пошло не так('));
      rethrow;
    }
  }
}
