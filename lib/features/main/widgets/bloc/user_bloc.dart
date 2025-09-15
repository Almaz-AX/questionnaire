import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:questionnaire/features/repository/auth_repository/auth_repository.dart';
import 'package:questionnaire/models/user.dart';

part 'user_event.dart';
part 'user_state.dart';

class UserMenuBloc extends Bloc<UserEvent, UserState> {
  final AuthRepository repository;
  UserMenuBloc({required this.repository}) : super(UserInitial()) {
    on<UserEvent>(_onUserGetEvent);
  }

  Future<void> _onUserGetEvent(event, emit) async {
    emit(UserLoadingState());
    final user = await repository.getCurrentUser();
    emit(UserSuccessState(user: user));
  }
}
