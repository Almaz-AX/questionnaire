part of 'filter_bloc.dart';

@immutable
sealed class FilterState {}

final class FilterInitial extends FilterState {}

final class FilterLoading extends FilterState {}

final class FilterSuccess extends FilterState {
  final List<Department> departments;
  final List<Product> products;

  FilterSuccess({required this.departments, required this.products});
}

final class FilterFailure extends FilterState {
  final String message;

  FilterFailure({required this.message});
}
