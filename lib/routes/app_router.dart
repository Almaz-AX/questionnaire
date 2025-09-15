import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:questionnaire/features/all_questions/screens/all_questions_screen.dart';
import 'package:questionnaire/features/archive/archive_screen.dart';
import 'package:questionnaire/features/auth/auth_screen/auth_screen.dart';
import 'package:questionnaire/features/auth/bloc/auth_bloc.dart'
    show AuthAuthenticated, AuthBloc;
import 'package:questionnaire/features/create_question/screens/create_question_screen.dart';
import 'package:questionnaire/features/departament_questions/screens/departament_questions_screen.dart';
import 'package:questionnaire/features/detail/detail_screen/detail_screen.dart';
import 'package:questionnaire/features/injection_container.dart';
import 'package:questionnaire/features/main/main_screen.dart';
import 'package:questionnaire/features/my_questions/screens/my_questions_screen.dart';
import 'package:questionnaire/features/repository/auth_repository/auth_repository.dart';

GoRouter createRoute(context) => GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      redirect: (context, state) async {
        if (state.uri.path == '/archive') return null;
        final isLoggedIn =
            await container<AuthRepository>()
                .isAuthenticated(); // твоя проверка      
        // дефолт при пустом пути:
        return isLoggedIn ? '/main/department-questions' : '/auth';
      },
    ),

    GoRoute(
      path: '/auth',
      name: 'auth',
      builder: (context, state) => const AuthScreen(),
    ),

    GoRoute(
      path: '/archive',
      name: 'archive',
      builder: (context, state) => const ArchiveScreen(),
    ),

    ShellRoute(
      builder: (context, state, child) => MainScreen(child: child),
      routes: [
        // Главный маршрут с редиректом
        GoRoute(
          path: '/main',
          redirect: (context, state) => '/main/department-questions',
        ),
        // Все остальные routes остаются без изменений
        GoRoute(
          path: '/main/my-questions',
          name: 'myQuestions',
          builder: (context, state) => MyQuestionsScreen.create(),
          routes: [
            GoRoute(
              path: 'detail/:questionId',
              name: 'myQuestionsDetail',
              builder: (context, state) {
                final questionId = int.parse(
                  state.pathParameters['questionId'] as String,
                );
                return DetailScreen.create(questionId: questionId);
              },
            ),
          ],
        ),

        GoRoute(
          path: '/main/department-questions',
          name: 'departmentQuestions',
          builder: (context, state) => DepartamentQuestionsScreen.create(),
          routes: [
            GoRoute(
              path: 'detail/:questionId',
              name: 'departmentQuestionsDetail',
              builder: (context, state) {
                final questionId = int.parse(
                  state.pathParameters['questionId'] as String,
                );
                return DetailScreen.create(questionId: questionId);
              },
            ),
          ],
        ),

        GoRoute(
          path: '/main/create-questions',
          name: 'createQuestions',
          builder: (context, state) => CreateQuestionScreen.create(),
        ),

        GoRoute(
          path: '/main/all-questions',
          name: 'allQuestions',
          builder: (context, state) => AllQuestionsScreen.create(),
          routes: [
            GoRoute(
              path: 'detail/:questionId',
              name: 'allQuestionsDetail',
              builder: (context, state) {
                final questionId = int.parse(
                  state.pathParameters['questionId'] as String,
                );
                return DetailScreen.create(questionId: questionId);
              },
            ),
          ],
        ),
      ],
    ),
  ],
  redirect: (context, state) => _handleNavigation(context, state),
  refreshListenable: GoRouterRefreshStream(
    BlocProvider.of<AuthBloc>(context).stream,
  ),
);

String? _handleNavigation(BuildContext context, GoRouterState state) {
  debugPrint('[router] incoming: ${state.uri}');
  if (state.matchedLocation.startsWith('/archive')) return '/archive';
  final authState = BlocProvider.of<AuthBloc>(context).state;

  final isAuthRoute = state.matchedLocation == '/auth';
  final isMainRoute = state.matchedLocation.startsWith('/main');

  if (authState is! AuthAuthenticated && isMainRoute) {
    return '/auth';
  }

  if (authState is AuthAuthenticated && isAuthRoute) {
    return '/main/department-questions';
  }

  // Обработка навигации между детальными экранами
  final currentLocation = state.uri.path;
  final newLocation = state.matchedLocation; // Текущий matching route

  // Проверяем, переходим ли мы с детального экрана
  final isComingFromDetail = _isDetailScreen(currentLocation);
  final isGoingToMain = _isMainScreen(newLocation);

  if (isComingFromDetail && isGoingToMain) {
    // Если переходим с детального экрана на главный - это навигация назад
    return null; // Разрешаем навигацию
  }

  // Если пытаемся перейти на другой раздел из детального экрана
  if (isComingFromDetail && _isOtherMainScreen(newLocation, currentLocation)) {
    // Сначала нужно закрыть детальный экран
    return _getParentRoute(currentLocation);
  }

  return null;
}

bool _isDetailScreen(String path) {
  return path.contains('/detail/');
}

bool _isMainScreen(String path) {
  return path == '/main/my-questions' ||
      path == '/main/department-questions' ||
      path == '/main/all-questions' ||
      path == '/main/create-questions';
}

bool _isOtherMainScreen(String newPath, String currentPath) {
  if (!_isMainScreen(newPath)) return false;

  final currentBase = _getBaseRoute(currentPath);
  final newBase = _getBaseRoute(newPath);

  return currentBase != newBase;
}

String _getBaseRoute(String path) {
  if (path.contains('my-questions')) return 'my-questions';
  if (path.contains('department-questions')) return 'department-questions';
  if (path.contains('all-questions')) return 'all-questions';
  if (path.contains('create-questions')) return 'create-questions';
  return '';
}

String _getParentRoute(String detailPath) {
  if (detailPath.contains('my-questions/detail')) {
    return '/main/my-questions';
  } else if (detailPath.contains('department-questions/detail')) {
    return '/main/department-questions';
  } else if (detailPath.contains('all-questions/detail')) {
    return '/main/all-questions';
  }
  return '/main';
}

class GoRouterRefreshStream extends ChangeNotifier {
  GoRouterRefreshStream(Stream<dynamic> stream) {
    //  notifyListeners();
    _subscription = stream.asBroadcastStream().listen(
      (dynamic _) => notifyListeners(),
    );
  }

  late final StreamSubscription<dynamic> _subscription;

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}
