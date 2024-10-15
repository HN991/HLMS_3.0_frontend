import 'dart:math';
import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppCustomResponsive, AppText;

class CoursePageResponsive {
  double getMainContainerHeight(BuildContext context) {
    if (AppCustomResponsive.isLaptopLarge(context)) {
      return 320.0;
    } else if (AppCustomResponsive.isTabletMedium(context)) {
      return 280.0;
    } else if (AppCustomResponsive.isTabletSmall(context)) {
      return 270.0;
    } else if (AppCustomResponsive.isMobileLarge(context) ||
        AppCustomResponsive.isMobileMedium(context) ||
        AppCustomResponsive.isMobileSmall(context)) {
      return 220.0;
    } else {
      // Default for other screen sizes
      return 290.0;
    }
  }

  TextStyle getTitleFontSize(BuildContext context) {
    if (AppCustomResponsive.isLaptopLarge(context)) {
      return AppText.title_35_7;
    } else if (AppCustomResponsive.isMobileLarge(context) ||
        AppCustomResponsive.isMobileMedium(context) ||
        AppCustomResponsive.isMobileSmall(context)) {
      return AppText.title_20_7;
    } else {
      // Default for other screen sizes
      return AppText.title_30_7;
    }
  }

  TextStyle getDeadlineTitleFontSize(BuildContext context) {
    if (AppCustomResponsive.isMonitor(context) ||
        AppCustomResponsive.isLaptopLarge(context) ||
        AppCustomResponsive.isLaptopMedium(context)) {
      return AppText.title_24_4;
    } else if (AppCustomResponsive.isLaptopSmall(context) ||
        AppCustomResponsive.isTabletLarge(context)) {
      return AppText.title_20_4;
    } else if (AppCustomResponsive.isMobileLarge(context) ||
        AppCustomResponsive.isMobileMedium(context) ||
        AppCustomResponsive.isMobileSmall(context)) {
      return AppText.title_14_4;
    } else {
      // Default for other screen sizes
      return AppText.title_18_4;
    }
  }

  double getTabBarHeight(BuildContext context) {
    if (AppCustomResponsive.isTabletSmall(context)) {
      return 40.0;
    } else if (AppCustomResponsive.isMobileLarge(context) ||
        AppCustomResponsive.isMobileMedium(context) ||
        AppCustomResponsive.isMobileSmall(context)) {
      return 28.0;
    } else {
      // Default for other screen sizes
      return 48.0;
    }
  }

  double getModuleContainerWidth(BuildContext context) {
    if (AppCustomResponsive.isMonitor(context) ||
        AppCustomResponsive.isLaptopLarge(context)) {
      return 1868.0;
    } else if (AppCustomResponsive.isLaptopMedium(context)) {
      return 1468.0;
    } else if (AppCustomResponsive.isLaptopSmall(context)) {
      return 1268.0;
    } else if (AppCustomResponsive.isTabletLarge(context)) {
      return 1180.0;
    } else if (AppCustomResponsive.isTabletMedium(context)) {
      return 1080.0;
    } else if (AppCustomResponsive.isTabletSmall(context)) {
      return 980.0;
    } else if (AppCustomResponsive.isMobileLarge(context)) {
      return 1200.0;
    } else if (AppCustomResponsive.isMobileMedium(context)) {
      return 800.0;
    } else {
      // Default for other screen sizes
      return 520.0;
    }
  }

  double getModuleContainerHeight(BuildContext context) {
    if (AppCustomResponsive.isMonitor(context) ||
        AppCustomResponsive.isLaptopLarge(context)) {
      return 260.0;
    } else if (AppCustomResponsive.isLaptopMedium(context)) {
      return 245.0;
    } else if (AppCustomResponsive.isLaptopSmall(context)) {
      return 210.0;
    } else if (AppCustomResponsive.isTabletLarge(context)) {
      return 185.0;
    } else if (AppCustomResponsive.isTabletMedium(context)) {
      return 170.0;
    } else if (AppCustomResponsive.isTabletSmall(context)) {
      return 165.0;
    } else if (AppCustomResponsive.isMobileLarge(context)) {
      return 155.0;
    } else if (AppCustomResponsive.isMobileMedium(context)) {
      return 116.0;
    } else {
      // Default for other screen sizes
      return 116.0;
    }
  }

  double getModuleBadgeWidth(BuildContext context) {
    if (AppCustomResponsive.isMonitor(context) ||
        AppCustomResponsive.isLaptopLarge(context)) {
      return 226.0;
    } else if (AppCustomResponsive.isLaptopMedium(context)) {
      return 206.0;
    } else if (AppCustomResponsive.isLaptopSmall(context)) {
      return 186.0;
    } else if (AppCustomResponsive.isTabletLarge(context)) {
      return 176.0;
    } else if (AppCustomResponsive.isTabletMedium(context)) {
      return 156.0;
    } else if (AppCustomResponsive.isTabletSmall(context)) {
      return 108.0;
    } else if (AppCustomResponsive.isMobileLarge(context)) {
      return 68.0;
    } else if (AppCustomResponsive.isMobileMedium(context)) {
      return 38.0;
    } else {
      // Default for other screen sizes
      return 48.0;
    }
  }

  double getDefultButtonHeight(BuildContext context) {
    if (AppCustomResponsive.isMonitor(context) ||
        AppCustomResponsive.isLaptopLarge(context) ||
        AppCustomResponsive.isLaptopMedium(context) ||
        AppCustomResponsive.isLaptopSmall(context) ||
        AppCustomResponsive.isLaptopSmall(context)) {
      return 46.0;
    } else if (AppCustomResponsive.isTabletLarge(context) ||
        AppCustomResponsive.isTabletMedium(context)) {
      return 36.0;
    } else if (AppCustomResponsive.isTabletSmall(context)) {
      return 30.6;
    } else if (AppCustomResponsive.isMobileLarge(context) ||
        AppCustomResponsive.isMobileMedium(context)) {
      return 20.0;
    } else {
      // Default for other screen sizes
      return 17.5;
    }
  }

  double getDefultButtonWidth(BuildContext context) {
    if (AppCustomResponsive.isMonitor(context) ||
        AppCustomResponsive.isLaptopLarge(context) ||
        AppCustomResponsive.isLaptopMedium(context)) {
      return 240.0;
    } else if (AppCustomResponsive.isLaptopSmall(context)) {
      return 200.0;
    } else if (AppCustomResponsive.isTabletLarge(context)) {
      return 160.0;
    } else if (AppCustomResponsive.isTabletMedium(context) ||
        AppCustomResponsive.isTabletSmall(context)) {
      return 110.0;
    } else {
      // Default for other screen sizes
      return 70.0;
    }
  }

  double getOverviewAboutCourseWidth(BuildContext context) {
    if (AppCustomResponsive.isMonitor(context) ||
        AppCustomResponsive.isLaptopLarge(context)) {
      return 900.0;
    } else if (AppCustomResponsive.isLaptopMedium(context)) {
      return 759.0;
    } else if (AppCustomResponsive.isLaptopSmall(context)) {
      return 659.0;
    } else if (AppCustomResponsive.isTabletLarge(context)) {
      return 1200.0;
    } else if (AppCustomResponsive.isTabletMedium(context)) {
      return 900.0;
    } else if (AppCustomResponsive.isTabletSmall(context)) {
      return 630.0;
    } else {
      // Default for other screen sizes
      return 500.0;
    }
  }

  double getOverviewAboutCourseHeight(BuildContext context) {
    if (AppCustomResponsive.isMonitor(context) ||
        AppCustomResponsive.isLaptopLarge(context) ||
        AppCustomResponsive.isLaptopMedium(context)) {
      return 271.0;
    } else if (AppCustomResponsive.isLaptopSmall(context)) {
      return 259.0;
    } else if (AppCustomResponsive.isTabletLarge(context)) {
      return 271.0;
    } else if (AppCustomResponsive.isTabletMedium(context)) {
      return 291.0;
    } else if (AppCustomResponsive.isTabletSmall(context)) {
      return 311.0;
    } else if (AppCustomResponsive.isMobileLarge(context)) {
      return 259.0;
    } else {
      // Default for other screen sizes
      return 280.0;
    }
  }

  double getOverviewHowLearningWidth(BuildContext context) {
    if (AppCustomResponsive.isMonitor(context) ||
        AppCustomResponsive.isLaptopLarge(context)) {
      return 900.0;
    } else if (AppCustomResponsive.isLaptopMedium(context)) {
      return 759.0;
    } else if (AppCustomResponsive.isLaptopSmall(context)) {
      return 659.0;
    } else if (AppCustomResponsive.isTabletLarge(context)) {
      return 1200.0;
    } else if (AppCustomResponsive.isTabletMedium(context)) {
      return 900.0;
    } else if (AppCustomResponsive.isTabletSmall(context)) {
      return 630.0;
    } else if (AppCustomResponsive.isMobileLarge(context)) {
      return 500.0;
    } else {
      // Default for other screen sizes
      return 420.0;
    }
  }

  double getOverviewHowLearningHeight(BuildContext context) {
    if (AppCustomResponsive.isMonitor(context) ||
        AppCustomResponsive.isLaptopLarge(context) ||
        AppCustomResponsive.isLaptopMedium(context)) {
      return 440.0;
    } else if (AppCustomResponsive.isLaptopSmall(context)) {
      return 418.0;
    } else if (AppCustomResponsive.isTabletLarge(context)) {
      return 400.0;
    } else if (AppCustomResponsive.isTabletMedium(context)) {
      return 430.0;
    } else if (AppCustomResponsive.isTabletSmall(context)) {
      return 400.0;
    } else if (AppCustomResponsive.isMobileLarge(context)) {
      return 478.0;
    } else {
      // Default for other screen sizes
      return 420.0;
    }
  }

  double getOverviewCertificationWidth(BuildContext context) {
    if (AppCustomResponsive.isMonitor(context) ||
        AppCustomResponsive.isLaptopLarge(context)) {
      return 900.0;
    } else if (AppCustomResponsive.isLaptopMedium(context)) {
      return 759.0;
    } else if (AppCustomResponsive.isLaptopSmall(context)) {
      return 589.0;
    } else if (AppCustomResponsive.isTabletLarge(context)) {
      return 1200.0;
    } else if (AppCustomResponsive.isTabletMedium(context)) {
      return 900.0;
    } else if (AppCustomResponsive.isTabletSmall(context)) {
      return 630.0;
    } else if (AppCustomResponsive.isMobileLarge(context)) {
      return 500.0;
    } else {
      // Default for other screen sizes
      return 420.0;
    }
  }

  double getOverviewCertificationHeight(BuildContext context) {
    if (AppCustomResponsive.isMonitor(context) ||
        AppCustomResponsive.isLaptopLarge(context) ||
        AppCustomResponsive.isLaptopMedium(context)) {
      return 730.0;
    } else if (AppCustomResponsive.isLaptopSmall(context)) {
      return 692.0;
    } else if (AppCustomResponsive.isTabletLarge(context)) {
      return 662.0;
    } else if (AppCustomResponsive.isTabletMedium(context)) {
      return 600.0;
    } else if (AppCustomResponsive.isTabletSmall(context)) {
      return 550.0;
    } else if (AppCustomResponsive.isMobileLarge(context)) {
      return 502.0;
    } else {
      // Default for other screen sizes
      return 520.0;
    }
  }

  double getOverviewBadgeHeight(BuildContext context) {
    if (AppCustomResponsive.isTabletMedium(context)) {
      return 100.0;
    } else if (AppCustomResponsive.isTabletSmall(context)) {
      return 100.0;
    } else if (AppCustomResponsive.isMobileLarge(context)) {
      return 80.0;
    } else {
      // Default for other screen sizes
      return 135.0;
    }
  }

  double getReviewRatingWidth(BuildContext context) {
    if (AppCustomResponsive.isMonitor(context) ||
        AppCustomResponsive.isLaptopLarge(context)) {
      return 900.0;
    } else if (AppCustomResponsive.isLaptopMedium(context)) {
      return 600.0;
    } else if (AppCustomResponsive.isLaptopSmall(context)) {
      return 300.0;
    } else if (AppCustomResponsive.isTabletLarge(context)) {
      return 420.0;
    } else if (AppCustomResponsive.isTabletMedium(context)) {
      return 450.0;
    } else if (AppCustomResponsive.isTabletSmall(context)) {
      return 600.0;
    } else if (AppCustomResponsive.isMobileLarge(context)) {
      return 500.0;
    } else {
      // Default for other screen sizes
      return 420.0;
    }
  }

  double getReviewRatingHeight(BuildContext context) {
    if (AppCustomResponsive.isMonitor(context) ||
        AppCustomResponsive.isLaptopLarge(context) ||
        AppCustomResponsive.isLaptopMedium(context) ||
        AppCustomResponsive.isLaptopSmall(context) ||
        AppCustomResponsive.isTabletLarge(context) ||
        AppCustomResponsive.isMobileLarge(context)) {
      return 544.0;
    } else if (AppCustomResponsive.isTabletMedium(context)) {
      return 612.0;
    } else if (AppCustomResponsive.isTabletSmall(context)) {
      return 720.0;
    } else {
      // Default for other screen sizes
      return 420.0;
    }
  }

  double getReviewStarSize(BuildContext context) {
    if (AppCustomResponsive.isMonitor(context) ||
        AppCustomResponsive.isLaptopMedium(context) ||
        AppCustomResponsive.isLaptopSmall(context) ||
        AppCustomResponsive.isTabletMedium(context) ||
        AppCustomResponsive.isTabletLarge(context) ||
        AppCustomResponsive.isMobileLarge(context)) {
      return 32.0;
    } else if (AppCustomResponsive.isLaptopLarge(context)) {
      return 36.0;
    } else if (AppCustomResponsive.isTabletSmall(context)) {
      return 26.0;
    } else {
      // Default for other screen sizes
      return 20.0;
    }
  }

  TextStyle getReviewsFontSize(BuildContext context) {
    if (AppCustomResponsive.isLaptopLarge(context)) {
      return AppText.title_18_4;
    } else if (AppCustomResponsive.isTabletSmall(context)) {
      return AppText.title_14_4;
    } else {
      // Default for other screen sizes
      return AppText.title_16_4;
    }
  }

  TextStyle getReviewsButtonTextFontSize(BuildContext context) {
    if (AppCustomResponsive.isLaptopLarge(context)) {
      return AppText.title_18_5;
    } else if (AppCustomResponsive.isTabletSmall(context)) {
      return AppText.title_12_4;
    } else {
      // Default for other screen sizes
      return AppText.title_16_5;
    }
  }

  double getReviewReviewWidth(BuildContext context) {
    if (AppCustomResponsive.isMonitor(context) ||
        AppCustomResponsive.isLaptopLarge(context)) {
      return 1300.0;
    } else if (AppCustomResponsive.isLaptopMedium(context)) {
      return 1200.0;
    } else if (AppCustomResponsive.isLaptopSmall(context)) {
      return 1100.0;
    } else if (AppCustomResponsive.isTabletLarge(context)) {
      return 1100.0;
    } else if (AppCustomResponsive.isTabletMedium(context)) {
      return 900.0;
    } else if (AppCustomResponsive.isTabletSmall(context)) {
      return 600.0;
    } else if (AppCustomResponsive.isMobileLarge(context)) {
      return 500.0;
    } else {
      // Default for other screen sizes
      return 420.0;
    }
  }

  double getReviewReviewHeight(BuildContext context) {
    if (AppCustomResponsive.isMonitor(context) ||
        AppCustomResponsive.isLaptopLarge(context) ||
        AppCustomResponsive.isLaptopMedium(context) ||
        AppCustomResponsive.isLaptopSmall(context) ||
        AppCustomResponsive.isTabletLarge(context) ||
        AppCustomResponsive.isTabletMedium(context) ||
        AppCustomResponsive.isTabletSmall(context) ||
        AppCustomResponsive.isMobileLarge(context)) {
      return 700.0;
    } else {
      // Default for other screen sizes
      return 420.0;
    }
  }

  double getReviewCardHeight(BuildContext context) {
    if (AppCustomResponsive.isMobileLarge(context)) {
      return 140.0;
    } else if (AppCustomResponsive.isTabletSmall(context)) {
      return 145.0;
    } else {
      // Default for other screen sizes
      return 133.0;
    }
  }

  double getReviewCardReviewBioWidth(BuildContext context) {
    if (AppCustomResponsive.isMobileLarge(context)) {
      return 415.0;
    } else if (AppCustomResponsive.isTabletSmall(context)) {
      return 444.0;
    } else {
      // Default for other screen sizes
      return 585.0;
    }
  }

  double getReviewCardReviewBioHeight(BuildContext context) {
    if (AppCustomResponsive.isMobileLarge(context)) {
      return 68.0;
    } else if (AppCustomResponsive.isTabletSmall(context)) {
      return 66.0;
    } else {
      // Default for other screen sizes
      return 48.0;
    }
  }

  double getCourseCategoryContainerWidth(BuildContext context) {
    if (AppCustomResponsive.isMobileSmall(context) ||
        AppCustomResponsive.isMobileMedium(context)) {
      return 300;
    } else if (AppCustomResponsive.isMobileLarge(context)) {
      return 345;
    } else if (AppCustomResponsive.isTabletSmall(context)) {
      return 490;
    } else if (AppCustomResponsive.isTabletMedium(context)) {
      return 666;
    } else if (AppCustomResponsive.isTabletLarge(context)) {
      return 800;
    } else if (AppCustomResponsive.isLaptopSmall(context) ||
        AppCustomResponsive.isLaptopMedium(context) ||
        AppCustomResponsive.isLaptopLarge(context)) {
      return 340;
    } else if (AppCustomResponsive.isMonitor(context)) {
      return 600;
    } else {
      // Default for other screen sizes
      return 340;
    }
  }

  double getCourseCategoryListHeight(BuildContext context) {
    if (AppCustomResponsive.isMobileSmall(context)) {
      return 306;
    } else if (AppCustomResponsive.isMobileMedium(context)) {
      return 437;
    } else if (AppCustomResponsive.isMobileLarge(context)) {
      return MediaQuery.of(context).size.height * 0.615;
    } else if (AppCustomResponsive.isTabletSmall(context) ||
        AppCustomResponsive.isTabletMedium(context) ||
        AppCustomResponsive.isTabletLarge(context)) {
      return 500;
    } else if (AppCustomResponsive.isLaptopMedium(context) ||
        AppCustomResponsive.isMonitor(context) ||
        AppCustomResponsive.isLaptopSmall(context) ||
        AppCustomResponsive.isLaptopLarge(context)) {
      return 680;
    } else {
      // Default for other screen sizes
      return 600;
    }
  }

  double getCourseSearchTextFieldWidth(BuildContext context) {
    if (AppCustomResponsive.isMobileSmall(context)) {
      return 300;
    } else if (AppCustomResponsive.isMobileMedium(context)) {
      return 280;
    } else if (AppCustomResponsive.isMobileLarge(context)) {
      return 300;
      // } else if (AppCustomResponsive.isTabletSmall(context)) {
      //   return 500;
      // } else if (AppCustomResponsive.isTabletMedium(context)) {
      //   return 500;
      // } else if (AppCustomResponsive.isTabletLarge(context)) {
      //   return 500;
      // } else if (AppCustomResponsive.isLaptopSmall(context)) {
      //   return 600;
      // } else if (AppCustomResponsive.isLaptopMedium(context)) {
      //   return 600;
      // } else if (AppCustomResponsive.isLaptopLarge(context)) {
      //   return 600;
      // } else if (AppCustomResponsive.isMonitor(context)) {
      //   return 600;
    } else {
      // Default for other screen sizes
      return 600;
    }
  }

  int getCourseCountPerRow(BuildContext context) {
    if (AppCustomResponsive.isMobileSmall(context) ||
        AppCustomResponsive.isMobileMedium(context) ||
        AppCustomResponsive.isMobileLarge(context) ||
        AppCustomResponsive.isTabletSmall(context)) {
      return 1;
    } else {
      // Default for other screen sizes
      return 3;
    }
  }

  double getIntroContentViewImageHeight(BuildContext context) {
    if (AppCustomResponsive.isMobileSmall(context) ||
        AppCustomResponsive.isMobileMedium(context) ||
        AppCustomResponsive.isMobileLarge(context)) {
      return 270;
    } else if (AppCustomResponsive.isTabletSmall(context) ||
        AppCustomResponsive.isTabletMedium(context) ||
        AppCustomResponsive.isTabletLarge(context)) {
      return 375;
    } else {
      // Default for other screen sizes
      return 725;
    }
  }

  double getContentListWidth(BuildContext context) {
    if (AppCustomResponsive.isMobileSmall(context) ||
        AppCustomResponsive.isMobileMedium(context) ||
        AppCustomResponsive.isMobileLarge(context)) {
      return MediaQuery.of(context).size.width * 0.9;
    } else if (AppCustomResponsive.isTabletSmall(context) ||
        AppCustomResponsive.isTabletMedium(context) ||
        AppCustomResponsive.isTabletLarge(context)) {
      return MediaQuery.of(context).size.width * 0.7;
    } else {
      // Default for other screen sizes
      return 400;
    }
  }

  double getActivityHeight(BuildContext context) {
    if (AppCustomResponsive.isMobileSmall(context) ||
        AppCustomResponsive.isMobileMedium(context) ||
        AppCustomResponsive.isMobileLarge(context)) {
      return 250;
    } else if (AppCustomResponsive.isTabletSmall(context) ||
        AppCustomResponsive.isTabletMedium(context) ||
        AppCustomResponsive.isTabletLarge(context)) {
      return 375;
    } else {
      // Default for other screen sizes
      return 500;
    }
  }

  double getPdfHeight(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    double screenWidth = MediaQuery.of(context).size.width;
    double pixelDensity = MediaQuery.of(context).devicePixelRatio;

    double diagonalSize =
        (screenWidth / pixelDensity) * (screenWidth / pixelDensity) +
            (screenHeight / pixelDensity) * (screenHeight / pixelDensity);
    diagonalSize = sqrt(diagonalSize) / pixelDensity;

    if (AppCustomResponsive.isMobileSmall(context)) {
      return 400;
    } else if (AppCustomResponsive.isMobileMedium(context)) {
      return 500;
    } else if (AppCustomResponsive.isMobileLarge(context)) {
      if (diagonalSize >= 6.7) {
        return 503;
      } else if (diagonalSize >= 5.7 && diagonalSize < 6.7) {
        return 530;
      } else {
        return screenHeight * 0.72;
      }
    } else if (AppCustomResponsive.isTabletSmall(context) ||
        AppCustomResponsive.isTabletMedium(context) ||
        AppCustomResponsive.isTabletLarge(context)) {
      return 500;
    } else {
      // Default for other screen sizes
      return 630;
    }
  }

  double getContentViewSectionMargin(BuildContext context) {
    if (AppCustomResponsive.isMobileSmall(context) ||
        AppCustomResponsive.isMobileMedium(context) ||
        AppCustomResponsive.isMobileLarge(context)) {
      return 6;
    } else if (AppCustomResponsive.isTabletSmall(context)) {
      return 40;
    } else if (AppCustomResponsive.isTabletMedium(context) ||
        AppCustomResponsive.isTabletLarge(context)) {
      return 79;
    } else {
      // Default for other screen sizes
      return 0;
    }
  }

  double getCourseCardWidth(BuildContext context) {
    if (AppCustomResponsive.isMonitor(context) ||
        AppCustomResponsive.isLaptopLarge(context)) {
      return MediaQuery.of(context).size.width * 0.2181;
    } else if (AppCustomResponsive.isLaptopMedium(context)) {
      return MediaQuery.of(context).size.width * 0.2054;
    } else if (AppCustomResponsive.isLaptopSmall(context)) {
      return MediaQuery.of(context).size.width * 0.1894;
    } else if (AppCustomResponsive.isTabletLarge(context)) {
      return MediaQuery.of(context).size.width * 0.2702;
    } else if (AppCustomResponsive.isTabletMedium(context)) {
      return MediaQuery.of(context).size.width * 0.2675;
    } else if (AppCustomResponsive.isTabletSmall(context)) {
      return MediaQuery.of(context).size.width * 0.6805;
    } else if (AppCustomResponsive.isMobileLarge(context)) {
      return MediaQuery.of(context).size.width * 0.9140;
    } else if (AppCustomResponsive.isMobileMedium(context)) {
      return MediaQuery.of(context).size.width * 0.9120;
    } else {
      // Default for other screen sizes
      return MediaQuery.of(context).size.width * 0.8968;
    }
  }

  double getCourseCardHeight(BuildContext context) {
    if (AppCustomResponsive.isMonitor(context) ||
        AppCustomResponsive.isLaptopLarge(context) ||
        AppCustomResponsive.isLaptopMedium(context)) {
      return 363;
    } else if (AppCustomResponsive.isLaptopSmall(context)) {
      return 338;
    } else if (AppCustomResponsive.isTabletLarge(context)) {
      return 289;
    } else if (AppCustomResponsive.isTabletMedium(context)) {
      return 359;
    } else if (AppCustomResponsive.isMobileLarge(context)) {
      return 334;
    } else if (AppCustomResponsive.isMobileMedium(context)) {
      return 335;
    } else {
      // Default for other screen sizes
      return 333;
    }
  }

  double getAllCourseLeftMargin(BuildContext context) {
    if (AppCustomResponsive.isMonitor(context) ||
        AppCustomResponsive.isLaptopSmall(context) ||
        AppCustomResponsive.isLaptopLarge(context) ||
        AppCustomResponsive.isLaptopMedium(context)) {
      return 5.0;
    } else if (AppCustomResponsive.isTabletLarge(context)) {
      return 16.0;
    } else if (AppCustomResponsive.isTabletMedium(context) ||
        AppCustomResponsive.isTabletSmall(context)) {
      return 13.0;
    } else {
      // Default for other screen sizes
      return 0;
    }
  }

  double getProgressBarWidth(BuildContext context) {
    if (AppCustomResponsive.isMonitor(context) ||
        AppCustomResponsive.isLaptopLarge(context)) {
      return MediaQuery.of(context).size.width * 0.895;
    } else if (AppCustomResponsive.isLaptopMedium(context)) {
      return MediaQuery.of(context).size.width * 0.885;
    } else if (AppCustomResponsive.isLaptopSmall(context)) {
      return MediaQuery.of(context).size.width * 0.87;
    } else if (AppCustomResponsive.isTabletLarge(context)) {
      return MediaQuery.of(context).size.width * 0.837;
    } else if (AppCustomResponsive.isTabletMedium(context)) {
      return MediaQuery.of(context).size.width * 0.79;
    } else if (AppCustomResponsive.isTabletSmall(context)) {
      return MediaQuery.of(context).size.width * 0.67;
    } else if (AppCustomResponsive.isMobileLarge(context)) {
      return MediaQuery.of(context).size.width * 0.9739;
    } else if (AppCustomResponsive.isMobileMedium(context)) {
      return MediaQuery.of(context).size.width * 0.970;
    } else {
      // Default for other screen sizes
      return MediaQuery.of(context).size.width * 0.9685;
    }
  }

  double getModuleRadius(BuildContext context) {
    if (AppCustomResponsive.isMobileSmall(context)) {
      return 25;
    } else if (AppCustomResponsive.isMobileMedium(context) ||
        AppCustomResponsive.isTabletSmall(context)) {
      return 30;
    } else if (AppCustomResponsive.isMobileLarge(context)) {
      return 35;
    } else if (AppCustomResponsive.isTabletMedium(context)) {
      return 55;
    } else if (AppCustomResponsive.isTabletLarge(context)) {
      return 65;
    } else if (AppCustomResponsive.isLaptopSmall(context)) {
      return 80;
    } else if (AppCustomResponsive.isLaptopMedium(context)) {
      return 90;
    } else if (AppCustomResponsive.isLaptopLarge(context) ||
        AppCustomResponsive.isMonitor(context)) {
      return 100;
    } else {
      // Default for other screen sizes
      return 75;
    }
  }

  // Current module center container size
  double getModuleCenterContainerSize(BuildContext context) {
    if (AppCustomResponsive.isMobileSmall(context)) {
      return 38;
    } else if (AppCustomResponsive.isMobileMedium(context)) {
      return 47;
    } else if (AppCustomResponsive.isMobileLarge(context)) {
      return 55;
    } else if (AppCustomResponsive.isTabletSmall(context)) {
      return 43.5;
    } else if (AppCustomResponsive.isTabletMedium(context)) {
      return 93;
    } else if (AppCustomResponsive.isTabletLarge(context)) {
      return 112;
    } else if (AppCustomResponsive.isLaptopSmall(context)) {
      return 140;
    } else if (AppCustomResponsive.isLaptopMedium(context)) {
      return 160;
    } else if (AppCustomResponsive.isLaptopLarge(context)) {
      return 176;
    } else if (AppCustomResponsive.isMonitor(context)) {
      return 100;
    } else {
      // Default for other screen sizes
      return 75;
    }
  }

  double getModuleCenterIconSize(BuildContext context) {
    if (AppCustomResponsive.isMobileSmall(context)) {
      return 25;
    } else if (AppCustomResponsive.isMobileMedium(context) ||
        AppCustomResponsive.isMobileLarge(context) ||
        AppCustomResponsive.isTabletSmall(context)) {
      return 30;
    } else if (AppCustomResponsive.isTabletMedium(context)) {
      return 45;
    } else if (AppCustomResponsive.isTabletLarge(context)) {
      return 50;
    } else if (AppCustomResponsive.isLaptopSmall(context)) {
      return 60.0;
    } else if (AppCustomResponsive.isLaptopMedium(context) ||
        AppCustomResponsive.isLaptopLarge(context) ||
        AppCustomResponsive.isMonitor(context)) {
      return 70.0;
    } else {
      // Default for other screen sizes
      return 75;
    }
  }

  TextStyle getMyCurrentModuleTextStyle(BuildContext context) {
    if (AppCustomResponsive.isMonitor(context) ||
        AppCustomResponsive.isLaptopLarge(context) ||
        AppCustomResponsive.isLaptopMedium(context)) {
      return AppText.title_35_7.copyWith(
        color: AppColors.white,
      );
    } else if (AppCustomResponsive.isLaptopSmall(context)) {
      return AppText.title_30_7.copyWith(
        color: AppColors.white,
      );
    } else if (AppCustomResponsive.isTabletLarge(context)) {
      return AppText.title_26_7.copyWith(
        color: AppColors.white,
      );
    } else if (AppCustomResponsive.isTabletMedium(context)) {
      return AppText.title_22_7.copyWith(
        color: AppColors.white,
      );
    } else if (AppCustomResponsive.isTabletSmall(context)) {
      return AppText.title_14_7.copyWith(
        color: AppColors.white,
      );
    } else {
      // Default for other screen sizes
      return AppText.title_12_7.copyWith(
        color: AppColors.white,
      );
    }
  }

  double getTimerContainerWidth(BuildContext context) {
    if (AppCustomResponsive.isMobileSmall(context) ||
        AppCustomResponsive.isMobileMedium(context) ||
        AppCustomResponsive.isMobileLarge(context)) {
      return 155;
    } else if (AppCustomResponsive.isTabletSmall(context)) {
      return 190.0;
    } else if (AppCustomResponsive.isTabletMedium(context)) {
      return 200.0;
    } else if (AppCustomResponsive.isTabletLarge(context) ||
        AppCustomResponsive.isLaptopSmall(context)) {
      return 205.0;
    } else if (AppCustomResponsive.isLaptopMedium(context) ||
        AppCustomResponsive.isLaptopLarge(context) ||
        AppCustomResponsive.isMonitor(context)) {
      return 219.0;
    } else {
      // Default for other screen sizes
      return 75;
    }
  }

  double getModuleContainerPaddingVertical(BuildContext context) {
    if (AppCustomResponsive.isMonitor(context) ||
        AppCustomResponsive.isLaptopLarge(context) ||
        AppCustomResponsive.isLaptopMedium(context) ||
        AppCustomResponsive.isLaptopSmall(context) ||
        AppCustomResponsive.isTabletLarge(context)) {
      return 15;
    } else {
      // Default for other screen sizes
      return 10;
    }
  }

  double getModuleContainerPaddingHorizontal(BuildContext context) {
    if (AppCustomResponsive.isMonitor(context) ||
        AppCustomResponsive.isLaptopLarge(context) ||
        AppCustomResponsive.isLaptopMedium(context) ||
        AppCustomResponsive.isLaptopSmall(context) ||
        AppCustomResponsive.isTabletLarge(context)) {
      return 10;
    } else {
      // Default for other screen sizes
      return 0;
    }
  }

  double getCertificateWidth(BuildContext context) {
    if (AppCustomResponsive.isMonitor(context) ||
        AppCustomResponsive.isLaptopLarge(context) ||
        AppCustomResponsive.isLaptopMedium(context) ||
        AppCustomResponsive.isLaptopSmall(context)) {
      return MediaQuery.of(context).size.width * 0.5;
    } else {
      // Default for other screen sizes
      return MediaQuery.of(context).size.width * 0.9;
    }
  }
}
