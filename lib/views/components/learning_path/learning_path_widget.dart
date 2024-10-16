import 'package:flutter/material.dart';
import 'package:timeline_tile/timeline_tile.dart';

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
        CourseTitleAndCategory;

class LearningPathWidget extends StatelessWidget {
  final String imageUrl;
  final String title;
  final String? deadline;

  final double leanningpathProgressBarWidth;
  final double learningPathContainerWidth;
  final double learningPathimageHeight;
  final TextStyle learningPathContinueTextStyle;
  final TextStyle learningPathTimeRemainingStyle;
  final TextStyle learningPathrePassTextStyle;
  final TextStyle learningPathCompletedTextStyle;
  final Duration? durationToEnd;
  final void Function(int) onTapped;
  final int totalMilestones;
  final int completedMilestones;
  final int courseId;
  const LearningPathWidget({
    super.key,
    required this.imageUrl,
    required this.title,
    this.deadline,
    // required this.progress,
    this.durationToEnd,
    required this.onTapped,
    required this.totalMilestones,
    required this.completedMilestones,
    required this.courseId,
    required this.leanningpathProgressBarWidth,
    required this.learningPathContainerWidth,
    required this.learningPathContinueTextStyle,
    required this.learningPathTimeRemainingStyle,
    required this.learningPathrePassTextStyle,
    required this.learningPathCompletedTextStyle,
    required this.learningPathimageHeight,
  });

  @override
  Widget build(BuildContext context) {
    final formattedDeadline = deadline != null
        ? AppDateTimeFormats.formatDate(
            deadline!, AppDateTimeFormats.dateEDMMMM)
        : null;

    return Container(
      width: learningPathContainerWidth,
      color: AppColors.transparent,
      child: Container(
        margin: const EdgeInsets.all(5),
        width: !AppResponsive.isMobile(context) ? 455 : 335,
        child: Container(
          // width: learningPathContainerWidth,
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
              CourseBanner(
                  imageUrl: imageUrl, imageHeight: learningPathimageHeight),
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CourseTitleAndCategory(
                    titleHeight: 20,
                    courseTitleAndCategoryWidth: 4,
                    title: title,
                  ),
                  CourseDeadlineAndPercentage(
                    deadline: formattedDeadline,
                    percentage: '',
                  ),
                  // Add TimelineTile to show milestones
                  Container(
                    // width: double.infinity,
                    // color: AppColors.red,
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    margin: const EdgeInsets.only(right: 8),
                    child: Row(
                      children: [
                        for (int index = 0; index < totalMilestones; index++)
                          Container(
                            width:
                                leanningpathProgressBarWidth / totalMilestones,
                            height: 20,
                            decoration: const BoxDecoration(
                                // color: Colors.amberAccent,
                                ),
                            child: TimelineTile(
                              axis: TimelineAxis.horizontal,
                              isFirst: index == -1,
                              isLast: index == totalMilestones - 1,
                              indicatorStyle: IndicatorStyle(
                                indicatorXY: 1,
                                height:
                                    13, // Increased the height for visibility
                                color: index < completedMilestones
                                    ? AppColors.green
                                    : AppColors.grey,
                              ),
                              beforeLineStyle: LineStyle(
                                color: index < completedMilestones
                                    ? AppColors.green
                                    : AppColors.grey,
                                thickness:
                                    4, // Set thickness for better visibility
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
              if (totalMilestones != completedMilestones)
                ContinueAndCoundownTimer(
                  timerFontStyle: AppText.title_12_7,
                  durationToEnd: durationToEnd,
                  onTapped: () {
                    onTapped(
                      courseId,
                    );
                  },
                  continueAndCoundownTimerTextStyle:
                      learningPathTimeRemainingStyle,
                  continueTextStyle: learningPathContinueTextStyle.copyWith(
                      color: AppColors.white),
                ),
              if (totalMilestones == completedMilestones)
                CompletedAndRepass(
                  onTapped: () {
                    onTapped(
                      courseId,
                    );
                  },
                  rePassTextStyle: learningPathrePassTextStyle.copyWith(
                      color: AppColors.white),
                  completedTextStyle: learningPathCompletedTextStyle.copyWith(
                      color: AppColors.white),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
