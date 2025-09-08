import 'package:auto_route/auto_route.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:questionnaire/features/injection_container.dart';
import 'package:questionnaire/features/my_questions/screens/bloc/my_questions_bloc.dart';

@RoutePage()
class MyQuestionScreenWrapper extends StatelessWidget
    implements AutoRouteWrapper {
  const MyQuestionScreenWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return AutoRouter();
  }

  @override
  Widget wrappedRoute(BuildContext context) {
     return BlocProvider(
      create:
          (context) => container<MyQuestionsBloc>()..add(MyQuestionsGetEvent()),
      child: this,
    );
  }
}
