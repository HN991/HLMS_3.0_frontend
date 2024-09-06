import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppResponsive, AppText, QuestionHeader;

class QTypeMultiChoiceCheckbox extends StatefulWidget {
  final String? questionType;
  final String questionText;
  final int questionNo;
  final int totalQuestions;
  final Function(List<String>?)? onAnswerChanged;
  final List<String>? selectedAnswers;
  final List<Map<String, String>> multipleChoiceOptions;
  final bool isReadOnly;
  final String? answerStatus;
  final bool isReview;

  const QTypeMultiChoiceCheckbox({
    super.key,
    required this.questionType,
    required this.questionText,
    required this.questionNo,
    required this.totalQuestions,
    required this.onAnswerChanged,
    this.selectedAnswers,
    required this.multipleChoiceOptions,
    this.isReadOnly = false,
    this.answerStatus,
    required this.isReview,
  });

  @override
  State<QTypeMultiChoiceCheckbox> createState() => _MultipleChoiceWidgetState();
}

class _MultipleChoiceWidgetState extends State<QTypeMultiChoiceCheckbox> {
  List<String>? _selectedAnswers;

  @override
  void initState() {
    super.initState();
    _selectedAnswers = widget.selectedAnswers ?? [];
  }

  @override
  void didUpdateWidget(QTypeMultiChoiceCheckbox oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Update selected answers when widget updates
    if (widget.selectedAnswers != oldWidget.selectedAnswers) {
      setState(() {
        _selectedAnswers = widget.selectedAnswers ?? [];
      });
    }
  }

  void _handleMultipleChoiceAnswerChange(String value, bool isSelected) {
    if (!widget.isReadOnly) {
      setState(() {
        if (isSelected) {
          _selectedAnswers!.remove(value);
        } else {
          _selectedAnswers!.add(value);
        }
        if (widget.onAnswerChanged != null) {
          widget.onAnswerChanged!(_selectedAnswers);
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
            bool isSelected = _selectedAnswers!.contains(option['name']);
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
              padding: EdgeInsets.only(
                  left: leftPadding,
                  bottom: 0.0,
                  top: AppResponsive.isDesktop(context) ? 8.0 : 5.0),
              child: Row(
                children: [
                  if (widget.isReadOnly && isSelected) ...[
                    if (option['answerStatus'] == 'Correct')
                      const Icon(Icons.check_rounded,
                          color: AppColors.greenTeal),
                    if (option['answerStatus'] == 'Incorrect')
                      const Icon(Icons.close_rounded, color: AppColors.pink),
                  ],
                  Padding(
                    padding: EdgeInsets.only(
                        left: AppResponsive.isDesktop(context) ? 15.0 : 4.0),
                    child: Checkbox(
                      value: isSelected,
                      activeColor: AppColors.tealishBlue,
                      onChanged: widget.isReadOnly
                          ? null
                          : (bool? newValue) {
                              _handleMultipleChoiceAnswerChange(
                                  option['name']!, isSelected);
                            },
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(
                          left: AppResponsive.isDesktop(context) ? 15.0 : 12.0),
                      child: Text(
                        option['label'] ?? '',
                        style: widget.isReview == true
                            ? AppResponsive.isDesktop(context)
                                ? AppText.title_16_5
                                    .copyWith(color: AppColors.unselectedGrey)
                                : AppText.title_14_5
                                    .copyWith(color: AppColors.unselectedGrey)
                            : AppResponsive.isDesktop(context)
                                ? AppText.title_16_5
                                    .copyWith(color: AppColors.black)
                                : AppText.title_14_5
                                    .copyWith(color: AppColors.black),
                      ),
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
