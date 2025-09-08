import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:questionnaire/features/injection_container.dart';
import 'package:questionnaire/features/questionnaire_repository/questionnaire_repository.dart';
import 'package:questionnaire/routes/app_router.gr.dart';

class UserMenu extends StatefulWidget {
  const UserMenu({super.key});

  @override
  State<UserMenu> createState() => _UserMenuState();
}

class _UserMenuState extends State<UserMenu> {
  final FocusNode _buttonFocusNode = FocusNode(debugLabel: 'Menu Button');

  @override
  void dispose() {
    _buttonFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final user = container<QuestionnaireRepository>().currenUser();
    return MenuAnchor(
      childFocusNode: _buttonFocusNode,
      menuChildren: <Widget>[
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text('${user.lastName} ${user.firstName} ${user.middleName}'),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text('Отдел: супер-конструкторский'),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text('Телефон: 25-28'),
        ),
        MenuItemButton(
          onPressed: () {
            AutoRouter.of(context).replace(AuthRoute());
          },
          child: const Text('Выйти'),
        ),
      ],
      builder: (_, MenuController controller, Widget? child) {
        return IconButton(
          focusNode: _buttonFocusNode,
          onPressed: () {
            if (controller.isOpen) {
              controller.close();
            } else {
              controller.open();
            }
          },
          icon: const Icon(Icons.person),
        );
      },
    );
  }
}
