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
      width: !AppResponsive.isMobile(context) ? 450 : 335,
      color: AppColors.transparent,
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
