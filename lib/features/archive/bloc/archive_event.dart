part of 'archive_bloc.dart';

@immutable
sealed class ArchiveEvent extends Equatable {
  const ArchiveEvent();
  @override
  List<Object?> get props => [];
}

final class ArchiveInit extends ArchiveEvent {}

final class ArchiveToggleDir extends ArchiveEvent {
  final String path;
  const ArchiveToggleDir({required this.path});
  @override
  List<Object?> get props => [path];
}

class ArchiveSelectFile extends ArchiveEvent {
  final Drawing file;

  const ArchiveSelectFile({required this.file});
  @override List<Object?> get props => [file];

}
