import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show
        TitleName,
        Timer,
        MainTabBar,
        PercentIndicator,
        AppString,
        AppColors,
        CourseModule,
        CourseOverview,
        courseOverviewSampleData,
        CourseReview,
        courseReviewSampleData,
        AppCustomResponsive,
        CoursePageResponsive;

class CourseDetailsPage extends StatelessWidget {
  final VoidCallback onPressed;
  final int courseId;
  final String? fullName;
  const CourseDetailsPage({
    super.key,
    required TabController tabController,
    required this.onPressed,
    required this.courseId,
    this.fullName,
  }) : _tabController = tabController;

  final TabController _tabController;

  // final String cousrseTitle = 'Deep Dive into the Internals of the Database';
  final String deadlineDate = 'Mon 16 October';

  @override
  Widget build(BuildContext context) {
    bool isMobileLarge = AppCustomResponsive.isMobileLarge(context);
    bool isLaptopLarge = AppCustomResponsive.isLaptopLarge(context);

    final double mainContainerHeight =
        CoursePageResponsive().getMainContainerHeight(context);
    final TextStyle titleFontSize =
        CoursePageResponsive().getTitleFontSize(context);
    final TextStyle deadlineTitleFontSize =
        CoursePageResponsive().getDeadlineTitleFontSize(context);

    final double tabBarHeight = CoursePageResponsive().getTabBarHeight(context);

    return Padding(
      padding: const EdgeInsets.fromLTRB(0, 0, 0, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            height: mainContainerHeight,
            color: AppColors.white,
            padding: const EdgeInsets.fromLTRB(30, 30, 0, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                TitleName(title: fullName ?? '', fontStyle: titleFontSize),
                const SizedBox(height: 16.0),
                TitleName(
                  title: '${AppString.deadline} $deadlineDate',
                  fontStyle: deadlineTitleFontSize,
                ),
                const SizedBox(height: 10),
                const PercentIndicator(),
                const SizedBox(height: 16),
                Timer(
                  remainTime: '08 : 45 : 15',
                  timerContainerWidth: 141,
                  timerLinearGradient: AppColors.linearGradient5,
                  timerContainerHeight: isLaptopLarge ? 32 : 28,
                ),
                const SizedBox(height: 16),
                MainTabBar(
                  tabController: _tabController,
                  tabOneName: 'Modules',
                  tabTwoName: 'Course overview',
                  // tabThreeName: 'Reviews',
                  // tabFourName: 'Chat',
                  tabContainerWidth:
                      isMobileLarge ? 310 : 300, //change to 482 to 300
                  tabOneNameWidth: isMobileLarge ? 40 : 88,
                  tabTwoNameWidth: isMobileLarge ? 80 : 142,
                  // tabThreeNameWidth: isMobileLarge ? 38 : 74,
                  // tabFourNameWidth: isMobileLarge ? 22 : 48,
                  unselectedLabelColor: AppColors.bodyText,
                  tabBarHeight: tabBarHeight,
                  tabFontSize: isMobileLarge ? 10.0 : 18.0,
                ),
              ],
            ),
          ),
          Container(
            height: 3.0,
            decoration: const BoxDecoration(
              color: AppColors.lavanderLight,
            ),
          ),
          SizedBox(
            height: 800,
            child: TabBarView(
              controller: _tabController,
              children: [
                CourseModule(
                  onPressed: onPressed,
                  courseId: courseId,
                  fullName: fullName,
                ),
                CourseOverview(
                  courseId: courseId,
                  noOfLessons: '68',
                  courseOverviewDescription:
                      'Databases are a type of system for storing data in an organized manner. Understanding the inner workings of databases and knowing about paradigms used in different types of databases is crucial for organizing information.',
                  courseOverviewSampleData: courseOverviewSampleData,
                ),
                // CourseReview(
                //   reviewRate: 5.0,
                //   noOfReviews: 329,
                //   courseReviewDescription:
                //       "Feel free to leave a review once you've successfully completed this course.",
                //   courseReviewSampleData: courseReviewSampleData,
                // ),
                // const Text('Chat')
              ],
            ),
          ),
        ],
      ),
    );
  }
}
