import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppResponsive, AppString, AppText;

class QuestionHeader extends StatelessWidget {
  final String? questionType;
  final String questionText;
  final int questionNo;
  final int totalQuestions;
  final bool isReview;

  const QuestionHeader({
    super.key,
    this.questionType,
    required this.questionText,
    required this.questionNo,
    required this.totalQuestions,
    this.isReview = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (!isReview)
          Container(
            color: AppColors.antiflashWhite,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20.0, 8.0, 20.0, 8.0),
              child: Text(
                questionType!,
                style: AppResponsive.isDesktop(context)
                    ? AppText.title_16_7.copyWith(color: AppColors.spaceCadet)
                    : AppText.title_14_7.copyWith(color: AppColors.spaceCadet),
              ),
            ),
          ),
        SizedBox(height: AppResponsive.isDesktop(context) ? 15.0 : 10.0),
        Padding(
          padding: EdgeInsets.only(
              left: AppResponsive.isDesktop(context) ? 20.0 : 10.0),
          child: Text(
            '${AppString.question} $questionNo /$totalQuestions',
            style: AppResponsive.isDesktop(context)
                ? AppText.title_20_7.copyWith(color: AppColors.ceruleanBlue)
                : AppText.title_16_7.copyWith(color: AppColors.ceruleanBlue),
          ),
        ),
        SizedBox(height: AppResponsive.isDesktop(context) ? 10.0 : 5.0),
        Padding(
          padding: EdgeInsets.only(
              left: AppResponsive.isDesktop(context) ? 20.0 : 10.0,
              right: AppResponsive.isDesktop(context) ? 20.0 : 10.0),
          child: Text(
            questionText,
            style: AppResponsive.isDesktop(context)
                ? AppText.title_16_5.copyWith(color: AppColors.black)
                : AppText.title_14_5.copyWith(color: AppColors.black),
          ),
        ),
      ],
    );
  }
}
