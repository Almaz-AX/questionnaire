import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:questionnaire/features/all_questions/bloc/all_questions_bloc/all_questions_bloc.dart';
import 'package:questionnaire/features/all_questions/bloc/filter_bloc/filter_bloc.dart';
import 'package:questionnaire/features/create_question/screens/widgets/dropdown_menu_widget.dart';
import 'package:questionnaire/features/repository/questionnaire_repository/questions_params.dart';
import 'package:questionnaire/models/department.dart';
import 'package:questionnaire/models/product.dart';

class Filters extends StatelessWidget {
  const Filters({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FilterBloc, FilterState>(
      builder: (context, state) {
        if (state is FilterSuccess) {
          return _FilterForm(
            departments: state.departments,
            products: state.products,
          );
        }
        return Container();
      },
    );
  }
}

class _FilterForm extends StatefulWidget {
  const _FilterForm({required this.departments, required this.products});
  final List<Department> departments;
  final List<Product> products;
  @override
  State<_FilterForm> createState() => _FilterFormState();
}

class _FilterFormState extends State<_FilterForm> {
  final _formKey = GlobalKey<FormState>();
  String? _selectedProductNumber;
  String? _selectedProductName;
  Product? _selectedProduct;
  Department? _selectedDepartmentTo;
  List<String> _productsNumber = [];
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(10),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Form(
        key: _formKey,
        child: Row(
          children: [
            Expanded(
              child: DropdownMenuWidget(
                values:
                    widget.departments
                        .map((department) => department.name)
                        .toList(),
                hint: 'Выберите отдел инициатора вопроса',
                onChanged: (value) {
                  setState(() {
                    if (value == null) {
                      return;
                    }
                    _selectedDepartmentTo = widget.departments.firstWhere(
                      (department) => department.name == value,
                    );
                  });
                },
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: DropdownMenuWidget(
                values:
                    widget.products
                        .map((product) => product.name)
                        .toSet()
                        .toList(),
                hint: 'Выберите изделие',
                onSaved: (value) => _selectedProductName = value,
                onChanged: (value) {
                  setState(() {
                    _selectedProductName = value;
                    _selectedProduct = null;
                    _selectedProductNumber = null;
                    _getProductsNumber(widget.products);
                  });
                },
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: DropdownMenuWidget(
                initialValue: _selectedProductNumber,
                values: _productsNumber,
                hint: 'Выберите номер изделия',
                onChanged: (value) async {
                  if (!mounted) return;
                  if (!_productsNumber.contains(value)) return;
                  if (value == null) {
                    return;
                  }
                  setState(() {
                    _selectedProductNumber = value;
                    _selectedProduct = widget.products.firstWhere(
                      (product) =>
                          product.name == _selectedProductName &&
                          product.number.toString() == value,
                    );
                  });
                },
              ),
            ),
            const SizedBox(width: 16),
            IconButton(
              onPressed: () {
                _submitForm(context);
              },
              icon: Icon(
                Icons.filter_alt,
                color: Theme.of(context).primaryColor,
                size: 32,
              ),
              tooltip: 'Применить фильтры',
            ),
            if (_selectedDepartmentTo != null || _selectedProductName != null)
              IconButton(
                onPressed: () {
                  setState(() {
                    _selectedDepartmentTo = null;
                    _selectedProductName = null;
                    _selectedProduct = null;
                    _selectedProductNumber = null;
                    _productsNumber = [];
                  });
                  _formKey.currentState?.reset();
                  _submitForm(context);
                },
                icon: Icon(Icons.clear, size: 32),
                tooltip: 'Очистить фильтры',
              ),
          ],
        ),
      ),
    );
  }

  void _submitForm(BuildContext context) {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    _formKey.currentState!.save();
    final filterData = QuestionsParams(
      departmentId: _selectedDepartmentTo?.id,
      productName: _selectedProductName,
      productNumber: _selectedProduct?.number,
    );
    //очистка исходного списка
    BlocProvider.of<AllQuestionsBloc>(context).add(AllQuestionsClearEvent());
    // Отправка в BLoC
    BlocProvider.of<AllQuestionsBloc>(
      context,
    ).add(AllQuestionsGetEvent(params: filterData));
    //_formKey.currentState!.reset();
  }

  void _getProductsNumber(List<Product> products) {
    if (_selectedProductName == null) {
      _productsNumber = [];
    }
    _productsNumber =
        products
            .where((product) => product.name == _selectedProductName)
            .map((product) => product.number.toString())
            .toList();
  }
}
