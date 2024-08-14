import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppColors, QuestionHeader;

class QTypeTrueFalse extends StatefulWidget {
  final String? questionType;
  final String questionText;
  final int questionNo;
  final int totalQuestions;
  final Function(String?)? onAnswerChanged;
  final String? selectedAnswer;
  final List<Map<String, String>> trueFalseOptions;
  final bool isReadOnly;
  final String? answerStatus;
  final bool isReview;

  const QTypeTrueFalse({
    super.key,
    this.questionType,
    required this.questionText,
    required this.questionNo,
    required this.totalQuestions,
    this.onAnswerChanged,
    this.selectedAnswer,
    required this.trueFalseOptions,
    this.isReadOnly = false,
    this.answerStatus,
    required this.isReview,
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
    double bottomPadding = widget.isReview == true ? 15.0 : 30.0;
    return Padding(
      padding: EdgeInsets.only(left: 40.0, bottom: bottomPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          QuestionHeader(
            questionType: widget.questionType!,
            questionText: widget.questionText,
            questionNo: widget.questionNo,
            totalQuestions: widget.totalQuestions,
            isReview: widget.isReview,
          ),
          const SizedBox(height: 10.0),
          ...widget.trueFalseOptions.map((option) {
            bool isSelected = widget.selectedAnswer == option['value'];
            double leftPadding = widget.isReadOnly &&
                    widget.answerStatus != 'Not answered' &&
                    isSelected
                ? 30.0
                : 53.3;
            return Padding(
              padding: EdgeInsets.only(left: leftPadding),
              child: Row(
                children: [
                  if (widget.isReadOnly && isSelected) ...[
                    if (widget.answerStatus == 'Correct')
                      const Icon(Icons.check_rounded,
                          color: AppColors.greenTeal),
                    if (widget.answerStatus == 'Incorrect')
                      const Icon(Icons.close_rounded, color: AppColors.pink),
                  ],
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
