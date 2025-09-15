part of 'detail_bloc.dart';

@immutable
sealed class DetailState {}

final class DetailInitial extends DetailState {}

final class DetailLoading extends DetailState {}

final class DetailSuccess extends DetailState {
  final Question question;
  final List<Department> departments;
  final User currenUser;

  DetailSuccess({required this.question, required this.departments, required this.currenUser});
}

final class DetailSumbitAnswerSuccess extends DetailState {}

final class DetailFailure extends DetailState {
  final String message;

  DetailFailure({required this.message});
}

final class DetailSumbitAnswerFailure extends DetailState {
  final String message;

  DetailSumbitAnswerFailure({required this.message});
}
