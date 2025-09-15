import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:questionnaire/features/components/question_card.dart';
import 'package:questionnaire/features/departament_questions/bloc/departament_questions_bloc.dart';
import 'package:questionnaire/features/injection_container.dart';

class DepartamentQuestionsScreen extends StatelessWidget {
  const DepartamentQuestionsScreen({super.key});
  static Widget create() {
    return BlocProvider(
      create:
          (context) =>
              container<DepartamentQuestionsBloc>()
                ..add(DepartamentQuestionsGetEvent()),
      child: DepartamentQuestionsScreen(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<DepartamentQuestionsBloc, DepartamentQuestionsState>(
      listener: (context, state) {
        if (state is DepartamentQuestionsFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                state.message,
                style: TextStyle(color: Colors.white),
              ),
              backgroundColor: Colors.red,
              duration: const Duration(seconds: 2),
            ),
          );
        }
      },
      builder: (context, state) {
        
        return ListView.builder(
          itemCount: state.questions.length,
          itemBuilder: (context, count) {
            if (state is DepartamentQuestionsSuccess &&
                count == state.questions.length-1 &&
                state.questions.length < state.totalCount) {
              BlocProvider.of<DepartamentQuestionsBloc>(
                context,
              ).add(DepartamentQuestionsGetEvent());
            }
            if (state is DepartamentQuestionsLoading &&
                count == state.questions.length) {
              return Center(child: CircularProgressIndicator());
            }
            return QuestionCard(
              onTap:
                  () => context.push(
                    '/main/department-questions/detail/${state.questions[count].id}',
                  ),
              question: state.questions[count],
            );
          },
        );
      },
    );
  }
}
