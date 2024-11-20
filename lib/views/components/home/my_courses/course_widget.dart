import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppDateTimeFormats,
        AppResponsive,
        AppText,
        CompletedAndRepass,
        ContinueAndCoundownTimer,
        CourseBanner,
        CourseDeadlineAndPercentage,
        CourseTitleAndCategory,
        HomeResponsive,
        ProgressBar;

class CourseWidget extends StatelessWidget {
  final String imageUrl;
  final String title;
  final String? deadline;
  final String category;
  final double progress;
  final Duration? durationToEnd;
  final void Function() onTapped;

  const CourseWidget({
    super.key,
    required this.imageUrl,
    required this.title,
    this.deadline,
    required this.category,
    required this.progress,
    this.durationToEnd,
    required this.onTapped,
  });

  @override
  Widget build(BuildContext context) {
    final formattedDeadline = deadline != null
        ? AppDateTimeFormats.formatDate(
            deadline!, AppDateTimeFormats.dateEDMMMM)
        : null;
    final double progressBarWidth = HomeResponsive().progressBarWidth(context);
    return Container(
      margin: const EdgeInsets.only(right: 25),
      width: !AppResponsive.isMobile(context)
          ? !AppResponsive.isTablet(context)
              ? 455
              : 400
          : 335,
      child: Container(
        decoration: BoxDecoration(
          // border: Border.all(
          //   color: AppColors.grey,
          //   width: 1.0,
          // ),
          borderRadius: BorderRadius.circular(10),
          color: AppColors.stoicWhite,
        ),
        // margin: const EdgeInsets.only(right: 15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CourseBanner(imageUrl: imageUrl, imageHeight: 150),
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CourseTitleAndCategory(
                  titleHeight: 50,
                  title: title,
                  category: category,
                  courseTitleAndCategoryWidth: 8,
                  categoryBgColor: AppColors.ghostWhite,
                ),
                CourseDeadlineAndPercentage(
                  deadline: formattedDeadline,
                  percentage: '${(progress)}%',
                ),
                ProgressBar(
                  percentage: progress,
                  progressBackgroundColor: AppColors.white,
                  progressBarHeight: 10,
                  progressBarWidth: progressBarWidth,
                  progressColor: AppColors.mediumGreen,
                ),
                const SizedBox(height: 10),
              ],
            ),
            if (progress != 100)
              ContinueAndCoundownTimer(
                durationToEnd: durationToEnd,
                continueAndCoundownTimerTextStyle: AppText.title_12_3,
                onTapped: onTapped,
                continueTextStyle:
                    AppText.title_14_4.copyWith(color: AppColors.white),
                timerFontStyle: AppText.title_14_6,
              ),
            if (progress == 100)
              CompletedAndRepass(
                onTapped: onTapped,
                completedTextStyle:
                    AppText.title_14_4.copyWith(color: AppColors.white),
                rePassTextStyle:
                    AppText.title_14_4.copyWith(color: AppColors.white),
              ),
          ],
        ),
      ),
    );
  }
}
