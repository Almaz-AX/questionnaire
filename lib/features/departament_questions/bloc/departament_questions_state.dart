part of 'departament_questions_bloc.dart';

@immutable
sealed class DepartamentQuestionsState {
  final List<Question> questions;
  const DepartamentQuestionsState({this.questions = const []});
}

final class DepartamentQuestionsInitial extends DepartamentQuestionsState {
  const DepartamentQuestionsInitial() : super();
}

final class DepartamentQuestionsLoading extends DepartamentQuestionsState {
  const DepartamentQuestionsLoading({required super.questions});
}

final class DepartamentQuestionsSuccess extends DepartamentQuestionsState {
  final int totalCount;
  const DepartamentQuestionsSuccess({required super.questions, required this.totalCount});
}

final class DepartamentQuestionsFailure extends DepartamentQuestionsState {
  final String message;
  const DepartamentQuestionsFailure({
    required super.questions,
    required this.message,
  });
}
