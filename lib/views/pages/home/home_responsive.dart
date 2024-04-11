import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart' show AppCustomResponsive;

class HomeResponsive {
  //current moduel progress radius
  double profileCardProgressBarWidth(BuildContext context) {
    if (AppCustomResponsive.isLaptopSmall(context)) {
      return 375;
    } else if (AppCustomResponsive.isMobileSmall(context)) {
      return 375;
    } else if (AppCustomResponsive.isMobileMedium(context)) {
      return 375;
    } else if (AppCustomResponsive.isMobileLarge(context)) {
      return 375;
    } else if (AppCustomResponsive.isTabletSmall(context)) {
      return 120;
    } else if (AppCustomResponsive.isTabletMedium(context)) {
      return 120;
    } else if (AppCustomResponsive.isTabletLarge(context)) {
      return 120;
    } else if (AppCustomResponsive.isLaptopSmall(context)) {
      return 120;
    } else if (AppCustomResponsive.isLaptopMedium(context)) {
      return 320;
    } else if (AppCustomResponsive.isLaptopLarge(context)) {
      return 420;
    } else if (AppCustomResponsive.isMonitor(context)) {
      return 100;
    } else {
      // Default for other screen sizes
      return 410;
    }
  }

  double getRadius(BuildContext context) {
    if (AppCustomResponsive.isLaptopSmall(context)) {
      return 35;
    } else if (AppCustomResponsive.isMobileSmall(context)) {
      return 35;
    } else if (AppCustomResponsive.isMobileMedium(context)) {
      return 35;
    } else if (AppCustomResponsive.isMobileLarge(context)) {
      return 35;
    } else if (AppCustomResponsive.isTabletSmall(context)) {
      return 40;
    } else if (AppCustomResponsive.isTabletMedium(context)) {
      return 45;
    } else if (AppCustomResponsive.isTabletLarge(context)) {
      return 50;
    } else if (AppCustomResponsive.isLaptopSmall(context)) {
      return 55;
    } else if (AppCustomResponsive.isLaptopMedium(context)) {
      return 60;
    } else if (AppCustomResponsive.isLaptopLarge(context)) {
      return 75;
    } else if (AppCustomResponsive.isMonitor(context)) {
      return 100;
    } else {
      // Default for other screen sizes
      return 75;
    }
  }

  //current moduel center Container Size
  double centerContainerSize(BuildContext context) {
    if (AppCustomResponsive.isLaptopSmall(context)) {
      return 35;
    } else if (AppCustomResponsive.isMobileSmall(context)) {
      return 35;
    } else if (AppCustomResponsive.isMobileMedium(context)) {
      return 35;
    } else if (AppCustomResponsive.isMobileLarge(context)) {
      return 35;
    } else if (AppCustomResponsive.isTabletSmall(context)) {
      return 40;
    } else if (AppCustomResponsive.isTabletMedium(context)) {
      return 45;
    } else if (AppCustomResponsive.isTabletLarge(context)) {
      return 80;
    } else if (AppCustomResponsive.isLaptopSmall(context)) {
      return 90;
    } else if (AppCustomResponsive.isLaptopMedium(context)) {
      return 100;
    } else if (AppCustomResponsive.isLaptopLarge(context)) {
      return 130;
    } else if (AppCustomResponsive.isMonitor(context)) {
      return 100;
    } else {
      // Default for other screen sizes
      return 75;
    }
  }
}
