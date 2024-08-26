import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppDateTimeFormats, AppString, AppResponsive, AppText;

class AttemptSummaryInfo extends StatelessWidget {
  final String timeLimit;
  final int attemptFinishTime;
  final String closesTime;

  const AttemptSummaryInfo({
    super.key,
    required this.timeLimit,
    required this.closesTime,
    required this.attemptFinishTime,
  });

  @override
  Widget build(BuildContext context) {
    final String endTimeDateTime =
        AppDateTimeFormats.formatTimestampToReadableDateTime(
            attemptFinishTime, AppDateTimeFormats.dateTimeEEEEDMMMMYYYY);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          AppString.summaryOfAttempt,
          style: AppResponsive.isDesktop(context)
              ? AppText.title_24_7.copyWith(color: AppColors.black)
              : AppText.title_18_7.copyWith(color: AppColors.black),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        SizedBox(height: AppResponsive.isDesktop(context) ? 20.0 : 10.0),
        if (timeLimit.isNotEmpty)
          Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: AppString.thisAttemptMustBeSubmittedBy,
                  style: AppResponsive.isDesktop(context)
                      ? AppText.title_16_4.copyWith(color: AppColors.spaceCadet)
                      : AppText.title_14_4
                          .copyWith(color: AppColors.spaceCadet),
                ),
                TextSpan(
                  text: ' $endTimeDateTime',
                  style: AppResponsive.isDesktop(context)
                      ? AppText.title_16_6.copyWith(
                          color: AppColors.spaceCadet,
                        )
                      : AppText.title_14_6.copyWith(
                          color: AppColors.spaceCadet,
                        ),
                ),
              ],
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        if (timeLimit.isEmpty && closesTime.isNotEmpty)
          Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: AppString.thisAttemptMustBeSubmittedBy,
                  style: AppResponsive.isDesktop(context)
                      ? AppText.title_16_4.copyWith(color: AppColors.spaceCadet)
                      : AppText.title_14_4
                          .copyWith(color: AppColors.spaceCadet),
                ),
                TextSpan(
                  text: ' $closesTime',
                  style: AppResponsive.isDesktop(context)
                      ? AppText.title_16_6.copyWith(
                          color: AppColors.spaceCadet,
                        )
                      : AppText.title_14_6.copyWith(
                          color: AppColors.spaceCadet,
                        ),
                ),
              ],
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        if (timeLimit.isEmpty && closesTime.isEmpty)
          Text(
            AppString.thereIsNoSpecifiedSubmissionDeadlineForThisQuiz,
            style: AppResponsive.isDesktop(context)
                ? AppText.title_16_4.copyWith(color: AppColors.spaceCadet)
                : AppText.title_14_4.copyWith(color: AppColors.spaceCadet),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        const SizedBox(height: 17.5),
      ],
    );
  }
}
