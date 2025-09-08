import 'package:auto_route/auto_route.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:questionnaire/features/departament_questions/bloc/departament_questions_bloc.dart';
import 'package:questionnaire/features/injection_container.dart';
@RoutePage()
class DepartamentQuestionsScreenWrapper extends StatelessWidget
    implements AutoRouteWrapper {
  const DepartamentQuestionsScreenWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return AutoRouter();
  }

  @override
  Widget wrappedRoute(BuildContext context) {
    // TODO: implement wrappedRoute
    return BlocProvider(
      create:
          (context) =>
              container<DepartamentQuestionsBloc>()
                ..add(DepartamentQuestionsGetEvent()),
      child: this,
    );
  }
}
