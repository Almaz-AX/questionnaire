import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:questionnaire/features/detail/detail_screen/widgets/align_info_row.dart';
import 'package:questionnaire/features/repository/questionnaire_repository/questionnaire_repository.dart' show QuestionStatus;
import 'package:questionnaire/models/question.dart';

class QuestionContent extends StatelessWidget {
  final Question question;

  const QuestionContent({super.key, required this.question});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _Title(question),
            Row(
              children: [
                Icon(
                  Icons.question_answer,
                  color: Theme.of(context).primaryColor,
                ),
                SizedBox(width: 16),
                Text(
                  'Содержание вопроса:',
                 style: theme.textTheme.headlineMedium?.copyWith(
                    color: theme.primaryColor,
                ),)
              ],
            ),
            SizedBox(height: 12),
            Text(question.body, style: theme.textTheme.bodyLarge?.copyWith(
                height: 1.6,
                fontSize: 17,)),
          ],
        ),
      ),
    );
  }
}

class _Title extends StatelessWidget {
  const _Title(this.question);
  final Question question;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'Вопрос № ${question.rowNumber}',
          style: theme.textTheme.headlineLarge?.copyWith(
            color: theme.primaryColor,
            fontWeight: FontWeight.bold,
          ),
        ),
        
        SizedBox(height: 8),
        
        Text(
          '${question.productInfo.name} (машина ${question.productInfo.number})',
          style: theme.textTheme.titleLarge?.copyWith(
            color: Colors.grey[700],
          ),
        ),
        
        SizedBox(height: 20),
        
        // Выравнивание с фиксированной шириной меток
        AlignInfoRow(
          icon: Icons.person,
          label: 'Автор:',
          value: '${question.userInfo.lastName} ${question.userInfo.firstName} ${question.userInfo.middleName}',
        ),
        
        AlignInfoRow(
          icon: Icons.business,
          label: 'Отдел отправителя:',
          value: question.departmentFrom,
        ),
        
        AlignInfoRow(
          icon: Icons.group,
          label: 'Отдел получателя:',
          value: question.departmentTo,
        ),
        
        if (question.createdAt != null)
          AlignInfoRow(
            icon: Icons.calendar_today,
            label: 'Дата создания:',
            value: DateFormat('dd.MM.yyyy HH:mm').format(
              DateTime.fromMillisecondsSinceEpoch(question.createdAt! * 1000),
            ),
          ),
        
        AlignInfoRow(
          icon: Icons.category,
          label: 'Тип вопроса:',
          value: 'конструктивный',
        ),
        
        AlignInfoRow(
          icon: Icons.circle,
          label: 'Статус:',
          value: _getStatus(question.status),
          valueColor: Theme.of(context).primaryColor,
        ),
      ],
    );
  }

  String _getStatus(String status){
    if(question.status == QuestionStatus.open.name) {
      return 'Открыт';
      } else if (question.status == QuestionStatus.closed.name){ 
        return 'Закрыт';
        } 
          return 'Отменен';
          
  }

}
