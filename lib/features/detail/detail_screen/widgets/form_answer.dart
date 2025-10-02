import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:questionnaire/features/create_question/screens/widgets/dropdown_menu_widget.dart';
import 'package:questionnaire/features/detail/bloc/detail_bloc.dart';
import 'package:questionnaire/models/answer_create.dart';
import 'package:questionnaire/models/department.dart';
import 'package:questionnaire/models/question.dart';

import '../../../../models/user.dart';
import '../../../repository/questionnaire_repository/questionnaire_repository.dart';

class FormAnswer extends StatefulWidget {
  const FormAnswer({
    super.key,
    required this.question,
    required this.departments,
    required this.user,
  });
  final Question question;
  final List<Department> departments;
  final User user;

  @override
  State<FormAnswer> createState() => _FormAnswerState();
}

class _FormAnswerState extends State<FormAnswer> {
  final _formKey = GlobalKey<FormState>();
  final _textController = TextEditingController();
  Department? _selectedDepartmentTo;

  void _submitForm(BuildContext context) {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    _formKey.currentState!.save();

    final answerData = AnswerCreate(
      body: _textController.text,
      departmentTo: _selectedDepartmentTo!.id,
      userId: widget.user.id,
      questionId: widget.question.id,
    );

    BlocProvider.of<DetailBloc>(context).add(SubmitAnswerEvent(answerData));
    _formKey.currentState!.reset();
    _textController.clear();
    setState(() => _selectedDepartmentTo = null);
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<DetailBloc, DetailState>(
      listener: (context, state) {
        if (state is DetailSumbitAnswerSuccess) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(
            backgroundColor: Colors.green,
            content: Text('Ответ успешно отправлен!')));
        } else if (state is DetailSumbitAnswerFailure) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(
            backgroundColor: Colors.red,
            content: Text('Что-то пошло не так(')));
        }
      },
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Icon(Icons.reply, color: Theme.of(context).primaryColor),
                    SizedBox(width: 8),
                    Text(
                      'Ответить на вопрос',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: Theme.of(context).primaryColor,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 16),

                DropdownMenuWidget(
                  values:
                      widget.departments
                          .map((department) => department.name)
                          .toList(),
                  hint: 'Выберите отдел адресата',
                  validator: (String? value) {
                    if (value == null || value.isEmpty) {
                      return 'Это поле обязательно для заполнения';
                    }
                    return null;
                  },
                  onChanged: (value) {
                    setState(() {
                      if (value == null) return;
                      _selectedDepartmentTo = widget.departments.firstWhere(
                        (department) => department.name == value,
                      );
                    });
                  },
                ),

                SizedBox(height: 16),

                TextFormField(
                  controller: _textController,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    labelText: 'Текст ответа',
                    alignLabelWithHint: true,
                    hintText: 'Введите ваш ответ...',
                    contentPadding: EdgeInsets.all(16),
                  ),
                  maxLines: 5,
                  minLines: 3,
                  validator: (value) {
                    if (value?.isEmpty ?? true) {
                      return 'Введите текст ответа';
                    }
                    return null;
                  },
                ),

                SizedBox(height: 20),

                Row(
                  children: [
                    Expanded(
                      child: SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blueGrey[50],
                            padding: EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          onPressed:
                              (widget.question.status != QuestionStatus.closed.name && widget.question.departmentFrom == widget.user.department!.name)
                                  ? () {
                                    BlocProvider.of<DetailBloc>(context).add(
                                      SubmitChangeStatusQuestionEvent(
                                        questionId: widget.question.id,
                                        status: QuestionStatus.closed
                                      ),
                                    );
                                  }
                                  : null,

                          child: Text(
                            'Закрыть вопрос',
                            style: TextStyle(
                              fontSize: 16,
                              color: Theme.of(context).primaryColor,
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 16),
                    Expanded(
                      child: SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            padding: EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          onPressed: () => _submitForm(context),
                          child: Text(
                            'Отправить ответ',
                            style: TextStyle(fontSize: 16),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
