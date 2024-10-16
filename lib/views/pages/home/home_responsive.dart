import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppCustomResponsive, AppText;

class HomeResponsive {
  // Profile card progress bar width
  double profileCardProgressBarWidth(BuildContext context) {
    if (AppCustomResponsive.isMobileSmall(context) ||
        AppCustomResponsive.isMobileMedium(context)) {
      return 310;
    } else if (AppCustomResponsive.isMobileLarge(context)) {
      return 323;
    } else if (AppCustomResponsive.isTabletSmall(context)) {
      return 350;
    } else if (AppCustomResponsive.isTabletMedium(context)) {
      return 625;
    } else if (AppCustomResponsive.isTabletLarge(context)) {
      return 800;
    } else if (AppCustomResponsive.isLaptopSmall(context)) {
      return 270;
    } else if (AppCustomResponsive.isLaptopMedium(context)) {
      return 320;
    } else if (AppCustomResponsive.isLaptopLarge(context)) {
      return 405;
    } else if (AppCustomResponsive.isMonitor(context)) {
      return 590;
    } else {
      // Default for other screen sizes
      return 410;
    }
  }

  // Current module progress radius
  double getRadius(BuildContext context) {
    if (AppCustomResponsive.isMobileSmall(context) ||
        AppCustomResponsive.isMobileMedium(context)) {
      return 50;
    } else if (AppCustomResponsive.isMobileLarge(context)) {
      return 60;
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

  // Current module center container size
  double centerContainerSize(BuildContext context) {
    if (AppCustomResponsive.isMobileSmall(context) ||
        AppCustomResponsive.isMobileMedium(context)) {
      return 85;
    } else if (AppCustomResponsive.isMobileLarge(context)) {
      return 103;
    } else if (AppCustomResponsive.isTabletSmall(context)) {
      return 65;
    } else if (AppCustomResponsive.isTabletMedium(context)) {
      return 75;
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

  // Upcoming deadline timer width
  double timerWidth(BuildContext context) {
    if (AppCustomResponsive.isMobileSmall(context) ||
        AppCustomResponsive.isMobileMedium(context)) {
      return 175;
    } else if (AppCustomResponsive.isMobileLarge(context)) {
      return 180;
    } else if (AppCustomResponsive.isTabletSmall(context)) {
      return 100;
    } else if (AppCustomResponsive.isTabletMedium(context)) {
      return 45;
    } else if (AppCustomResponsive.isTabletLarge(context)) {
      return 80;
    } else if (AppCustomResponsive.isLaptopSmall(context)) {
      return 160;
    } else if (AppCustomResponsive.isLaptopMedium(context) ||
        AppCustomResponsive.isLaptopLarge(context) ||
        AppCustomResponsive.isMonitor(context)) {
      return 250;
    } else {
      // Default for other screen sizes
      return 75;
    }
  }

  // My course Progress bar width
  double progressBarWidth(BuildContext context) {
    if (AppCustomResponsive.isMobileSmall(context) ||
        AppCustomResponsive.isMobileMedium(context)) {
      return 300;
    } else if (AppCustomResponsive.isMobileLarge(context)) {
      return 320;
    } else if (AppCustomResponsive.isTabletSmall(context)) {
      return 395;
    } else if (AppCustomResponsive.isTabletMedium(context)) {
      return 399;
    } else if (AppCustomResponsive.isTabletLarge(context)) {
      return 400;
    } else if (AppCustomResponsive.isLaptopSmall(context)) {
      return 430;
    } else if (AppCustomResponsive.isLaptopMedium(context) ||
        AppCustomResponsive.isLaptopLarge(context) ||
        AppCustomResponsive.isMonitor(context)) {
      return 450;
    } else {
      // Default for other screen sizes
      return 430;
    }
  }

  // My leanningpath Progress bar width
  double leanningpathProgressBarWidth(BuildContext context) {
    if (AppCustomResponsive.isMobileSmall(context) ||
        AppCustomResponsive.isMobileMedium(context)) {
      return 260;
    } else if (AppCustomResponsive.isMobileLarge(context)) {
      return 258;
    } else if (AppCustomResponsive.isTabletSmall(context)) {
      return 335;
    } else if (AppCustomResponsive.isTabletMedium(context)) {
      return 396;
    } else if (AppCustomResponsive.isTabletLarge(context)) {
      return 360;
    } else if (AppCustomResponsive.isLaptopSmall(context)) {
      return 400;
    } else if (AppCustomResponsive.isLaptopMedium(context) ||
        AppCustomResponsive.isLaptopLarge(context) ||
        AppCustomResponsive.isMonitor(context)) {
      return 400;
    } else {
      // Default for other screen sizes
      return 400;
    }
  }

  double learningPathContainerWidth(BuildContext context) {
    if (AppCustomResponsive.isMobileSmall(context) ||
        AppCustomResponsive.isMobileMedium(context)) {
      return 300;
    } else if (AppCustomResponsive.isMobileLarge(context)) {
      return 300;
    } else if (AppCustomResponsive.isTabletSmall(context)) {
      return 370;
    } else if (AppCustomResponsive.isTabletMedium(context)) {
      return 430;
    } else if (AppCustomResponsive.isTabletLarge(context)) {
      return 400;
    } else if (AppCustomResponsive.isLaptopSmall(context)) {
      return 450;
    } else if (AppCustomResponsive.isLaptopMedium(context) ||
        AppCustomResponsive.isLaptopLarge(context) ||
        AppCustomResponsive.isMonitor(context)) {
      return 450;
    } else {
      // Default for other screen sizes
      return 450;
    }
  }

  TextStyle getLearningPathContinueTextStyle(BuildContext context) {
    if (AppCustomResponsive.isLaptopLarge(context)) {
      return AppText.title_12_5;
    } else if (AppCustomResponsive.isMobileLarge(context)) {
      return AppText.title_12_4;
    } else if (AppCustomResponsive.isMobileSmall(context) ||
        AppCustomResponsive.isMobileMedium(context)) {
      return AppText.title_12_5;
    } else if (AppCustomResponsive.isLaptopSmall(context)) {
      return AppText.title_12_7;
    } else if (AppCustomResponsive.isTabletSmall(context)) {
      return AppText.title_12_5;
    } else if (AppCustomResponsive.isTabletMedium(context)) {
      return AppText.title_12_3;
    } else if (AppCustomResponsive.isTabletLarge(context)) {
      return AppText.title_12_7;
    } else {
      // Default for other screen sizes
      return AppText.title_30_7;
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
      return AppText.title_12_5;
    } else {
      // Default for other screen sizes
      return AppText.title_30_7;
    }
  }

  TextStyle getLearningPathRePassTextStyle(BuildContext context) {
    if (AppCustomResponsive.isLaptopLarge(context)) {
      return AppText.title_12_5;
    } else if (AppCustomResponsive.isMobileLarge(context)) {
      return AppText.title_14_7;
    } else if (AppCustomResponsive.isMobileSmall(context) ||
        AppCustomResponsive.isMobileMedium(context)) {
      return AppText.title_12_3;
    } else if (AppCustomResponsive.isLaptopSmall(context)) {
      return AppText.title_12_5;
    } else if (AppCustomResponsive.isTabletSmall(context)) {
      return AppText.title_12_7;
    } else {
      // Default for other screen sizes
      return AppText.title_30_7;
    }
  }

  TextStyle getLearningPathCompletedTextStyle(BuildContext context) {
    if (AppCustomResponsive.isLaptopLarge(context)) {
      return AppText.title_12_5;
    } else if (AppCustomResponsive.isMobileLarge(context)) {
      return AppText.title_12_3;
    } else if (AppCustomResponsive.isMobileSmall(context) ||
        AppCustomResponsive.isMobileMedium(context)) {
      return AppText.title_12_5;
    } else if (AppCustomResponsive.isLaptopSmall(context)) {
      return AppText.title_12_7;
    } else if (AppCustomResponsive.isTabletSmall(context)) {
      return AppText.title_12_3;
    } else {
      // Default for other screen sizes
      return AppText.title_30_7;
    }
  }

  // Upcoming deadline timer font size
  TextStyle timerFontSize(BuildContext context) {
    if (AppCustomResponsive.isMobileSmall(context) ||
        AppCustomResponsive.isMobileMedium(context) ||
        AppCustomResponsive.isMobileLarge(context) ||
        AppCustomResponsive.isTabletSmall(context) ||
        AppCustomResponsive.isTabletMedium(context) ||
        AppCustomResponsive.isTabletLarge(context) ||
        AppCustomResponsive.isLaptopSmall(context)) {
      return AppText.title_12_3;
    } else if (AppCustomResponsive.isLaptopMedium(context) ||
        AppCustomResponsive.isLaptopLarge(context) ||
        AppCustomResponsive.isMonitor(context)) {
      return AppText.title_20_9;
    } else {
      // Default for other screen sizes
      return AppText.title_12_3;
    }
  }

  // Social wall height
  double socialWallHeight(BuildContext context) {
    if (AppCustomResponsive.isMobileSmall(context) ||
        AppCustomResponsive.isMobileMedium(context)) {
      return 300;
    } else if (AppCustomResponsive.isMobileLarge(context)) {
      return 320;
    } else if (AppCustomResponsive.isTabletSmall(context)) {
      return 350;
    } else if (AppCustomResponsive.isTabletMedium(context)) {
      return 360;
    } else if (AppCustomResponsive.isTabletLarge(context)) {
      return 370;
    } else if (AppCustomResponsive.isLaptopSmall(context)) {
      return 850;
    } else if (AppCustomResponsive.isLaptopMedium(context) ||
        AppCustomResponsive.isLaptopLarge(context) ||
        AppCustomResponsive.isMonitor(context)) {
      return 900;
    } else {
      // Default for other screen sizes
      return 430;
    }
  }

  // Social wall width
  double socialWallWidth(BuildContext context) {
    if (AppCustomResponsive.isMobileSmall(context) ||
        AppCustomResponsive.isMobileMedium(context)) {
      return 300;
    } else if (AppCustomResponsive.isMobileLarge(context)) {
      return 320;
    } else if (AppCustomResponsive.isTabletSmall(context)) {
      return 350;
    } else if (AppCustomResponsive.isTabletMedium(context)) {
      return 360;
    } else if (AppCustomResponsive.isTabletLarge(context)) {
      return 370;
    } else if (AppCustomResponsive.isLaptopSmall(context)) {
      return 850;
    } else if (AppCustomResponsive.isLaptopMedium(context) ||
        AppCustomResponsive.isLaptopLarge(context) ||
        AppCustomResponsive.isMonitor(context)) {
      return 900;
    } else {
      // Default for other screen sizes
      return 430;
    }
  }
}
