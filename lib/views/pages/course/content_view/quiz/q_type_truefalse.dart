import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppColors, QuestionHeader;

class QTypeTrueFalse extends StatefulWidget {
  final String questionType;
  final String questionText;
  final int questionNo;
  final int totalQuestions;
  final Function(String?)? onAnswerChanged;
  final String? selectedAnswer;
  final List<Map<String, String>> trueFalseOptions;
  final bool isReadOnly;

  const QTypeTrueFalse({
    super.key,
    required this.questionType,
    required this.questionText,
    required this.questionNo,
    required this.totalQuestions,
    required this.onAnswerChanged,
    this.selectedAnswer,
    required this.trueFalseOptions,
    this.isReadOnly = false,
  });

  @override
  State<QTypeTrueFalse> createState() => _TrueFalseWidgetState();
}

class _TrueFalseWidgetState extends State<QTypeTrueFalse> {
  String? _selectedAnswer;

  @override
  void initState() {
    super.initState();
    _selectedAnswer = widget.selectedAnswer;
  }

  @override
  void didUpdateWidget(QTypeTrueFalse oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Update selected answer when widget updates
    if (widget.selectedAnswer != oldWidget.selectedAnswer) {
      setState(() {
        _selectedAnswer = widget.selectedAnswer;
      });
    }
  }

  void _handleTrueFalseAnswerChange(String? value) {
    if (!widget.isReadOnly) {
      setState(() {
        _selectedAnswer = value;
        // print('Selected answer changed to: $value');
        if (widget.onAnswerChanged != null) {
          widget.onAnswerChanged!(value);
        }
      });
    }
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
          ...widget.trueFalseOptions.map((option) {
            return Padding(
              padding: const EdgeInsets.only(left: 30.0),
              child: Row(
                children: [
                  if (widget.isReadOnly)
                    const Icon(
                      Icons.check_rounded,
                      color: AppColors.green,
                    ),
                  Expanded(
                    child: RadioListTile<String>(
                      title: Text(option['label'] ?? ''),
                      value: option['value']!,
                      groupValue: _selectedAnswer,
                      activeColor: AppColors.tealishBlue,
                      splashRadius: 13.0,
                      selected: _selectedAnswer == option['value'],
                      onChanged: widget.isReadOnly
                          ? null
                          : _handleTrueFalseAnswerChange,
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        ],
      ),
    );
  }
}
