import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart' show AppCustomResponsive;

class HomeResponsive {
  double profileCardProgressBarWidth(BuildContext context) {
    if (AppCustomResponsive.isMobileSmall(context)) {
      return 100;
    } else if (AppCustomResponsive.isMobileMedium(context)) {
      return 100;
    } else if (AppCustomResponsive.isMobileLarge(context)) {
      return 335;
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
      return 405;
    } else if (AppCustomResponsive.isMonitor(context)) {
      return 100;
    } else {
      // Default for other screen sizes
      return 410;
    }
  }

//current moduel progress radius
  double getRadius(BuildContext context) {
    if (AppCustomResponsive.isMobileSmall(context)) {
      return 35;
    } else if (AppCustomResponsive.isMobileMedium(context)) {
      return 35;
    } else if (AppCustomResponsive.isMobileLarge(context)) {
      return 55;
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
    if (AppCustomResponsive.isMobileSmall(context)) {
      return 35;
    } else if (AppCustomResponsive.isMobileMedium(context)) {
      return 35;
    } else if (AppCustomResponsive.isMobileLarge(context)) {
      return 95;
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
