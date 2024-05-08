import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppDateTimeFormats,
        AppResponsive,
        CompletedAndRepass,
        ContinueAndCoundownTimer,
        CourseBanner,
        CourseDeadlineAndPercentage,
        CourseTitleAndCategory,
        ProgressBar;

class CourseWidget extends StatelessWidget {
  final String imageUrl;
  final String title;
  final String deadline;
  final String category;
  // final String percentage;
  final double progress;
  final Duration durationToEnd;
  final void Function() onTapped;

  const CourseWidget({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.deadline,
    required this.category,
    // required this.percentage,
    required this.progress,
    required this.durationToEnd,
    required this.onTapped,
  });

  @override
  Widget build(BuildContext context) {
    // Use the formatDeadline method from the DateFormats class
    final formattedDeadline =
        AppDateTimeFormats.formatDate(deadline, AppDateTimeFormats.dateEDMMMM);

    return Container(
      // height: 150,
      width: !AppResponsive.isMobile(context)
          ? 450
          : 335, // Adjust the width as needed
      color: AppColors.transparent,
      // margin: const EdgeInsets.all(8),
      child: Card(
        color: AppColors.antiflashWhite,
        margin: const EdgeInsets.only(right: 15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CourseBanner(imageUrl: imageUrl, imageHeight: 150),
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CourseTitleAndCategory(title: title, category: category),
                // const SizedBox(height: 2),
                CourseDeadlineAndPercentage(
                  deadline: formattedDeadline,
                  percentage: '${(progress)}%',
                ),
                // CourseProgressBar(progress: progress),
                ProgressBar(
                  percentage: progress,
                  progressBackgroundColor: AppColors.white,
                  progressBarHeight: 10,
                  progressBarWidth: 320,
                  progressColor: AppColors.mediumGreen,
                ),
                const SizedBox(height: 10),
              ],
            ),
            if (progress != 100)
              ContinueAndCoundownTimer(
                durationToEnd: durationToEnd,
                onTapped: onTapped,
              ),
            if (progress == 100)
              CompletedAndRepass(
                onTapped: onTapped,
              ),
          ],
        ),
      ),
    );
  }
}
