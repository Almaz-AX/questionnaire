part of 'all_questions_bloc.dart';

@immutable
sealed class AllQuestionsEvent {}

final class AllQuestionsGetEvent extends AllQuestionsEvent {
  final GetQuestionsParams params;
  AllQuestionsGetEvent({this.params = const GetQuestionsParams()});
}

final class AllQuestionsClearEvent extends AllQuestionsEvent{}