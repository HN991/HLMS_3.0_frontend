import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart' show AppText, AppColors;

class MainTabBar extends StatelessWidget {
  static const String moduleTitle = 'Modules';
  static const String courseOverviewTitle = 'Course overview';
  static const String reviewsTitle = 'Reviews';
  static const String chatTitle = 'Chat';
  const MainTabBar({
    super.key,
    required TabController tabController,
  }) : _tabController = tabController;

  final TabController _tabController;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 462,
          height: 48,
          decoration: BoxDecoration(
            color: AppColors.antiflashWhite,
            borderRadius: BorderRadius.circular(100.0),
            border: Border.all(
              color: AppColors.transparent,
            ),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(100.0),
            child: TabBar(
              dividerColor: AppColors.antiflashWhite,
              tabAlignment: TabAlignment.center,
              controller: _tabController,
              labelColor: AppColors.white,
              unselectedLabelColor: AppColors.bodyText,
              indicatorSize: TabBarIndicatorSize.tab,
              indicator: BoxDecoration(
                borderRadius: BorderRadius.circular(100),
                color: AppColors.commonBlue,
              ),
              tabs: const [
                SizedBox(
                  width: 75,
                  height: 48,
                  child: Tab(
                    child: Center(
                      child: Text(
                        moduleTitle,
                        style: AppText.title_18_4,
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  width: 140,
                  height: 48,
                  child: Tab(
                    child: Center(
                      child: Text(
                        courseOverviewTitle,
                        style: AppText.title_18_4,
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  width: 75,
                  height: 48,
                  child: Tab(
                    child: Center(
                      child: Text(
                        reviewsTitle,
                        style: AppText.title_18_4,
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  width: 40,
                  height: 48,
                  child: Tab(
                    child: Center(
                      child: Text(
                        chatTitle,
                        style: AppText.title_18_4,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
