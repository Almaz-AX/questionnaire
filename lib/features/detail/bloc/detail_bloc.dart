import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:questionnaire/features/questionnaire_repository/questionnaire_repository.dart';
import 'package:questionnaire/models/answer_create.dart';
import 'package:questionnaire/models/department.dart';

import '../../../models/question.dart';

part 'detail_event.dart';
part 'detail_state.dart';

class DetailBloc extends Bloc<DetailEvent, DetailState> {
  final QuestionnaireRepository repository;

  DetailBloc({required this.repository}) : super(DetailInitial()) {
    on<DetailQuestionGetEvent>(_onDetailQuestionGetEvent);
    on<SubmitAnswerEvent>(_onSubmitAnswerEvent);
  }

  Future<void> _onDetailQuestionGetEvent(
    DetailQuestionGetEvent event,
    Emitter<DetailState> emit,
  ) async {
    try {
      emit(DetailLoading());
      final question = await repository.getQuestion(event.queestionId);
      final departments = await repository.getDepartments();
      emit(DetailSuccess(question: question, departments: departments));
      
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
}
