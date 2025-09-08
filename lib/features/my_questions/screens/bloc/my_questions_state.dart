part of 'my_questions_bloc.dart';

@immutable
sealed class MyQuestionsState {
  final List<Question> questions;
  const MyQuestionsState({this.questions = const []});
}

final class MyQuestionsInitial extends MyQuestionsState {
  const MyQuestionsInitial() : super();
}

final class MyQuestionsLoading extends MyQuestionsState {
  const MyQuestionsLoading({required super.questions});
}

final class MyQuestionsSuccess extends MyQuestionsState {
  final int totalCount;

  const MyQuestionsSuccess({required super.questions, required this.totalCount});
}

final class MyQuestionsFailure extends MyQuestionsState {
  final String message;

  const MyQuestionsFailure({required super.questions,required this.message});
}
