import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';
import 'package:questionnaire/features/injection_container.dart';
import 'package:questionnaire/features/repository/auth_repository/auth_repository.dart';
import 'package:questionnaire/features/repository/questionnaire_repository/questions_params.dart';
import 'package:questionnaire/features/repository/questionnaire_repository/questionnaire_repository.dart';
import 'package:questionnaire/models/question.dart';

part 'deparatement_questions_event.dart';
part 'departament_questions_state.dart';

class DepartamentQuestionsBloc
    extends Bloc<DepartamentQuestionsEvent, DepartamentQuestionsState> {
  final QuestionnaireRepository repository;
  final AuthRepository authRepository;
  DepartamentQuestionsBloc({
    required this.repository,
    required this.authRepository,
  }) : super(DepartamentQuestionsInitial()) {
    on<DepartamentQuestionsGetEvent>(_onDepartamentQuestionsGetEvent);
  }

  Future<void> _onDepartamentQuestionsGetEvent(
    DepartamentQuestionsGetEvent event,
    Emitter<DepartamentQuestionsState> emit,
  ) async {
    if (state is DepartamentQuestionsLoading) return;
    try {
      emit(DepartamentQuestionsLoading(questions: state.questions));
      final user = await (authRepository.getCurrentUser());
      final responseQuestions = await repository.getQuestions(
        params: QuestionsParams(
          departmentId: user.department!.id,
          offset: state.questions.length,
        ),
      );
      emit(
        DepartamentQuestionsSuccess(
          questions: [...state.questions, ...responseQuestions.items],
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
