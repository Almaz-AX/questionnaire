part of 'all_questions_bloc.dart';

@immutable
sealed class AllQuestionsEvent {}

final class AllQuestionsGetEvent extends AllQuestionsEvent {
  final QuestionsParams params;
  AllQuestionsGetEvent({this.params = const QuestionsParams()});
}

final class AllQuestionsClearEvent extends AllQuestionsEvent {}
