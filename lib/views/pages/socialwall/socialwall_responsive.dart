import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart' show AppCustomResponsive;

class SocialwallResponsive {
  double getPostListWidth(BuildContext context) {
    if (AppCustomResponsive.isMonitor(context) ||
        AppCustomResponsive.isLaptopLarge(context)) {
      return MediaQuery.of(context).size.width * 0.5;
    } else if (AppCustomResponsive.isLaptopMedium(context)) {
      return MediaQuery.of(context).size.width * 0.55;
    } else if (AppCustomResponsive.isLaptopSmall(context)) {
      return MediaQuery.of(context).size.width * 0.6;
    } else if (AppCustomResponsive.isTabletLarge(context)) {
      return MediaQuery.of(context).size.width * 0.8;
    } else if (AppCustomResponsive.isTabletMedium(context)) {
      return MediaQuery.of(context).size.width * 0.8;
    } else if (AppCustomResponsive.isMobileLarge(context)) {
      return MediaQuery.of(context).size.width * 0.97;
    } else if (AppCustomResponsive.isMobileMedium(context) ||
        AppCustomResponsive.isMobileSmall(context)) {
      return MediaQuery.of(context).size.width * 0.99;
    } else {
      // Default for other screen sizes
      return MediaQuery.of(context).size.width * 0.97;
    }
  }
}
