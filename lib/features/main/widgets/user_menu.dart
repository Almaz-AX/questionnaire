import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:questionnaire/features/auth/bloc/auth_bloc.dart';
import 'package:questionnaire/features/main/widgets/bloc/user_bloc.dart';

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
    return BlocBuilder<UserMenuBloc, UserState>(
      builder: (context, state) {
        if (state is UserSuccessState) {
          return MenuAnchor(
            childFocusNode: _buttonFocusNode,
            menuChildren: <Widget>[
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  '${state.user.lastName} ${state.user.firstName} ${state.user.middleName}',
                ),
              ),
              if (state.user.department != null)
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text('Отдел: ${state.user.department!.name}'),
                ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text('Телефон: 25-28'),
              ),
              MenuItemButton(
                onPressed: () {
                  BlocProvider.of<AuthBloc>(context).add(AuthLogoutRequested());
                  //context.replace('/auth');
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
        } else {
          return Container();
        }
      },
    );
  }
}
