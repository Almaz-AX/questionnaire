part of 'my_questions_bloc.dart';

@immutable
sealed class MyQuestionsEvent {}

final class MyQuestionsGetEvent extends MyQuestionsEvent{}