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
  const MainApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: goRouter,
      theme: appTheme,
    );
  }
}
