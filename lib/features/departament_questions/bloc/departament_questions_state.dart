part of 'departament_questions_bloc.dart';

@immutable
sealed class DepartamentQuestionsState extends Equatable {
  final List<Question> questions;
  const DepartamentQuestionsState({this.questions = const []});
  @override
  List<Object?> get props => [questions];
}

final class DepartamentQuestionsInitial extends DepartamentQuestionsState {
  const DepartamentQuestionsInitial() : super();
  
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

final class DepartamentQuestionsLoading extends DepartamentQuestionsState {
  const DepartamentQuestionsLoading({required super.questions});
    @override
  List<Object?> get props => [questions];
  
}

final class DepartamentQuestionsSuccess extends DepartamentQuestionsState {
  final int totalCount;
  const DepartamentQuestionsSuccess({required super.questions, required this.totalCount});
    @override
  List<Object?> get props => [questions, totalCount];
}

final class DepartamentQuestionsFailure extends DepartamentQuestionsState {
  final String message;
  const DepartamentQuestionsFailure({
    required super.questions,
    required this.message,
  });
    @override
  List<Object?> get props => [questions, message];
}
