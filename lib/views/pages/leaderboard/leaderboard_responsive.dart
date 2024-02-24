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
}
