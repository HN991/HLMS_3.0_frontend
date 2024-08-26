import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppResponsive, AppString, AppText;

class ReviewInfo extends StatelessWidget {
  final String grade;
  final String startedOn;
  final String completedOn;
  final String state;
  final String timeTaken;
  final double overallGrades;
  final double totalMark;
  final num calculatedGrade;

  const ReviewInfo({
    super.key,
    required this.grade,
    required this.startedOn,
    required this.completedOn,
    required this.state,
    required this.timeTaken,
    required this.overallGrades,
    required this.totalMark,
    required this.calculatedGrade,
  });

  @override
  Widget build(BuildContext context) {
    String stateText = '';

    switch (state) {
      case 'inprogress':
        stateText = AppString.inProgress;
        break;
      case 'overdue':
        stateText = AppString.overDue;
        break;
      case 'finished':
        stateText = AppString.finished;
        break;
      case 'abandoned':
        stateText = AppString.abandoned;
        break;
      default:
        stateText = AppString.unknown;
        break;
    }

    return Column(
      children: [
        Text(
          '${AppString.startedOn} : $startedOn',
          style: AppResponsive.isDesktop(context)
              ? AppText.title_16_4.copyWith(color: AppColors.black)
              : AppText.title_14_4.copyWith(color: AppColors.black),
          overflow: TextOverflow.ellipsis,
        ),
        Text(
          '${AppString.state} : $stateText',
          style: AppResponsive.isDesktop(context)
              ? AppText.title_16_7.copyWith(color: AppColors.black)
              : AppText.title_14_7.copyWith(color: AppColors.black),
          overflow: TextOverflow.ellipsis,
        ),
        Text(
          '${AppString.completedOn} : $completedOn',
          style: AppResponsive.isDesktop(context)
              ? AppText.title_16_4.copyWith(color: AppColors.black)
              : AppText.title_14_4.copyWith(color: AppColors.black),
          overflow: TextOverflow.ellipsis,
        ),
        Text(
          '${AppString.timeTaken} : $timeTaken',
          style: AppResponsive.isDesktop(context)
              ? AppText.title_16_4.copyWith(color: AppColors.black)
              : AppText.title_14_4.copyWith(color: AppColors.black),
          overflow: TextOverflow.ellipsis,
        ),
        if (calculatedGrade != 0.0)
          Text(
            '${AppString.marks} : $calculatedGrade ${AppString.outOf} $overallGrades',
            style: AppResponsive.isDesktop(context)
                ? AppText.title_16_4.copyWith(color: AppColors.black)
                : AppText.title_14_4.copyWith(color: AppColors.black),
            overflow: TextOverflow.ellipsis,
          ),
        Padding(
          padding: EdgeInsets.only(
              bottom: AppResponsive.isDesktop(context) ? 18.0 : 10.0,
              left: 10.0),
          child: Text(
            calculatedGrade != 0.0
                ? '${AppString.grade} : ${grade == 'N/A' ? AppString.youDidNotReceiveAGrade : '$grade ${AppString.outOf} $totalMark'}'
                : '',
            style: AppResponsive.isDesktop(context)
                ? AppText.title_16_7.copyWith(color: AppColors.black)
                : AppText.title_14_7.copyWith(color: AppColors.black),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
