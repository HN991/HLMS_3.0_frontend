import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show
        TitleName,
        Timer,
        MainTabBar,
        PercentIndicator,
        AppText,
        AppString,
        AppColors,
        CourseModule;

class CourseDetailsPage extends StatelessWidget {
  const CourseDetailsPage({
    super.key,
    required TabController tabController,
  }) : _tabController = tabController;

  final TabController _tabController;

  final String cousrseTitle = 'Deep Dive into the Internals of the Database';
  final String deadlineDate = 'Mon 16 October';

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(0, 0, 0, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 1328,
            height: 290,
            color: AppColors.white,
            padding: const EdgeInsets.fromLTRB(30, 30, 0, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                TitleName(
                  title: cousrseTitle,
                  fontStyle: AppText.title_30_7,
                ),
                const SizedBox(height: 16.0),
                TitleName(
                  title: '${AppString.deadline} $deadlineDate',
                  fontStyle: AppText.title_18_4,
                ),
                const SizedBox(height: 10),
                const PercentIndicator(),
                const SizedBox(height: 16),
                const Timer(
                    remainTime: '08 : 45 : 15',
                    timerContainerWidth: 141,
                    timerLinearGradient: AppColors.linearGradient5),
                const SizedBox(height: 16),
                MainTabBar(
                  tabController: _tabController,
                  tabOneName: 'Modules',
                  tabTwoName: 'Course overview',
                  tabThreeName: 'Reviews',
                  tabFourName: 'Chat',
                  tabContainerWidth: 482,
                  tabOneNameWidth: 88,
                  tabTwoNameWidth: 142,
                  tabThreeNameWidth: 74,
                  tabFourNameWidth: 48,
                  unselectedLabelColor: AppColors.bodyText,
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
            height: 400,
            child: TabBarView(
              controller: _tabController,
              children: const [
                CourseModule(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
