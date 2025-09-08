import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:questionnaire/features/all_questions/bloc/all_questions_bloc/all_questions_bloc.dart';
import 'package:questionnaire/features/all_questions/screens/widgets/filter.dart';
import 'package:questionnaire/features/components/question_card.dart';

@RoutePage()
class AllQuestionsScreen extends StatelessWidget {
  const AllQuestionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AllQuestionsBloc, AllQuestionsState>(
      listener: (context, state) {
        if (state is AllQuestionsFailure) {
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
        return CustomScrollView(
          slivers: [
            SliverToBoxAdapter(child: Filters()),
            if (state.questions.isNotEmpty)
              SliverList(
                delegate: SliverChildBuilderDelegate((context, index) {
                  if (state is AllQuestionsSuccess &&
                      index == state.questions.length - 1 &&
                      state.questions.length != state.totalCount) {
                    BlocProvider.of<AllQuestionsBloc>(
                      context,
                    ).add(AllQuestionsGetEvent(params: state.params));
                  }

                  return QuestionCard(question: state.questions[index]);
                }, childCount: state.questions.length),
              ),
            if (state is AllQuestionsLoading)
              const SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Center(child: CircularProgressIndicator()),
                ),
              ),
            if (state.questions.isEmpty && state is AllQuestionsSuccess)
              const SliverToBoxAdapter(
                child: Center(
                  child: Padding(
                    padding: EdgeInsets.all(32.0),
                    child: Text('Нет вопросов для отображения'),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}


