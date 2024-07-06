import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppString, AppText;

class QuestionHeader extends StatelessWidget {
  final String questionType;
  final String questionText;
  final int questionNo;
  final int totalQuestions;
  final bool isReadOnly;

  const QuestionHeader({
    super.key,
    required this.questionType,
    required this.questionText,
    required this.questionNo,
    required this.totalQuestions,
    this.isReadOnly = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (!isReadOnly)
          Container(
            color: AppColors.antiflashWhite,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20.0, 8.0, 20.0, 8.0),
              child: Text(
                questionType,
                style: AppText.title_16_7.copyWith(color: AppColors.spaceCadet),
              ),
            ),
          ),
        const SizedBox(height: 15.0),
        Padding(
          padding: const EdgeInsets.only(left: 20.0),
          child: Text(
            '${AppString.question} $questionNo /$totalQuestions',
            style: AppText.title_20_7.copyWith(color: AppColors.ceruleanBlue),
          ),
        ),
        const SizedBox(height: 10.0),
        Padding(
          padding: const EdgeInsets.only(left: 20.0, right: 20.0),
          child: Text(
            questionText,
            style: AppText.title_16_5.copyWith(color: AppColors.black),
          ),
        ),
      ],
    );
  }
}
