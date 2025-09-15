import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';
import 'package:questionnaire/features/repository/questionnaire_repository/drawing_list_params.dart';
import 'package:questionnaire/features/repository/questionnaire_repository/questionnaire_repository.dart';
import 'package:questionnaire/models/drawing.dart';

part 'archive_event.dart';
part 'archive_state.dart';

class ArchiveBloc extends Bloc<ArchiveEvent, ArchiveState> {
  final QuestionnaireRepository repository;
  ArchiveBloc({required this.repository}) : super(ArchiveState()) {
    on<ArchiveInit>(_onInit);
    on<ArchiveToggleDir>(_onToggleDir);
    on<ArchiveSelectFile>((e, emit) => emit(state.copyWith(selected: e.file)));
  }
  Future<void> _onInit(ArchiveInit e, Emitter<ArchiveState> emit) async {
    emit(state.copyWith(isLoading: true, error: null));
    try {
      final list = await repository.getGrawingList(
        DrawingListParams(path: null, page: 1, perPage: 100),
      );
      emit(state.copyWith(
        isLoading: false,
        root: list.items,
      ));
    } catch (err) {
      emit(state.copyWith(isLoading: false, error: err.toString()));
    }
  }

  Future<void> _onToggleDir(ArchiveToggleDir e, Emitter<ArchiveState> emit) async {
    final expanded = Map<String, bool>.from(state.expanded);
    final cache = Map<String, List<Drawing>>.from(state.dirCache);
    final isOpen = expanded[e.path] == true;
    if (isOpen) {
      expanded[e.path] = false;
      emit(state.copyWith(expanded: expanded));
      return;
    }
    expanded[e.path] = true;
    emit(state.copyWith(expanded: expanded, loadingPaths: {...state.loadingPaths, e.path}));

    try {
      if (!cache.containsKey(e.path)) {
        final list = await repository.getGrawingList(
          DrawingListParams(path: e.path, page: 1, perPage: 100),
        );
        cache[e.path] = list.items;
      }
      final lp = Set<String>.from(state.loadingPaths)..remove(e.path);
      emit(state.copyWith(dirCache: cache, loadingPaths: lp));
    } catch (err) {
      final lp = Set<String>.from(state.loadingPaths)..remove(e.path);
      emit(state.copyWith(loadingPaths: lp, error: err.toString()));
    }
  }
}
