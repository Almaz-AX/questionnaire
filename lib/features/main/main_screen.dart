

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:questionnaire/assets.dart';
import 'package:questionnaire/features/main/widgets/user_menu.dart';
import 'package:questionnaire/routes/app_router.gr.dart';

@RoutePage()
class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AutoTabsRouter.pageView(
      homeIndex: 0,
      routes: const [
        MyQuestionRouteWrapper(),
        DepartamentQuestionsRouteWrapper(),
        CreateQuestionRoute(),
        AllQuestionsRouteWrapper(),
      ],
      builder: (BuildContext context, child, _) {
        return DefaultTabController(
          length: 2,
          child: Scaffold(
            appBar: MainAppBar(),
            body: TabBarView(children: [Questionare(child: child), Archive()]),
          ),
        );
      },
    );
  }
}

class Archive extends StatelessWidget {
  const Archive({super.key});

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}

class Questionare extends StatelessWidget {
  const Questionare({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 250),
          child: NavigationRail(
            elevation: 5,
            extended: true,
            selectedIndex: AutoTabsRouter.of(context).activeIndex,
            onDestinationSelected: (index) {
              AutoTabsRouter.of(context).setActiveIndex(index);
              //html.window.history.pushState(null, '', '/main?tab=$index');
            },
            destinations: const <NavigationRailDestination>[
              NavigationRailDestination(
                icon: Icon(Icons.question_answer),
                label: Text('Мои вопросы'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.business_rounded),
                label: Text('Вопросы отделу'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.queue),
                label: Text('Задать вопрос'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.manage_search_outlined),
                label: Text('Все вопросы'),
              ),
            ],
          ),
        ),
        const VerticalDivider(thickness: 1, width: 1),
        Expanded(child: child),
      ],
    );
  }
}

class MainAppBar extends StatelessWidget implements PreferredSizeWidget {
  const MainAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: AppBar(
        title: Row(
          children: [ImageIcon(AssetImage(Assets.logo), color: Colors.white)],
        ),
        bottom: const TabBar(
          labelColor: Colors.white,
          tabs: [
            Tab(icon: Icon(Icons.question_mark), text: 'Журнал вопросов'),
            Tab(icon: Icon(Icons.archive), text: 'Архив'),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: UserMenu(),
          ),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(120);
}
