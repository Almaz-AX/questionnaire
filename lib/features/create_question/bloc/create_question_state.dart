part of 'create_question_bloc.dart';

@immutable
sealed class CreateQuestionState {}

final class CreateQuestionInitial extends CreateQuestionState {}

final class CreateQuestionLoading extends CreateQuestionState {}

final class CreateQuestionSubmitSuccess extends CreateQuestionState {}

final class CreateQuestionParamsGetSuccess extends CreateQuestionState {
  final List<Product> products;
  final List<Department> departments;
  final List<Tag> tags;
  final User currentUser;

  CreateQuestionParamsGetSuccess({
    required this.products,
    required this.departments,
    required this.tags,
    required this.currentUser,
  });
}

final class CreateQuestionFailure extends CreateQuestionState {}
