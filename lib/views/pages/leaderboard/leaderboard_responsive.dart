import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart' show AppCustomResponsive;

class LeaderboardResponsive {
  int getBadgeCountPerRow(BuildContext context) {
    if (AppCustomResponsive.isTabletLarge(context)) {
      return 5;
    } else if (AppCustomResponsive.isTabletMedium(context)) {
      return 4;
    } else if (AppCustomResponsive.isMonitor(context) ||
        AppCustomResponsive.isLaptopLarge(context) ||
        AppCustomResponsive.isLaptopMedium(context)) {
      return 3;
    } else if (AppCustomResponsive.isLaptopSmall(context) ||
        AppCustomResponsive.isTabletSmall(context)) {
      return 2;
    } else {
      // Default for mobile screen sizes
      return 2;
    }
  }

  double getVsWidth(BuildContext context) {
    if (AppCustomResponsive.isLaptopSmall(context) ||
        AppCustomResponsive.isMobileLarge(context) ||
        AppCustomResponsive.isMobileMedium(context) ||
        AppCustomResponsive.isMobileSmall(context)) {
      return 70;
    } else {
      // Default for other screen sizes
      return 130;
    }
  }

  double getFirstAngleLinePosition(BuildContext context) {
    if (AppCustomResponsive.isLaptopSmall(context) ||
        AppCustomResponsive.isMobileLarge(context) ||
        AppCustomResponsive.isMobileMedium(context) ||
        AppCustomResponsive.isMobileSmall(context)) {
      return 0.0;
    } else if ((AppCustomResponsive.isTabletSmall(context))) {
      return 40.0;
    } else {
      // Default for other screen sizes
      return 28.0;
    }
  }

  double getSecondAngleLinePosition(BuildContext context) {
    if (AppCustomResponsive.isLaptopSmall(context) ||
        AppCustomResponsive.isMobileLarge(context) ||
        AppCustomResponsive.isMobileMedium(context) ||
        AppCustomResponsive.isMobileSmall(context)) {
      return 25.0;
    } else if ((AppCustomResponsive.isTabletSmall(context))) {
      return 53.0;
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
      return 669.0;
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
}
