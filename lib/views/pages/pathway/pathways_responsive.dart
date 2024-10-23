import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart'
    show AppCustomResponsive, AppText;

class PathwaysResponsive {
  double getLearningPathCardChildAspectRatio(BuildContext context) {
    if (AppCustomResponsive.isMonitor(context)) {
      return 1.7;
    } else if (AppCustomResponsive.isLaptopLarge(context) ||
        AppCustomResponsive.isLaptopMedium(context) ||
        AppCustomResponsive.isTabletLarge(context) ||
        AppCustomResponsive.isTabletMedium(context) ||
        AppCustomResponsive.isTabletSmall(context)) {
      return 1.3;
    } else if (AppCustomResponsive.isLaptopSmall(context)) {
      return .9;
    } else if (AppCustomResponsive.isMobileSmall(context) ||
        AppCustomResponsive.isMobileMedium(context)) {
      return 1.1;
    } else if (AppCustomResponsive.isMobileLarge(context)) {
      return 1.16;
    } else {
      // Default for other screen sizes
      return 1.3;
    }
  }

  double getLearningPathProgressWidth(BuildContext context) {
    if (AppCustomResponsive.isMonitor(context)) {
      return 560;
    } else if (AppCustomResponsive.isTabletSmall(context)) {
      return 320;
    } else if (AppCustomResponsive.isTabletMedium(context)) {
      return 290;
    } else if (AppCustomResponsive.isTabletLarge(context)) {
      return 245;
    } else if (AppCustomResponsive.isLaptopLarge(context)) {
      return 396;
    } else if (AppCustomResponsive.isLaptopMedium(context)) {
      return 280;
    } else if (AppCustomResponsive.isLaptopSmall(context)) {
      return 260;
    } else if (AppCustomResponsive.isMobileSmall(context)) {
      return 200;
    } else if (AppCustomResponsive.isMobileMedium(context)) {
      return 320;
    } else if (AppCustomResponsive.isMobileLarge(context)) {
      return 340;
    } else {
      // Default for other screen sizes
      return 90;
    }
  }

  double getLearningPathContainerWidth(BuildContext context) {
    if (AppCustomResponsive.isMonitor(context)) {
      return 560;
    } else if (AppCustomResponsive.isTabletSmall(context)) {
      return 60;
    } else if (AppCustomResponsive.isTabletMedium(context)) {
      return 60;
    } else if (AppCustomResponsive.isTabletLarge(context)) {
      return 200;
    } else if (AppCustomResponsive.isLaptopLarge(context)) {
      return 80;
    } else if (AppCustomResponsive.isLaptopMedium(context)) {
      return 280;
    } else if (AppCustomResponsive.isLaptopSmall(context)) {
      return 260;
    } else if (AppCustomResponsive.isMobileSmall(context)) {
      return 200;
    } else if (AppCustomResponsive.isMobileMedium(context)) {
      return 320;
    } else if (AppCustomResponsive.isMobileLarge(context)) {
      return 340;
    } else {
      // Default for other screen sizes
      return 90;
    }
  }

  double getLearningPathimageHeight(BuildContext context) {
    if (AppCustomResponsive.isMonitor(context)) {
      return 560;
    } else if (AppCustomResponsive.isTabletSmall(context)) {
      return 125;
    } else if (AppCustomResponsive.isTabletMedium(context)) {
      return 105;
    } else if (AppCustomResponsive.isTabletLarge(context)) {
      return 68;
    } else if (AppCustomResponsive.isLaptopLarge(context)) {
      return 180;
    } else if (AppCustomResponsive.isLaptopMedium(context)) {
      return 200;
    } else if (AppCustomResponsive.isLaptopSmall(context)) {
      return 160;
    } else if (AppCustomResponsive.isMobileSmall(context)) {
      return 140;
    } else if (AppCustomResponsive.isMobileMedium(context)) {
      return 150;
    } else if (AppCustomResponsive.isMobileLarge(context)) {
      return 170;
    } else {
      // Default for other screen sizes
      return 90;
    }
  }

  int getLearningPathcolumnCount(BuildContext context) {
    if (AppCustomResponsive.isMonitor(context)) {
      return 5;
    } else if (AppCustomResponsive.isTabletSmall(context)) {
      return 1;
    } else if (AppCustomResponsive.isTabletMedium(context)) {
      return 2;
    } else if (AppCustomResponsive.isTabletLarge(context)) {
      return 3;
    } else if (AppCustomResponsive.isLaptopLarge(context) ||
        AppCustomResponsive.isLaptopMedium(context) ||
        AppCustomResponsive.isLaptopSmall(context)) {
      return 4;
    } else if (AppCustomResponsive.isMobileSmall(context) ||
        AppCustomResponsive.isMobileMedium(context) ||
        AppCustomResponsive.isMobileLarge(context)) {
      return 1;
    } else {
      // Default for other screen sizes
      return 4;
    }
  }

  TextStyle getLearningPathTimeRemainingStyle(BuildContext context) {
    if (AppCustomResponsive.isLaptopLarge(context)) {
      return AppText.title_16_7;
    } else if (AppCustomResponsive.isMobileLarge(context)) {
      return AppText.title_14_7;
    } else if (AppCustomResponsive.isMobileSmall(context) ||
        AppCustomResponsive.isMobileMedium(context)) {
      return AppText.title_12_7;
    } else if (AppCustomResponsive.isMobileSmall(context) ||
        AppCustomResponsive.isLaptopMedium(context)) {
      return AppText.title_16_6;
    } else if (AppCustomResponsive.isLaptopSmall(context)) {
      return AppText.title_12_7;
    } else if (AppCustomResponsive.isTabletSmall(context)) {
      return AppText.title_12_7;
    } else {
      // Default for other screen sizes
      return AppText.title_12_7;
    }
  }

  TextStyle getLearningPathContinueTextStyle(BuildContext context) {
    if (AppCustomResponsive.isLaptopLarge(context)) {
      return AppText.title_12_5;
    } else if (AppCustomResponsive.isMobileLarge(context)) {
      return AppText.title_12_3;
    } else if (AppCustomResponsive.isMobileSmall(context) ||
        AppCustomResponsive.isMobileMedium(context)) {
      return AppText.title_12_3;
    } else if (AppCustomResponsive.isLaptopSmall(context)) {
      return AppText.title_12_3;
    } else if (AppCustomResponsive.isTabletSmall(context)) {
      return AppText.title_12_3;
    } else if (AppCustomResponsive.isTabletMedium(context)) {
      return AppText.title_12_5;
    } else if (AppCustomResponsive.isTabletLarge(context)) {
      return AppText.title_15_5;
    } else {
      // Default for other screen sizes
      return AppText.title_12_3;
    }
  }

  TextStyle getLearningPathRePassTextStyle(BuildContext context) {
    if (AppCustomResponsive.isLaptopLarge(context)) {
      return AppText.title_12_5;
    } else if (AppCustomResponsive.isMobileLarge(context)) {
      return AppText.title_14_7;
    } else if (AppCustomResponsive.isMobileSmall(context) ||
        AppCustomResponsive.isMobileMedium(context)) {
      return AppText.title_12_7;
    } else if (AppCustomResponsive.isLaptopSmall(context)) {
      return AppText.title_12_7;
    } else if (AppCustomResponsive.isTabletSmall(context)) {
      return AppText.title_12_7;
    } else {
      // Default for other screen sizes
      return AppText.title_12_7;
    }
  }

  TextStyle getLearningPathCompletedTextStyle(BuildContext context) {
    if (AppCustomResponsive.isLaptopLarge(context)) {
      return AppText.title_12_5;
    } else if (AppCustomResponsive.isMobileLarge(context)) {
      return AppText.title_12_3;
    } else if (AppCustomResponsive.isMobileSmall(context) ||
        AppCustomResponsive.isMobileMedium(context)) {
      return AppText.title_12_7;
    } else if (AppCustomResponsive.isLaptopSmall(context)) {
      return AppText.title_12_7;
    } else if (AppCustomResponsive.isTabletSmall(context)) {
      return AppText.title_12_7;
    } else {
      // Default for other screen sizes
      return AppText.title_12_7;
    }
  }
}
