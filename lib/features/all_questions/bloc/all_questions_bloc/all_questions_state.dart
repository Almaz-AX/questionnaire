part of 'all_questions_bloc.dart';

@immutable
sealed class AllQuestionsState {
  final List<Question> questions;

  const AllQuestionsState({this.questions = const []});
}

final class AllQuestionsInitial extends AllQuestionsState {
  const AllQuestionsInitial() : super();
}

final class AllQuestionsLoading extends AllQuestionsState {
  final List<Question> existingQuestions;
  const AllQuestionsLoading(this.existingQuestions)
    : super(questions: existingQuestions);
}

class AllQuestionsSuccess extends AllQuestionsState {
  final int totalCount;
  final GetQuestionsParams params;
  const AllQuestionsSuccess({
    required super.questions,
    required this.totalCount,
    required this.params,
  });
}

class AllQuestionsFailure extends AllQuestionsState {
  final String message;
  final List<Question> existingQuestions;

  const AllQuestionsFailure({
    required this.message,
    required this.existingQuestions,
  }) : super(questions: existingQuestions);
}
