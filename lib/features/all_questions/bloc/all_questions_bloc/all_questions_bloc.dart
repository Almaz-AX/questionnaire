import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:meta/meta.dart';
import 'package:questionnaire/features/repository/questionnaire_repository/questions_params.dart';
import 'package:questionnaire/features/repository/questionnaire_repository/questionnaire_repository.dart';
import 'package:questionnaire/models/question.dart';

part 'all_questions_event.dart';
part 'all_questions_state.dart';

class AllQuestionsBloc extends Bloc<AllQuestionsEvent, AllQuestionsState> {
  final QuestionnaireRepository repository;
  AllQuestionsBloc({required this.repository}) : super(AllQuestionsInitial()) {
    on<AllQuestionsGetEvent>(_onAllQuestionsGetEvent);
    on<AllQuestionsClearEvent>(_onAllQuestionsClearEvent);
  }

  Future<void> _onAllQuestionsGetEvent(
    AllQuestionsGetEvent event,
    Emitter<AllQuestionsState> emit,
  ) async {
    try {
      emit(AllQuestionsLoading(state.questions));
      final responseQuestions = await repository.getQuestions(
        params: event.params.copyWith(offset: state.questions.length),
      );
      emit(
        AllQuestionsSuccess(
          questions: [...state.questions, ...responseQuestions.items],
          totalCount: responseQuestions.totalRows,
          params: event.params,
        ),
      );
    } on DioException catch (e) {
      emit(
        AllQuestionsFailure(
          message: e.message ?? "Что то пошло не так",
          existingQuestions: state.questions,
        ),
      );
      rethrow;
    }
  }

  void _onAllQuestionsClearEvent(AllQuestionsClearEvent event, emit) {
    emit(AllQuestionsInitial());
  }
}
