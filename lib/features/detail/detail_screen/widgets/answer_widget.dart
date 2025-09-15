import 'package:flutter/material.dart';
import 'package:questionnaire/features/detail/detail_screen/widgets/align_info_row.dart';
import 'package:questionnaire/models/answer.dart';

class AnswerWidget extends StatelessWidget {
  const AnswerWidget(this.answers, {super.key});
  final List<Answer> answers;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.comment, color: Theme.of(context).primaryColor),
                SizedBox(width: 8),
                Text(
                  'Ответы (${answers.length})',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: Theme.of(context).primaryColor,
                  ),
                ),
              ],
            ),
            SizedBox(height: 12),
            ListView.separated(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: answers.length,
              itemBuilder: (context, index) {
                final answer = answers[index];
                return _AnswerItem(answer: answer);
              },
              separatorBuilder: (context, index) {
                return Divider(
                  height: 24,
                  thickness: 1,
                  color: Theme.of(context).primaryColor,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _AnswerItem extends StatelessWidget {
  final Answer answer;

  const _AnswerItem({required this.answer});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Заголовок ответа
           AlignInfoRow(
              icon: Icons.person,
              label: 'Автор:',
              value: '${answer.user.lastName} ${answer.user.firstName} ${answer.user.middleName}',
            ),
          AlignInfoRow(
              icon: Icons.business,
              label: 'Отдел отправителя:',
              value: answer.user.departmentFrom?? "",
            ),
            
            AlignInfoRow(
              icon: Icons.group,
              label: 'Отдел получателя:',
              value: answer.departmentTo,
            ),
          SizedBox(height: 16),

          // Текст ответа
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.message, size: 20, color: Colors.grey[600]),
              SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Ответ:',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey[700],
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      answer.body,
                      style: theme.textTheme.bodyLarge?.copyWith(
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}