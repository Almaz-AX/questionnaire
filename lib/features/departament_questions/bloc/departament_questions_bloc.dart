import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:meta/meta.dart';
import 'package:questionnaire/features/questionnaire_repository/get_questions_params.dart';
import 'package:questionnaire/features/questionnaire_repository/questionnaire_repository.dart';
import 'package:questionnaire/models/question.dart';

part 'deparatement_questions_event.dart';
part 'departament_questions_state.dart';

class DepartamentQuestionsBloc
    extends Bloc<DepartamentQuestionsEvent, DepartamentQuestionsState> {
  final QuestionnaireRepository repository;
  DepartamentQuestionsBloc({required this.repository})
    : super(DepartamentQuestionsInitial()) {
    on<DepartamentQuestionsGetEvent>(_onDepartamentQuestionsGetEvent);
  }

  Future<void> _onDepartamentQuestionsGetEvent(
    DepartamentQuestionsGetEvent event,
    Emitter<DepartamentQuestionsState> emit,
  ) async {
    try {
      emit(DepartamentQuestionsLoading(questions: state.questions));
      final responseQuestions = await repository.getQuestions(
        params: GetQuestionsParams(
          departmentId: repository.currenUser().departmentId,
          offset: state.questions.length,
        ),
      );
      emit(
        DepartamentQuestionsSuccess(
          questions: responseQuestions.items,
          totalCount: responseQuestions.totalRows,
        ),
      );
    } on DioException catch (e) {
      emit(
        DepartamentQuestionsFailure(
          questions: state.questions,
          message: e.message ?? "Что то пошло не так",
        ),
      );
      rethrow;
    }
  }
}
