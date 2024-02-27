import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart' show AppText, AppColors;

class MainTabBar extends StatelessWidget {
  const MainTabBar({
    super.key,
    required TabController tabController,
    required this.tabOneName,
    required this.tabTwoName,
    required this.tabThreeName,
    required this.tabFourName,
    required this.tabOneNameWidth,
    required this.tabTwoNameWidth,
    required this.tabThreeNameWidth,
    required this.tabFourNameWidth,
    required this.tabContainerWidth,
    required this.unselectedLabelColor,
  }) : _tabController = tabController;

  final TabController _tabController;

  final String tabOneName;
  final String tabTwoName;
  final String tabThreeName;
  final String tabFourName;
  final double tabOneNameWidth;
  final double tabTwoNameWidth;
  final double tabThreeNameWidth;
  final double tabFourNameWidth;
  final double tabContainerWidth;
  final Color unselectedLabelColor;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: tabContainerWidth,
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
              unselectedLabelColor: unselectedLabelColor,
              indicatorSize: TabBarIndicatorSize.tab,
              indicator: BoxDecoration(
                borderRadius: BorderRadius.circular(100),
                color: AppColors.commonBlue,
              ),
              tabs: [
                SizedBox(
                  width: tabOneNameWidth,
                  height: 48,
                  child: Tab(
                    child: Center(
                      child: Text(
                        tabOneName,
                        style: AppText.title_18_4,
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  width: tabTwoNameWidth,
                  height: 48,
                  child: Tab(
                    child: Center(
                      child: Text(
                        tabTwoName,
                        style: AppText.title_18_4,
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  width: tabThreeNameWidth,
                  height: 48,
                  child: Tab(
                    child: Center(
                      child: Text(
                        tabThreeName,
                        style: AppText.title_18_4,
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  width: tabFourNameWidth,
                  height: 48,
                  child: Tab(
                    child: Center(
                      child: Text(
                        tabFourName,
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
