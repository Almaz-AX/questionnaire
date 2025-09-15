import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:questionnaire/features/auth/bloc/auth_bloc.dart';
import 'package:questionnaire/features/injection_container.dart';
import 'package:questionnaire/features/repository/auth_repository/auth_repository.dart';
import 'package:questionnaire/routes/app_router.dart';
import 'package:questionnaire/theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await init();
  runApp(MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AuthBloc(authRepository: container<AuthRepository>())..add(AuthCheckRequested()),
      child: Builder(
        builder:(context) => MaterialApp.router(
          routerConfig: createRoute(context),
          theme: appTheme,
        ),
      ),
    );
  }
}
