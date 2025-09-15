part of 'detail_bloc.dart';

@immutable
sealed class DetailEvent {}

final class DetailQuestionGetEvent extends DetailEvent {
  final int queestionId;

  DetailQuestionGetEvent({required this.queestionId});
}

final class SubmitAnswerEvent extends DetailEvent {
  final AnswerCreate answer;

  SubmitAnswerEvent(this.answer);
}

final class SubmitChangeStatusQuestionEvent extends DetailEvent {
  final QuestionStatus status;
  final int questionId;

  SubmitChangeStatusQuestionEvent({
    required this.status,
    required this.questionId,
  });
}
