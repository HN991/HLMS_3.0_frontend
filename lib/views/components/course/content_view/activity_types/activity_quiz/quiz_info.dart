import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppResponsive, AppString, AppText, QuizInfoItem;

class QuizInfo extends StatelessWidget {
  final String openedTime;
  final String closesTime;
  final String timeLimit;
  final String gradingMethod;
  final double passGrade;
  final double overallGrade;
  final String maxAttempts;
  final int userAttempts;

  const QuizInfo(
      {super.key,
      required this.openedTime,
      required this.closesTime,
      required this.timeLimit,
      required this.gradingMethod,
      required this.passGrade,
      required this.maxAttempts,
      required this.userAttempts,
      required this.overallGrade});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (openedTime != '')
          QuizInfoItem(
              label: AppString.opened,
              value: openedTime,
              fontStyle: AppResponsive.isDesktop(context)
                  ? AppText.title_16_7
                  : AppText.title_14_7,
              userAttempts: userAttempts),
        if (closesTime != '')
          QuizInfoItem(
              label: AppString.closes,
              value: closesTime,
              fontStyle: AppResponsive.isDesktop(context)
                  ? AppText.title_16_7
                  : AppText.title_14_7,
              userAttempts: userAttempts),
        if (timeLimit != '')
          QuizInfoItem(
              label: AppString.timeLimit,
              value: timeLimit,
              fontStyle: AppResponsive.isDesktop(context)
                  ? AppText.title_16_7
                  : AppText.title_14_7,
              userAttempts: userAttempts),
        if (maxAttempts != '1')
          QuizInfoItem(
              label: AppString.gradingMethod,
              value: gradingMethod,
              fontStyle: AppResponsive.isDesktop(context)
                  ? AppText.title_16_4
                  : AppText.title_14_4,
              userAttempts: userAttempts),
        if (passGrade != 0) //Will change later
          QuizInfoItem(
              label: AppString.gradetoPass,
              value: passGrade.toStringAsFixed(1),
              fontStyle: AppResponsive.isDesktop(context)
                  ? AppText.title_16_7
                  : AppText.title_14_7,
              userAttempts: userAttempts,
              suffixText: '${AppString.outOf} $overallGrade'),
        QuizInfoItem(
            label: AppString.attemptsAllowed,
            value: maxAttempts,
            fontStyle: AppResponsive.isDesktop(context)
                ? AppText.title_16_4
                : AppText.title_14_4,
            userAttempts: userAttempts),
      ],
    );
  }
}
