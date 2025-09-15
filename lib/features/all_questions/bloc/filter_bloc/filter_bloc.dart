import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:questionnaire/features/repository/questionnaire_repository/questionnaire_repository.dart';
import 'package:questionnaire/models/department.dart';
import 'package:questionnaire/models/product.dart';

part 'filter_event.dart';
part 'filter_state.dart';

class FilterBloc extends Bloc<FilterEvent, FilterState> {
  final QuestionnaireRepository repository;
  FilterBloc({required this.repository}) : super(FilterInitial()) {
    on<FilterGetEvent>(_onFilterGetEvent);
  }

  Future<void> _onFilterGetEvent(
    FilterGetEvent event,
    Emitter<FilterState> emit,
  ) async {
    emit(FilterLoading());
    try {
      final departments = await repository.getDepartments();
      final products = await repository.getProducts();
      emit(FilterSuccess(departments: departments, products: products));
    } catch (e) {
      emit(FilterFailure(message: e.toString()));
    }
  }
}
