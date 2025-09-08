// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:questionnaire/models/product.dart';
import 'package:questionnaire/models/question.dart';

import 'package:questionnaire/routes/app_router.gr.dart';

class QuestionCard extends StatelessWidget {
  const QuestionCard({super.key, required this.question});
  final Question question;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final screenWidth = MediaQuery.of(context).size.width;

    return Card(
      margin: const EdgeInsets.all(8),
      clipBehavior: Clip.hardEdge,
      child: InkWell(
        splashColor: Colors.blue.withAlpha(30),
        onTap: () => context.pushRoute(DetailRoute(questionId: question.id)),
        child: Container(
          padding: const EdgeInsets.all(16),
          width: double.infinity,
          constraints: const BoxConstraints(minHeight: 200),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTopSection(context, screenWidth),
              _buildSpacer(16),
              _buildQuestionContent(theme),
            ],
          ),
        ),
      ),
    );
  }

  // Общий метод для отступов
  Widget _buildSpacer(double height) => SizedBox(height: height);

  // Общий метод для горизонтальных отступов
  Widget _buildHorizontalSpacer(double width) => SizedBox(width: width);

  // Верхняя секция с адаптивным layout
  Widget _buildTopSection(BuildContext context, double screenWidth) {
    return switch (screenWidth) {
      < 900 => _buildCompactLayout(context),
      < 1200 => _buildMediumLayout(context),
      _ => _buildLargeLayout(context),
    };
  }

  Widget _buildLargeLayout(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildFlexibleSection(3, _buildTitleSection()),
        _buildHorizontalSpacer(20),
        _buildFlexibleSection(3, _buildDesignDocument()),
        _buildHorizontalSpacer(20),
        _buildFlexibleSection(2, _buildStatusInfo(context)),
      ],
    );
  }

  Widget _buildMediumLayout(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildExpandedSection(2, _buildTitleSection()),
        _buildHorizontalSpacer(16),
        _buildExpandedSection(
          2,
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildDesignDocument(),
              _buildSpacer(12),
              _buildStatusInfo(context),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCompactLayout(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildTitleSection(),
        _buildSpacer(16),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildExpandedSection(1, _buildDesignDocument()),
            _buildHorizontalSpacer(16),
            _buildStatusInfo(context),
          ],
        ),
      ],
    );
  }

  // Билдеры для секций
  Widget _buildFlexibleSection(int flex, Widget child) {
    return Flexible(flex: flex, child: child);
  }

  Widget _buildExpandedSection(int flex, Widget child) {
    return Expanded(flex: flex, child: child);
  }

  Widget _buildTitleSection() {
    return _Title(number: question.rowNumber, product: question.productInfo);
  }

  Widget _buildDesignDocument() {
    return _DesignDocument(
      tags: const [
        '74.05.2000.000.001',
        '74.05.2000.000.002',
        '74.05.2000.010.001',
        '74.05.2000.010.002',
      ],
    );
  }

  Widget _buildStatusInfo(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildStatusText(question.status, context),
        _buildSpacer(4),
        _buildDateText(context),
      ],
    );
  }

  Widget _buildStatusText(String status, BuildContext context) {
    Color? color = Colors.grey[200];
    String value = 'закрыт';
    if (status == 'open') {
      color = Colors.green;
      value = 'открыт';
    }
    return RichText(
      text: TextSpan(
        text: 'Cтатус: ',
        style: TextStyle(color: Colors.grey[700]),
        children: [TextSpan(text: value, style: TextStyle(color: color))],
      ),
    );
  }

  Widget _buildDateText(BuildContext context) {
    return Text(
      'Дата создания: ${_formatDate(question.createdAt!)}',
      style: Theme.of(context).textTheme.bodyMedium,
    );
  }

  String _formatDate(int timestamp) {
    return DateFormat(
      'dd.MM.yyyy',
    ).format(DateTime.fromMillisecondsSinceEpoch(timestamp * 1000));
  }

  Widget _buildQuestionContent(ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildQuestionHeader(theme),
        _buildSpacer(8),
        _buildQuestionBody(theme),
      ],
    );
  }

  Widget _buildQuestionHeader(ThemeData theme) {
    return Row(
      children: [
        Icon(Icons.question_answer, color: theme.primaryColor, size: 20),
        _buildHorizontalSpacer(8),
        Text(
          'Содержание вопроса:',
          style: theme.textTheme.titleMedium?.copyWith(
            color: theme.primaryColor,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _buildQuestionBody(ThemeData theme) {
    return Text(
      question.body,
      style: theme.textTheme.bodyMedium?.copyWith(height: 1.5),
    );
  }
}

class _DesignDocument extends StatelessWidget {
  const _DesignDocument({required this.tags});
  final List<String> tags;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isCompact = screenWidth < 1000;

    return Wrap(
      spacing: isCompact ? 6 : 8,
      runSpacing: 4,
      children: tags.map((tag) => _buildTag(context, tag, isCompact)).toList(),
    );
  }

  Widget _buildTag(BuildContext context, String tag, bool isCompact) {
    return GestureDetector(
      onTap: () => debugPrint('tag "$tag" tapped.'),
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: isCompact ? 6 : 8,
          vertical: isCompact ? 3 : 4,
        ),
        decoration: BoxDecoration(
          color: Colors.blue[50],
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: Colors.blue[100]!),
        ),
        child: Text(
          tag,
          style: TextStyle(
            color: Theme.of(context).primaryColor,
            fontSize: isCompact ? 14 : 16,
          ),
        ),
      ),
    );
  }
}

class _Title extends StatelessWidget {
  const _Title({required this.number, required this.product});
  final int number;
  final Product product;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isCompact = MediaQuery.of(context).size.width < 1000;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildTitleText('Вопрос № $number', theme, isCompact),
        const SizedBox(height: 6),
        _buildSubtitleText(
          '${product.name} (машина ${product.number})',
          theme,
          isCompact,
        ),
      ],
    );
  }

  Widget _buildTitleText(String text, ThemeData theme, bool isCompact) {
    return Text(
      text,
      style: theme.textTheme.headlineSmall?.copyWith(
        color: theme.primaryColor,
        fontWeight: FontWeight.bold,
        fontSize: isCompact ? 20 : 24,
      ),
    );
  }

  Widget _buildSubtitleText(String text, ThemeData theme, bool isCompact) {
    return Text(
      text,
      style: theme.textTheme.titleMedium?.copyWith(
        color: Colors.grey[700],
        fontSize: isCompact ? 16 : 18,
      ),
    );
  }
}
