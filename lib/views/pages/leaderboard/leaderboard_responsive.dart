import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart' show AppCustomResponsive;

class LeaderboardResponsive {
  int getBadgeCountPerRow(BuildContext context) {
    if (AppCustomResponsive.isMonitor(context) ||
        AppCustomResponsive.isTabletLarge(context)) {
      return 5;
    } else if (AppCustomResponsive.isTabletMedium(context)) {
      return 4;
    } else if (AppCustomResponsive.isLaptopLarge(context) ||
        AppCustomResponsive.isLaptopMedium(context) ||
        AppCustomResponsive.isLaptopSmall(context) ||
        AppCustomResponsive.isTabletSmall(context) ||
        AppCustomResponsive.isMobileLarge(context)) {
      return 3;
    } else {
      // Default for mobile screen sizes
      return 2;
    }
  }

  double getVsWidth(BuildContext context) {
    if (AppCustomResponsive.isTabletSmall(context) ||
        AppCustomResponsive.isMobileLarge(context) ||
        AppCustomResponsive.isMobileMedium(context) ||
        AppCustomResponsive.isMobileSmall(context)) {
      return 50;
    } else if (AppCustomResponsive.isLaptopSmall(context)) {
      return 64.0;
    } else {
      // Default for other screen sizes
      return 130;
    }
  }

  double getFirstAngleLinePosition(BuildContext context) {
    if (AppCustomResponsive.isLaptopSmall(context) ||
        AppCustomResponsive.isTabletSmall(context) ||
        AppCustomResponsive.isMobileLarge(context) ||
        AppCustomResponsive.isMobileMedium(context) ||
        AppCustomResponsive.isMobileSmall(context)) {
      return 0.0;
    } else {
      // Default for other screen sizes
      return 28.0;
    }
  }

  double getSecondAngleLineLeftPosition(BuildContext context) {
    if (AppCustomResponsive.isLaptopSmall(context) ||
        AppCustomResponsive.isTabletSmall(context) ||
        AppCustomResponsive.isMobileLarge(context) ||
        AppCustomResponsive.isMobileMedium(context) ||
        AppCustomResponsive.isMobileSmall(context)) {
      return 18.0;
    } else {
      // Default for other screen sizes
      return 56.0;
    }
  }

  double getTopEmployeeSectionHeight(BuildContext context) {
    if (!(AppCustomResponsive.isTabletSmall(context) ||
        AppCustomResponsive.isMobileLarge(context) ||
        AppCustomResponsive.isMobileMedium(context) ||
        AppCustomResponsive.isMobileSmall(context))) {
      return 350.0;
    } else {
      // Default for other screen sizes
      return 265.0;
    }
  }

  double getTopRunnerUpsHeight(BuildContext context) {
    if (!(AppCustomResponsive.isTabletSmall(context) ||
        AppCustomResponsive.isMobileLarge(context) ||
        AppCustomResponsive.isMobileMedium(context) ||
        AppCustomResponsive.isMobileSmall(context))) {
      return 230.0;
    } else {
      // Default for other screen sizes
      return 180.0;
    }
  }

  double getTopWinnerHeight(BuildContext context) {
    if (!(AppCustomResponsive.isTabletSmall(context) ||
        AppCustomResponsive.isMobileLarge(context) ||
        AppCustomResponsive.isMobileMedium(context) ||
        AppCustomResponsive.isMobileSmall(context))) {
      return 230.0;
    } else {
      // Default for other screen sizes
      return 200.0;
    }
  }

  double getRoundedUserContainerWidth(BuildContext context) {
    if (AppCustomResponsive.isMonitor(context) ||
        AppCustomResponsive.isLaptopLarge(context)) {
      return 770.0;
    } else if (AppCustomResponsive.isLaptopMedium(context)) {
      return 680.0;
    } else if (AppCustomResponsive.isLaptopSmall(context)) {
      return 580.0;
    } else if (AppCustomResponsive.isTabletLarge(context)) {
      return 720.0;
    } else if (AppCustomResponsive.isTabletMedium(context)) {
      return 540.0;
    } else if (AppCustomResponsive.isMobileSmall(context) ||
        AppCustomResponsive.isLaptopMedium(context)) {
      return 205.0;
    } else {
      // Default for other screen sizes
      return 250.0;
    }
  }

  double getRoundedUserContainerLeftPadding(BuildContext context) {
    if (AppCustomResponsive.isTabletSmall(context) ||
        AppCustomResponsive.isMobileLarge(context) ||
        AppCustomResponsive.isMobileMedium(context) ||
        AppCustomResponsive.isMobileSmall(context)) {
      return 5;
    } else {
      // Default for other screen sizes
      return 25.0;
    }
  }

  double getXpContainerLeftPosition(BuildContext context) {
    if (AppCustomResponsive.isMonitor(context) ||
        AppCustomResponsive.isLaptopLarge(context)) {
      return 400.0;
    } else if (AppCustomResponsive.isLaptopMedium(context)) {
      return 350.0;
    } else if (AppCustomResponsive.isLaptopSmall(context)) {
      return 325.0;
    } else if (AppCustomResponsive.isTabletLarge(context)) {
      return 380.0;
    } else if (AppCustomResponsive.isTabletMedium(context)) {
      return 325.0;
    } else {
      // Default for other screen sizes
      return 300.0;
    }
  }

  double getShowArrowLeftPosition(BuildContext context) {
    if (AppCustomResponsive.isMonitor(context) ||
        AppCustomResponsive.isLaptopLarge(context)) {
      return 727.0;
    } else if (AppCustomResponsive.isLaptopMedium(context)) {
      return 637.0;
    } else if (AppCustomResponsive.isLaptopSmall(context)) {
      return 537.0;
    } else if (AppCustomResponsive.isTabletLarge(context)) {
      return 677.0;
    } else if (AppCustomResponsive.isTabletMedium(context)) {
      return 497.0;
    } else {
      // Default for other screen sizes
      return 300.0;
    }
  }

  double getUserFullNameWidth(BuildContext context) {
    if (AppCustomResponsive.isMonitor(context) ||
        AppCustomResponsive.isLaptopLarge(context)) {
      return 290.0;
    } else if (AppCustomResponsive.isLaptopMedium(context)) {
      return 220.0;
    } else if (AppCustomResponsive.isLaptopSmall(context)) {
      return 160.0;
    } else if (AppCustomResponsive.isTabletLarge(context)) {
      return 310.0;
    } else if (AppCustomResponsive.isTabletMedium(context)) {
      return 255.0;
    } else if (AppCustomResponsive.isMobileLarge(context)) {
      return 170.0;
    } else if (AppCustomResponsive.isMobileMedium(context) ||
        AppCustomResponsive.isMobileSmall(context)) {
      return 127.0;
    } else {
      // Default for other screen sizes
      return 180.0;
    }
  }

  double getSelectOpponRoundedUserContainerWidth(BuildContext context) {
    if (AppCustomResponsive.isMonitor(context) ||
        AppCustomResponsive.isLaptopLarge(context)) {
      return 460.0;
    } else if (AppCustomResponsive.isLaptopMedium(context)) {
      return 390.0;
    } else if (AppCustomResponsive.isLaptopSmall(context)) {
      return 330.0;
    } else if (AppCustomResponsive.isTabletLarge(context)) {
      return 700.0;
    } else if (AppCustomResponsive.isTabletMedium(context)) {
      return 535.0;
    } else if (AppCustomResponsive.isMobileLarge(context)) {
      return 240.0;
    } else if (AppCustomResponsive.isMobileMedium(context) ||
        AppCustomResponsive.isMobileSmall(context)) {
      return 195.0;
    } else {
      // Default for other screen sizes
      return 250.0;
    }
  }

  double getSelectOpponListRightPadding(BuildContext context) {
    if (AppCustomResponsive.isLaptopLarge(context) ||
        AppCustomResponsive.isLaptopMedium(context) ||
        AppCustomResponsive.isLaptopSmall(context) ||
        AppCustomResponsive.isTabletMedium(context)) {
      return 15;
    } else if (AppCustomResponsive.isTabletLarge(context)) {
      return 20.0;
    } else {
      // Default for other screen sizes
      return 7.0;
    }
  }

  double getSelectOpponXpContainerLeftPosition(BuildContext context) {
    if (AppCustomResponsive.isMonitor(context) ||
        AppCustomResponsive.isLaptopLarge(context)) {
      return 360.0;
    } else if (AppCustomResponsive.isLaptopMedium(context)) {
      return 290.0;
    } else if (AppCustomResponsive.isLaptopSmall(context)) {
      return 230.0;
    } else if (AppCustomResponsive.isTabletLarge(context)) {
      return 600.0;
    } else {
      // Default for other screen sizes
      return 435.0;
    }
  }

  double getMeasureUpComparisonButtonWidth(BuildContext context) {
    if (AppCustomResponsive.isTabletLarge(context)) {
      return 600.0;
    } else if (AppCustomResponsive.isTabletSmall(context) ||
        AppCustomResponsive.isMobileLarge(context)) {
      return 310.0;
    } else {
      // Default for other screen sizes
      return 480.0;
    }
  }

  double getMeasureUpComparisonLeftPadding(BuildContext context) {
    if (AppCustomResponsive.isLaptopSmall(context) ||
        AppCustomResponsive.isTabletSmall(context) ||
        AppCustomResponsive.isMobileLarge(context) ||
        AppCustomResponsive.isMobileMedium(context) ||
        AppCustomResponsive.isMobileSmall(context)) {
      return 12.0;
    } else {
      // Default for other screen sizes
      return 20.0;
    }
  }

  double getAchievementTypePointsLeftPadding(BuildContext context) {
    if (AppCustomResponsive.isLaptopSmall(context) ||
        AppCustomResponsive.isMobileLarge(context) ||
        AppCustomResponsive.isMobileMedium(context) ||
        AppCustomResponsive.isMobileSmall(context)) {
      return 4.0;
    } else {
      // Default for other screen sizes
      return 17.0;
    }
  }

  double getAchievementTypePointsContainerWidth(BuildContext context) {
    if (AppCustomResponsive.isMobileMedium(context) ||
        AppCustomResponsive.isMobileSmall(context) ||
        AppCustomResponsive.isTabletSmall(context)) {
      return 55.5;
    } else {
      // Default for other screen sizes
      return 65.0;
    }
  }

  double getUserAchievementComparisonContainerWidth(BuildContext context) {
    if (AppCustomResponsive.isMobileMedium(context) ||
        AppCustomResponsive.isMobileSmall(context)) {
      return 125.0;
    } else if (AppCustomResponsive.isMobileLarge(context)) {
      return 135.0;
    } else if (AppCustomResponsive.isTabletLarge(context)) {
      return 250.0;
    } else if (AppCustomResponsive.isTabletSmall(context)) {
      return 150.0;
    } else if (AppCustomResponsive.isLaptopSmall(context)) {
      return 157.0;
    } else {
      // Default for other screen sizes
      return 215.0;
    }
  }

  double getCompareContainerWidth(BuildContext context) {
    if (AppCustomResponsive.isTabletSmall(context) ||
        AppCustomResponsive.isMobileLarge(context) ||
        AppCustomResponsive.isMobileMedium(context) ||
        AppCustomResponsive.isMobileSmall(context)) {
      return 235.0;
    } else {
      // Default for other screen sizes
      return 330.0;
    }
  }

  double getVsHeight(BuildContext context) {
    if (!(AppCustomResponsive.isTabletSmall(context) ||
        AppCustomResponsive.isMobileLarge(context) ||
        AppCustomResponsive.isMobileMedium(context) ||
        AppCustomResponsive.isMobileSmall(context))) {
      return 235.0;
    } else {
      // Default for other screen sizes
      return 185.0;
    }
  }

  double getFirstAngleLineHeight(BuildContext context) {
    if (!(AppCustomResponsive.isTabletSmall(context) ||
        AppCustomResponsive.isMobileLarge(context) ||
        AppCustomResponsive.isMobileMedium(context) ||
        AppCustomResponsive.isMobileSmall(context))) {
      return 105.0;
    } else {
      // Default for other screen sizes
      return 75.0;
    }
  }

  double getSecondAngleLineHeight(BuildContext context) {
    if (!(AppCustomResponsive.isTabletSmall(context) ||
        AppCustomResponsive.isMobileLarge(context) ||
        AppCustomResponsive.isMobileMedium(context) ||
        AppCustomResponsive.isMobileSmall(context))) {
      return 80.0;
    } else {
      // Default for other screen sizes
      return 40.0;
    }
  }

  double getSecondAngleLineTopPosition(BuildContext context) {
    if (!(AppCustomResponsive.isTabletSmall(context) ||
        AppCustomResponsive.isMobileLarge(context) ||
        AppCustomResponsive.isMobileMedium(context) ||
        AppCustomResponsive.isMobileSmall(context))) {
      return 151.0;
    } else {
      // Default for other screen sizes
      return 115.0;
    }
  }

  double getVsCircleTopPosition(BuildContext context) {
    if (!(AppCustomResponsive.isTabletSmall(context) ||
        AppCustomResponsive.isMobileLarge(context) ||
        AppCustomResponsive.isMobileMedium(context) ||
        AppCustomResponsive.isMobileSmall(context))) {
      return 99.0;
    } else {
      // Default for other screen sizes
      return 73.0;
    }
  }

  double getMeasureUpOpponentHeight(BuildContext context) {
    if (!(AppCustomResponsive.isTabletSmall(context) ||
        AppCustomResponsive.isMobileLarge(context) ||
        AppCustomResponsive.isMobileMedium(context) ||
        AppCustomResponsive.isMobileSmall(context))) {
      return 235.0;
    } else {
      // Default for other screen sizes
      return 185.0;
    }
  }

  double getMeasureUpComparisonHeight(BuildContext context) {
    if (!(AppCustomResponsive.isTabletSmall(context) ||
        AppCustomResponsive.isMobileLarge(context) ||
        AppCustomResponsive.isMobileMedium(context) ||
        AppCustomResponsive.isMobileSmall(context))) {
      return 730.0;
    } else {
      // Default for other screen sizes
      return 560.0;
    }
  }
}
