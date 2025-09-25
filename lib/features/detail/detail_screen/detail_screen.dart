import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:questionnaire/features/detail/bloc/detail_bloc.dart';
import 'package:questionnaire/features/detail/detail_screen/widgets/answer_widget.dart';
import 'package:questionnaire/features/detail/detail_screen/widgets/form_answer.dart';
import 'package:questionnaire/features/detail/detail_screen/widgets/question_content.dart';
import 'package:questionnaire/features/repository/questionnaire_repository/questionnaire_repository.dart';
import 'package:questionnaire/models/user.dart';

import '../../../models/department.dart';
import '../../../models/question.dart';
import '../../injection_container.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key, @pathParam required this.questionId});
  final int questionId;
  static Widget create({required int questionId}) {
    return BlocProvider(
      create:
          (context) =>
              container<DetailBloc>()
                ..add(DetailQuestionGetEvent(queestionId: questionId)),
      child: DetailScreen(questionId: questionId),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DetailBloc, DetailState>(
      builder: (context, state) {
        switch (state) {
          case DetailLoading _:
            return Center(child: CircularProgressIndicator());
          case DetailFailure _:
            return Center(child: Text(state.message));
          case DetailSuccess _:
            return _ResponsiveLayout(
              user: state.currenUser,
              question: state.question,
              departments: state.departments,
            );
          default:
            return Container();
        }
      },
    );
  }
}

class _ResponsiveLayout extends StatelessWidget {
  final Question question;
  final List<Department> departments;
  final User user;

  const _ResponsiveLayout({required this.question, required this.departments, required this.user});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth > 1000) {
          // Desktop layout
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Left column - Question and answers (scrollable)
              Expanded(
                flex: 5,
                child: ListView(
                  children: [
                    QuestionContent(question: question),
                    if (question.answers != null && question.answers!.isNotEmpty)
                      AnswerWidget(question.answers!),
                  ],
                ),
              ),

              // Right column - Answer form (fixed)
              SizedBox(width: 16),
              if(question.status != QuestionStatus.closed.name)
              Expanded(
                flex: 4,
                child: Padding(
                  padding: const EdgeInsets.only(top: 16.0),
                  child: FormAnswer(
                    question: question,
                    departments: departments,
                    user: user,
                  ),
                ),
              ),
            ],
          );
        } else {
          // Mobile layout
          return ListView(
            children: [
              QuestionContent(question: question),
              if (question.answers != null && question.answers!.isNotEmpty)
                AnswerWidget(question.answers!),
              //SizedBox(height: 16),
              if(question.status != QuestionStatus.closed.name)
              FormAnswer(question: question, departments: departments, user: user,),
            ],
          );
        }
      },
    );
  }
}
