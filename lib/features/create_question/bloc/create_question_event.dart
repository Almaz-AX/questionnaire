part of 'create_question_bloc.dart';

@immutable
sealed class CreateQuestionEvent {
  const CreateQuestionEvent();
}

final class SubmitQuestionEvent extends CreateQuestionEvent {
  const SubmitQuestionEvent(this.question);
  final QuestionCreate question;
}

final class GetQuestionParamsEvent extends CreateQuestionEvent {
  const GetQuestionParamsEvent();
}
