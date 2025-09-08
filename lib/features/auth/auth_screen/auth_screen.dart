import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:questionnaire/routes/app_router.gr.dart';

@RoutePage()
class AuthScreen extends StatelessWidget {
  const AuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black.withAlpha(80),
      body: Center(
        child: Container(
          width: 400,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
          ),
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Вход в систему',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  fontSize: 26,
                ),
              ),
              SizedBox(height: 16),
              TextField(decoration: InputDecoration(label: Text('Логин'))),
              SizedBox(height: 16),
              TextField(decoration: InputDecoration(label: Text('Пароль'))),
              SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  AutoRouter.of(context).replace(MainRoute());
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: Text('Войти'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
