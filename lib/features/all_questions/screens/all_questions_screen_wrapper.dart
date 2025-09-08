import 'package:auto_route/auto_route.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:questionnaire/features/all_questions/bloc/all_questions_bloc/all_questions_bloc.dart';
import 'package:questionnaire/features/all_questions/bloc/filter_bloc/filter_bloc.dart';
import 'package:questionnaire/features/injection_container.dart';

@RoutePage()
class AllQuestionsScreenWrapper extends StatelessWidget
    implements AutoRouteWrapper {
  const AllQuestionsScreenWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return AutoRouter();
  }

  @override
  Widget wrappedRoute(BuildContext context) {
    // TODO: implement wrappedRoute
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create:
              (context) =>
                  container<AllQuestionsBloc>()..add(AllQuestionsGetEvent()),
        ),
        BlocProvider(
          create:
              (context) =>
                  container<FilterBloc>()..add(FilterGetEvent()),
        ),
      ],
      child: this,
    );
  }
}
