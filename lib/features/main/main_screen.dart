import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:questionnaire/assets.dart';
import 'package:go_router/go_router.dart';
import 'package:questionnaire/features/injection_container.dart';
import 'package:questionnaire/features/main/widgets/bloc/user_bloc.dart';
import 'package:questionnaire/features/main/widgets/user_menu.dart';
import 'package:url_launcher/url_launcher.dart';

class MainScreen extends StatelessWidget {
  final Widget child;

  const MainScreen({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final currentPath = GoRouterState.of(context).uri.path;
    final selectedIndex = _getSelectedIndex(currentPath);

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [ImageIcon(AssetImage(Assets.logo), color: Colors.white)],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: BlocProvider(
              create:
                  (context) => container<UserMenuBloc>()..add(UserGetEvent()),
              child: UserMenu(),
            ),
          ),
        ],
      ),
      body: Row(
        children: [
          // NavigationRail сайдбар
          _buildNavigationRail(selectedIndex, context),

          // Вертикальный разделитель
          const VerticalDivider(thickness: 1, width: 1),

          // Основной контент
          Expanded(child: child),
        ],
      ),
    );
  }

  Widget _buildNavigationRail(int selectedIndex, BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 250),
      child: NavigationRail(
        elevation: 5,
        extended: true,
        selectedIndex: selectedIndex,
        onDestinationSelected:
            (index) => _onDestinationSelected(index, context),
        destinations: [
          NavigationRailDestination(
            icon: Icon(Icons.question_answer),
            selectedIcon: Icon(Icons.question_answer, color: Colors.blue),
            label: Text('Мои вопросы'),
          ),
          NavigationRailDestination(
            icon: Icon(Icons.business_rounded),
            selectedIcon: Icon(Icons.business_rounded, color: Colors.blue),
            label: Text('Вопросы отделу'),
          ),
          NavigationRailDestination(
            icon: Icon(Icons.queue),
            selectedIcon: Icon(Icons.queue, color: Colors.blue),
            label: Text('Задать вопрос'),
          ),
          NavigationRailDestination(
            icon: Icon(Icons.manage_search_outlined),
            selectedIcon: Icon(
              Icons.manage_search_outlined,
              color: Colors.blue,
            ),
            label: Text('Все вопросы'),
          ),

          NavigationRailDestination(
            padding: EdgeInsets.only(top: 20),
            icon: Icon(Icons.archive),
            selectedIcon: Icon(Icons.archive, color: Colors.blue),
            label: Text('Архив'),
          ),
        ],
      ),
    );
  }

  int _getSelectedIndex(String currentPath) {
    if (currentPath.contains('my-questions')) return 0;
    if (currentPath.contains('department-questions')) return 1;
    if (currentPath.contains('create-questions')) return 2;
    if (currentPath.contains('all-questions')) return 3;
    return 1;
  }

  void _onDestinationSelected(int index, BuildContext context) async {
    final paths = [
      '/main/my-questions',
      '/main/department-questions',
      '/main/create-questions',
      '/main/all-questions',
      '/archive',
    ];
    final path = paths[index];

    if (kIsWeb && path == '/archive') {
      final currentUrl = Uri.base.toString();
      final baseUrl = currentUrl.replaceAll(RegExp(r'#.*'), '');
      print('$baseUrl#/archive');

      await launchUrl(
        Uri.parse('$baseUrl#/archive'), // ← Обновляем URL
        webOnlyWindowName: '_blank',
      );
    } else {
      context.go(path);
    }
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
