import 'package:flutter/material.dart';
import 'package:questionnaire/assets.dart';
import 'package:go_router/go_router.dart';
import 'package:questionnaire/features/main/widgets/user_menu.dart';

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
          children: [
            ImageIcon(AssetImage(Assets.logo), color: Colors.white),
            const SizedBox(width: 8),
            const Text('Questionnaire'),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: UserMenu(),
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
        //extended: true,
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) => _onDestinationSelected(index, context),
        labelType: NavigationRailLabelType.all,
        destinations: const [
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
            selectedIcon: Icon(Icons.manage_search_outlined, color: Colors.blue),
            label: Text('Все вопросы'),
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
    return 0;
  }

  void _onDestinationSelected(int index, BuildContext context) {
    final paths = [
      '/main/my-questions',
      '/main/department-questions',
      '/main/create-questions',
      '/main/all-questions'
    ];
    context.go(paths[index]);
  }
}

class Archive extends StatelessWidget {
  const Archive({super.key});

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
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
