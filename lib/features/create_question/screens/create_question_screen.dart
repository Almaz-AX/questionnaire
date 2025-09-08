// ignore_for_file: public_member_api_docs, sort_constructors_first


import 'package:flutter/material.dart';
import 'package:questionnaire/features/create_question/bloc/create_question_bloc.dart';
import 'package:questionnaire/features/questionnaire_repository/questionnaire_repository.dart';
import 'package:questionnaire/models/question_create.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../models/department.dart';
import '../../../models/product.dart';
import '../../../models/tag.dart';
import '../../injection_container.dart';
import 'widgets/dropdown_menu_widget.dart';


class CreateQuestionScreen extends StatefulWidget {
  const CreateQuestionScreen({super.key});

  static Widget create(){
    return BlocProvider(
      create: (context) =>
              container<CreateQuestionBloc>()..add(GetQuestionParamsEvent()),
      child: CreateQuestionScreen()
    );
  }

  @override
  State<CreateQuestionScreen> createState() => _CreateQuestionScreenState();
}

class _CreateQuestionScreenState extends State<CreateQuestionScreen> {
  final _formKey = GlobalKey<FormState>();
  String? _selectedProductNumber;
  String? _selectedProductName;
  Product? _selectedProduct;
  Department? _selectedDepartmentTo;
  Tag? _selectedTag;
  String? _bodyQuestion;
  List<String> _prodcutsNumber = [];
  void _submitForm(BuildContext context) {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    _formKey.currentState!.save();
    final questionData = QuestionCreate(
      title: 'string string',
      body: _bodyQuestion!,
      departmentFrom:
          container<QuestionnaireRepository>().currenUser().departmentId!,
      departmentTo: _selectedDepartmentTo!.id,
      userId: container<QuestionnaireRepository>().currenUser().id,
      productId: _selectedProduct!.id,
      tagId: _selectedTag!.value,
    );

    // Отправка в BLoC
    BlocProvider.of<CreateQuestionBloc>(
      context,
    ).add(SubmitQuestionEvent(questionData));
    _formKey.currentState!.reset();
    BlocProvider.of<CreateQuestionBloc>(context).add(GetQuestionParamsEvent());
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CreateQuestionBloc, CreateQuestionState>(
      listener: (context, state) {
        if (state is CreateQuestionSubmitSuccess) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('Вопрос создан успешно!')));
        } else if (state is CreateQuestionFailure) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('Что-то пошло не так(')));
        }
      },
      builder: (context, state) {
        if (state is CreateQuestionInitial) {
          return Container();
        } else if (state is CreateQuestionLoading) {
          return Center(child: CircularProgressIndicator());
        } else if (state is CreateQuestionParamsGetSuccess) {
          return _buildQuestionForm(context, state);
        }
        return _buildQuestionForm(context, null);
      },
    );
  }

  Widget _buildQuestionForm(
    BuildContext context,
    CreateQuestionParamsGetSuccess? state,
  ) {
    return Form(
      key: _formKey,
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0),
          child: Column(
            children: [
              SizedBox(height: 16),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      children: [
                        DropdownMenuWidget(
                          values:
                              state != null
                                  ? state.products
                                      .map((product) => product.name)
                                      .toSet()
                                      .toList()
                                  : [],
                          hint: 'Выберите изделия',
                          validator: validator,
                          onSaved: (value) => _selectedProductName = value,
                          onChanged: (value) {
                            setState(() {
                              _selectedProductName = value;
                              _selectedProduct = null;
                              _selectedProductNumber = null;
                              if (state == null) {
                                return;
                              }
                              _getProductsNumber(state.products);
                            });
                          },
                        ),
                        DropdownMenuWidget(
                          initialValue: _selectedProductNumber,
                          values: _prodcutsNumber,
                          hint: 'Выберите номер изделия',
                          validator: validator,
                          onChanged: (value) async {
                            if (!mounted) return;
                            if (!_prodcutsNumber.contains(value)) return;
                            if (state == null || value == null) {
                              return;
                            }
                            setState(() {
                              _selectedProductNumber = value;
                              _selectedProduct = state.products.firstWhere(
                                (product) =>
                                    product.name == _selectedProductName &&
                                    product.number.toString() == value,
                              );
                            });
                          },
                        ),
                        DropdownMenuWidget(
                          values:
                              state != null
                                  ? state.departments
                                      .map((department) => department.name)
                                      .toList()
                                  : [],
                                  validator: validator,
                          hint: 'Выберите отдел адресата',
                          onChanged: (value) {
                            setState(() {
                              if (state == null || value == null) {
                                return;
                              }
                              _selectedDepartmentTo = state.departments
                                  .firstWhere(
                                    (department) => department.name == value,
                                  );
                            });
                          },
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        DropdownMenuWidget(
                          values:
                              state != null
                                  ? state.tags.map((tag) => tag.label).toList()
                                  : [],
                          hint: 'Тип вопроса',
                          validator: validator,
                          onChanged: (value) {
                            setState(() {
                              if (state == null || value == null) {
                                return;
                              }
                              _selectedTag = state.tags.firstWhere(
                                (tag) => tag.label == value,
                              );
                            });
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 24),
              Container(
                constraints: BoxConstraints(maxHeight: 400),
                child: TextFormField(
                  validator: validator,
                  onChanged: (value) => _bodyQuestion = value,
                  maxLines: null,
                  expands: true,
                  textAlignVertical: TextAlignVertical.top,
                  decoration: InputDecoration(
                    alignLabelWithHint: true,
                    hintText: 'Введите текст вопроса',
                  ),
                ),
              ),
              SizedBox(height: 16),
              ElevatedButton(
                onPressed:
                    state != null
                        ? () {
                          _submitForm(context);
                        }
                        : null,
                child: Text('Задать вопрос'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String? validator(String? value) {
      if (value == null || value.isEmpty) {
        return 'Это поле обязательно для заполнения';
      }
      return null;
    }

  void _getProductsNumber(List<Product> products) {
    if (_selectedProductName == null) {
      _prodcutsNumber = [];
    }
    _prodcutsNumber =
        products
            .where((product) => product.name == _selectedProductName)
            .map((product) => product.number.toString())
            .toList();
  }
}
