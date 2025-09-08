part of 'filter_bloc.dart';

@immutable
sealed class FilterEvent {}

final class FilterGetEvent extends FilterEvent{}