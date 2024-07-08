import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppColors, QuestionHeader;

class QTypeMultipleChoice extends StatefulWidget {
  final String questionType;
  final String questionText;
  final int questionNo;
  final int totalQuestions;
  final Function(String?) onAnswerChanged;
  final String? selectedAnswer;
  final List<Map<String, String>> multipleChoiceOptions;

  const QTypeMultipleChoice({
    super.key,
    required this.questionType,
    required this.questionText,
    required this.questionNo,
    required this.totalQuestions,
    required this.onAnswerChanged,
    this.selectedAnswer,
    required this.multipleChoiceOptions,
  });

  @override
  State<QTypeMultipleChoice> createState() => _MultipleChoiceWidgetState();
}

class _MultipleChoiceWidgetState extends State<QTypeMultipleChoice> {
  String? _selectedAnswer;

  @override
  void initState() {
    super.initState();
    _selectedAnswer = widget.selectedAnswer;
  }

  @override
  void didUpdateWidget(QTypeMultipleChoice oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Update selected answer when widget updates
    if (widget.selectedAnswer != oldWidget.selectedAnswer) {
      setState(() {
        _selectedAnswer = widget.selectedAnswer;
      });
    }
  }

  void _handleMultipleChoiceAnswerChange(String? value) {
    setState(() {
      _selectedAnswer = value;
      // print('Selected answer changed to: $value');
      widget.onAnswerChanged(value);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 40.0, bottom: 30.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          QuestionHeader(
            questionType: widget.questionType,
            questionText: widget.questionText,
            questionNo: widget.questionNo,
            totalQuestions: widget.totalQuestions,
          ),
          const SizedBox(height: 10.0),
          ...widget.multipleChoiceOptions.map((option) {
            return RadioListTile<String>(
              title: Text(option['label'] ?? ''),
              value: option['value']!,
              groupValue: _selectedAnswer,
              activeColor: AppColors.tealishBlue,
              splashRadius: 13.0,
              selected: _selectedAnswer == option['value'],
              onChanged: _handleMultipleChoiceAnswerChange,
            );
          }).toList(),
        ],
      ),
    );
  }
}
