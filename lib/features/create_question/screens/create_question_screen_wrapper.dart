import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:questionnaire/features/create_question/bloc/create_question_bloc.dart';
import 'package:questionnaire/features/injection_container.dart';

@RoutePage()
class CreateQuestionScreenWrapper extends StatelessWidget implements AutoRouteWrapper {
  const CreateQuestionScreenWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return AutoRouter();
  }
  
  @override
  Widget wrappedRoute(BuildContext context) {
    return BlocProvider(
      create: (context) =>
              container<CreateQuestionBloc>()..add(GetQuestionParamsEvent()),
      child: this,
    );
  }
}