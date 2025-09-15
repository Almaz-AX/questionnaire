part of 'archive_bloc.dart';

class ArchiveState extends Equatable {
  final bool isLoading;
  final String? error;

  /// Корневые элементы (файлы/папки)
  final List<Drawing> root;

  /// Открыты ли каталоги
  final Map<String, bool> expanded;

  /// Кэш содержимого каталогов: path -> items
  final Map<String, List<Drawing>> dirCache;

  /// Пути, которые прямо сейчас грузятся
  final Set<String> loadingPaths;

  /// Текущий выбранный файл (PDF)
  final Drawing? selected;

  const ArchiveState({
    this.isLoading = false,
    this.error,
    this.root = const [],
    this.expanded = const {},
    this.dirCache = const {},
    this.loadingPaths = const {},
    this.selected,
  });

  ArchiveState copyWith({
    bool? isLoading,
    String? error,
    List<Drawing>? root,
    Map<String, bool>? expanded,
    Map<String, List<Drawing>>? dirCache,
    Set<String>? loadingPaths,
    Drawing? selected,
  }) {
    return ArchiveState(
      isLoading: isLoading ?? this.isLoading,
      error: error,
      root: root ?? this.root,
      expanded: expanded ?? this.expanded,
      dirCache: dirCache ?? this.dirCache,
      loadingPaths: loadingPaths ?? this.loadingPaths,
      selected: selected ?? this.selected,
    );
  }

  @override
  List<Object?> get props => [isLoading, error, root, expanded, dirCache, loadingPaths, selected];
}