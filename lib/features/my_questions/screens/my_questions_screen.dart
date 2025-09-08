import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:questionnaire/features/components/question_card.dart';
import 'package:questionnaire/features/injection_container.dart';

import 'bloc/my_questions_bloc.dart';


@RoutePage()
class MyQuestionsScreen extends StatelessWidget {
  const MyQuestionsScreen({super.key});
  static Widget create(){
    return BlocProvider(
      create:
          (context) => container<MyQuestionsBloc>()..add(MyQuestionsGetEvent()),
      child: MyQuestionsScreen(),
    );
  }
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<MyQuestionsBloc, MyQuestionsState>(
      listener: (context, state) {
        if (state is MyQuestionsFailure) {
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
             if (state is MyQuestionsSuccess &&
                count == state.questions.length - 1 &&
                state.questions.length < state.totalCount) {
              BlocProvider.of<MyQuestionsBloc>(
                context,
              ).add(MyQuestionsGetEvent());
            }
            if (state is MyQuestionsLoading &&
                count == state.questions.length) {
              return Center(child: CircularProgressIndicator());
            }
            return QuestionCard(
              onTap: () => context.push('/main/my-questions/detail/${state.questions[count].id}'),
              question: state.questions[count]);
          },
        );
      },
    );
  }
}
