import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppResponsive, AppText, QuestionHeader;

class QTypeMultiChoiceRadio extends StatefulWidget {
  final String? questionType;
  final String questionText;
  final int questionNo;
  final int totalQuestions;
  final Function(String?)? onAnswerChanged;
  final String? selectedAnswer;
  final List<Map<String, String>> multipleChoiceOptions;
  final bool isReadOnly;
  final String? answerStatus;
  final bool isReview;

  const QTypeMultiChoiceRadio({
    super.key,
    required this.questionType,
    required this.questionText,
    required this.questionNo,
    required this.totalQuestions,
    required this.onAnswerChanged,
    this.selectedAnswer,
    required this.multipleChoiceOptions,
    this.isReadOnly = false,
    this.answerStatus,
    required this.isReview,
  });

  @override
  State<QTypeMultiChoiceRadio> createState() => _MultipleChoiceWidgetState();
}

class _MultipleChoiceWidgetState extends State<QTypeMultiChoiceRadio> {
  String? _selectedAnswer;

  @override
  void initState() {
    super.initState();
    _selectedAnswer = widget.selectedAnswer;
  }

  @override
  void didUpdateWidget(QTypeMultiChoiceRadio oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Update selected answer when widget updates
    if (widget.selectedAnswer != oldWidget.selectedAnswer) {
      setState(() {
        _selectedAnswer = widget.selectedAnswer;
      });
    }
  }

  void _handleMultipleChoiceAnswerChange(String? value) {
    if (!widget.isReadOnly) {
      setState(() {
        _selectedAnswer = value;
        if (widget.onAnswerChanged != null) {
          widget.onAnswerChanged!(value);
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    double bottomPadding = widget.isReview == true
        ? AppResponsive.isDesktop(context)
            ? 15.0
            : 7.0
        : 30.0;
    return Padding(
      padding: EdgeInsets.only(
          left: AppResponsive.isDesktop(context) ? 40.0 : 5.0,
          bottom: bottomPadding),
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
          SizedBox(height: AppResponsive.isDesktop(context) ? 10.0 : 5.0),
          ...widget.multipleChoiceOptions.map((option) {
            bool isSelected = widget.selectedAnswer == option['value'];
            double leftPadding = widget.isReadOnly &&
                    widget.answerStatus != 'Not answered' &&
                    isSelected
                ? AppResponsive.isDesktop(context)
                    ? 30.0
                    : 10.0
                : AppResponsive.isDesktop(context)
                    ? 53.3
                    : 34.0;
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
                      title: Text(
                        option['label'] ?? '',
                        style: AppResponsive.isDesktop(context)
                            ? AppText.title_16_5
                            : AppText.title_14_5,
                      ),
                      value: option['value']!,
                      groupValue: _selectedAnswer,
                      activeColor: AppColors.tealishBlue,
                      splashRadius: 13.0,
                      contentPadding: AppResponsive.isDesktop(context)
                          ? const EdgeInsets.only(left: 15.0)
                          : const EdgeInsets.only(left: 7.0),
                      dense: true,
                      selected: _selectedAnswer == option['value'],
                      onChanged: widget.isReadOnly
                          ? null
                          : _handleMultipleChoiceAnswerChange,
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
