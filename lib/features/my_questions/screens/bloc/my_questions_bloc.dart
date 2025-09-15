import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:meta/meta.dart';
import 'package:questionnaire/features/repository/auth_repository/auth_repository.dart';
import 'package:questionnaire/features/repository/questionnaire_repository/questions_params.dart';

import '../../../../models/question.dart';
import '../../../repository/questionnaire_repository/questionnaire_repository.dart';

part 'my_questions_event.dart';
part 'my_questions_state.dart';

class MyQuestionsBloc extends Bloc<MyQuestionsEvent, MyQuestionsState> {
  final QuestionnaireRepository repository;
  final AuthRepository authRepository;
  MyQuestionsBloc({required this.repository, required this.authRepository} ) : super(MyQuestionsInitial()) {
    on<MyQuestionsGetEvent>(_onMyQuestionsGetEvent);
  }

  Future<void> _onMyQuestionsGetEvent(
    MyQuestionsGetEvent event,
    Emitter<MyQuestionsState> emit,
  ) async {
    if (state is MyQuestionsLoading) return;
    try {
      emit(MyQuestionsLoading(questions: state.questions));
      final currentUser = await authRepository.getCurrentUser();
      final responseQuestions = await repository.getQuestions(
        params: QuestionsParams(
          userId: currentUser.id,
          offset: state.questions.length,
        ),
      );
      emit(
        MyQuestionsSuccess(
          questions: [...state.questions, ...responseQuestions.items],
          totalCount: responseQuestions.totalRows,
        ),
      );
    } on DioException catch (e) {
      emit(
        MyQuestionsFailure(
          questions: state.questions,
          message: e.message ?? "Что то пошло не так",
        ),
      );
      rethrow;
    }
  }
}
