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
        (AppCustomResponsive.isLaptopMedium(context))) {
      return 3;
    } else if (AppCustomResponsive.isLaptopSmall(context) ||
        (AppCustomResponsive.isTabletSmall(context))) {
      return 2;
    } else {
      // Default for mobile screen sizes
      return 2;
    }
  }
}
