import 'package:flutter/material.dart';
import 'package:questionnaire/features/injection_container.dart';
import 'package:questionnaire/routes/app_router.dart';
import 'package:questionnaire/theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await init();
  runApp(MainApp());
}

class MainApp extends StatelessWidget {
  MainApp({super.key});
  final _appRouter = AppRouter();

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: _appRouter.config(),
      theme: appTheme,
    );
  }
}
