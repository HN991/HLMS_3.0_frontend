import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show
        TitleName,
        Timer,
        MainTabBar,
        PercentIndicator,
        AppText,
        AppString,
        AppColors;

class DashboardMainPage extends StatelessWidget {
  const DashboardMainPage({
    super.key,
    required TabController tabController,
  }) : _tabController = tabController;

  final TabController _tabController;

  final String cousrseTitle = 'Deep Dive into the Internals of the Database';

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(0, 0, 0, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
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
                const TitleName(
                  title: '${AppString.deadline} Mon 16 October',
                  fontStyle: AppText.title_18_4,
                ),
                const SizedBox(height: 10),
                const PercentIndicator(),
                const SizedBox(height: 16),
                const Timer(),
                const SizedBox(height: 16),
                MainTabBar(tabController: _tabController),
              ],
            ),
          ),
          Container(
            height: 4.0,
            decoration: const BoxDecoration(
              color: AppColors.backgroundGrey,
            ),
          ),
        ],
      ),
    );
  }
}
