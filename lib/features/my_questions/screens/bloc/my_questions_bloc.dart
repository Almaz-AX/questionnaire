import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:meta/meta.dart';
import 'package:questionnaire/features/questionnaire_repository/questions_params.dart';

import '../../../../models/question.dart';
import '../../../questionnaire_repository/questionnaire_repository.dart';

part 'my_questions_event.dart';
part 'my_questions_state.dart';

class MyQuestionsBloc extends Bloc<MyQuestionsEvent, MyQuestionsState> {
  final QuestionnaireRepository repository;
  MyQuestionsBloc({required this.repository}) : super(MyQuestionsInitial()) {
    on<MyQuestionsGetEvent>(_onMyQuestionsGetEvent);
  }

  Future<void> _onMyQuestionsGetEvent(
    MyQuestionsGetEvent event,
    Emitter<MyQuestionsState> emit,
  ) async {
    try {
      emit(MyQuestionsLoading(questions: state.questions));
      final currentUser = repository.currenUser();
      final responseQuestions = await repository.getQuestions(
        params: QuestionsParams(
          userId: currentUser.id,
          offset: state.questions.length,
        ),
      );
      emit(
        MyQuestionsSuccess(
          questions: responseQuestions.items,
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
