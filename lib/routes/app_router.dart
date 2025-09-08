import 'package:auto_route/auto_route.dart';
import 'app_router.gr.dart';

@AutoRouterConfig(replaceInRouteName: 'Screen|Page,Route')
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [_mainNavigator, _authNavigator];

  //навигатор для главного экрана
  final _mainNavigator = AutoRoute(
    page: MainRoute.page,
    path: '/main',
    children: [
      AutoRoute(
        //мои вопросы
        path: 'my-questions',
        page: MyQuestionRouteWrapper.page,
        children: [
          AutoRoute(
            path: '',
            page: MyQuestionsRoute.page,
            usesPathAsKey: true,
            ),
          AutoRoute(
            path: 'detail/:questionId',
            page: DetailRoute.page,
            fullscreenDialog: true,
            usesPathAsKey: true
          ),
        ],
      ),

      // вопросы отделу
      AutoRoute(
        path: 'department-questions',
        page: DepartamentQuestionsRouteWrapper.page,
        children: [
          AutoRoute(path: '', page: DepartamentQuestionsRoute.page, usesPathAsKey: true),
          AutoRoute(path: 'detail/:questionId', page: DetailRoute.page, usesPathAsKey: true),
        ],
      ),
      //создать вопрос
      AutoRoute(path: 'create-questions', 
      page: CreateQuestionRouteWrapper.page, children: [AutoRoute(path: 'create-questions', 
      page: CreateQuestionRoute.page,)]),

      
     //все вопросы
       AutoRoute(
        path: 'all-questions',
        page: AllQuestionsRouteWrapper.page,
        children: [
          AutoRoute(path: '', page: AllQuestionsRoute.page, usesPathAsKey: true),
          AutoRoute(path: 'detail/:questionId', page: DetailRoute.page, usesPathAsKey: true),
        ],
      ),
    ],
  );
  // final _mainNavigator = AutoRoute(
  //   page: MainRoute.page,
  //   path: '/main',
  //   children: [
  //     // Прямые routes без лишней вложенности
  //     AutoRoute(path: 'my-questions', page: MyQuestionsRoute.page),
  //     AutoRoute(path: 'department-questions', page: DepartamentQuestionsRoute.page),
  //     AutoRoute(path: 'create-questions', page: CreateQuestionRoute.page),
  //     AutoRoute(path: 'all-questions', page: AllQuestionsRoute.page),
  //     // Детальные страницы
  //     AutoRoute(
  //       path: 'detail/:questionId',
  //       page: DetailRoute.page,
  //       fullscreenDialog: true,
  //     ),
  //   ],
  // );

  final _authNavigator = AutoRoute(initial: true, page: AuthRoute.page);

}