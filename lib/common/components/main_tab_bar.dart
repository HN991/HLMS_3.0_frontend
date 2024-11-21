import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart' show AppText, AppColors;

class MainTabBar extends StatelessWidget {
  const MainTabBar({
    super.key,
    required TabController tabController,
    required this.tabOneName,
    required this.tabTwoName,
    this.tabThreeName,
    this.tabFourName,
    required this.tabOneNameWidth,
    required this.tabTwoNameWidth,
    this.tabThreeNameWidth,
    this.tabFourNameWidth,
    required this.tabContainerWidth,
    required this.unselectedLabelColor,
    this.tabBarHeight,
    this.tabFontSize,
    this.unselectedBackgroundColor,
  }) : _tabController = tabController;

  final TabController _tabController;

  final String tabOneName;
  final String tabTwoName;
  final String? tabThreeName;
  final String? tabFourName;
  final double tabOneNameWidth;
  final double tabTwoNameWidth;
  final double? tabThreeNameWidth;
  final double? tabFourNameWidth;
  final double tabContainerWidth;
  final Color unselectedLabelColor;
  final Color? unselectedBackgroundColor;
  final double? tabBarHeight;
  final double? tabFontSize;

  @override
  Widget build(BuildContext context) {
    final tabs = <Widget>[
      SizedBox(
        width: tabOneNameWidth,
        height: tabBarHeight,
        child: Tab(
          child: Center(
            child: Text(
              tabOneName,
              style: AppText.title_18_4.copyWith(fontSize: tabFontSize),
            ),
          ),
        ),
      ),
      SizedBox(
        width: tabTwoNameWidth,
        height: tabBarHeight,
        child: Tab(
          child: Center(
            child: Text(
              tabTwoName,
              style: AppText.title_18_4.copyWith(fontSize: tabFontSize),
            ),
          ),
        ),
      ),
    ];

    if (tabThreeName != null && tabThreeNameWidth != null) {
      tabs.add(
        SizedBox(
          width: tabThreeNameWidth,
          height: tabBarHeight,
          child: Tab(
            child: Center(
              child: Text(
                tabThreeName!,
                style: AppText.title_18_4.copyWith(fontSize: tabFontSize),
              ),
            ),
          ),
        ),
      );
    }

    if (tabFourName != null && tabFourNameWidth != null) {
      tabs.add(
        SizedBox(
          width: tabFourNameWidth,
          height: tabBarHeight,
          child: Tab(
            child: Center(
              child: Text(
                tabFourName!,
                style: AppText.title_18_4.copyWith(fontSize: tabFontSize),
              ),
            ),
          ),
        ),
      );
    }

    return Column(
      children: [
        Container(
          width: tabContainerWidth,
          height: tabBarHeight,
          decoration: BoxDecoration(
            color: unselectedBackgroundColor ?? AppColors.backgroundGrey,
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
                color: AppColors.blue,
              ),
              tabs: tabs,
            ),
          ),
        ),
      ],
    );
  }
}
