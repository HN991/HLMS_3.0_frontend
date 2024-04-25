import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart' show AppCustomResponsive;

class GradebookPageResponsive {
  double getGradebookContainerWidth(BuildContext context) {
    if (AppCustomResponsive.isMonitor(context) ||
        AppCustomResponsive.isLaptopLarge(context)) {
      return 2500.0;
    } else if (AppCustomResponsive.isLaptopMedium(context)) {
      return 1460.0;
    } else if (AppCustomResponsive.isLaptopSmall(context)) {
      return 1360.0;
    } else if (AppCustomResponsive.isTabletLarge(context)) {
      return 1100.0;
    } else if (AppCustomResponsive.isTabletMedium(context)) {
      return 1080.0;
    } else if (AppCustomResponsive.isTabletSmall(context)) {
      return 980.0;
    } else if (AppCustomResponsive.isMobileLarge(context)) {
      return 980.0;
    } else if (AppCustomResponsive.isMobileMedium(context)) {
      return 800.0;
    } else {
      // Default for other screen sizes
      return 520.0;
    }
  }

  double getGradebookCourseCardWidth(BuildContext context) {
    if (AppCustomResponsive.isMonitor(context) ||
        AppCustomResponsive.isLaptopLarge(context)) {
      return 1860.0;
    } else if (AppCustomResponsive.isLaptopMedium(context)) {
      return 1460.0;
    } else if (AppCustomResponsive.isLaptopSmall(context)) {
      return 1260.0;
    } else if (AppCustomResponsive.isTabletLarge(context)) {
      return 1160.0;
    } else if (AppCustomResponsive.isTabletMedium(context)) {
      return 1080.0;
    } else if (AppCustomResponsive.isTabletSmall(context)) {
      return 980.0;
    } else if (AppCustomResponsive.isMobileLarge(context)) {
      return 980.0;
    } else if (AppCustomResponsive.isMobileMedium(context)) {
      return 800.0;
    } else {
      // Default for other screen sizes
      return 520.0;
    }
  }

  double getGradebookCourseCardDetailsWidth(BuildContext context) {
    if (AppCustomResponsive.isMonitor(context) ||
        AppCustomResponsive.isLaptopLarge(context)) {
      return 1134.0;
    } else if (AppCustomResponsive.isLaptopMedium(context)) {
      return 834.0;
    } else if (AppCustomResponsive.isLaptopSmall(context)) {
      return 734.0;
    } else if (AppCustomResponsive.isTabletLarge(context)) {
      return 595.0;
    } else if (AppCustomResponsive.isTabletMedium(context)) {
      return 495.0;
    } else if (AppCustomResponsive.isTabletSmall(context)) {
      return 710.0;
    } else if (AppCustomResponsive.isMobileLarge(context)) {
      return 1200.0;
    } else if (AppCustomResponsive.isMobileMedium(context)) {
      return 800.0;
    } else {
      // Default for other screen sizes
      return 520.0;
    }
  }

  double getGradebookCourseCardDetailsHeight(BuildContext context) {
    if (AppCustomResponsive.isMonitor(context) ||
        AppCustomResponsive.isLaptopLarge(context)) {
      return 210.0;
    } else if (AppCustomResponsive.isLaptopMedium(context)) {
      return 210.0;
    } else if (AppCustomResponsive.isLaptopSmall(context)) {
      return 210.0;
    } else if (AppCustomResponsive.isTabletLarge(context)) {
      return 210.0;
    } else if (AppCustomResponsive.isTabletMedium(context)) {
      return 232.0;
    } else if (AppCustomResponsive.isTabletSmall(context)) {
      return 710.0;
    } else if (AppCustomResponsive.isMobileLarge(context)) {
      return 1200.0;
    } else if (AppCustomResponsive.isMobileMedium(context)) {
      return 800.0;
    } else {
      // Default for other screen sizes
      return 520.0;
    }
  }

  // ignore: non_constant_identifier_names
  double GradebookCourseCardCertificateWidth(BuildContext context) {
    if (AppCustomResponsive.isMonitor(context) ||
        AppCustomResponsive.isLaptopLarge(context)) {
      return 520.0;
    } else if (AppCustomResponsive.isLaptopMedium(context)) {
      return 420.0;
    } else if (AppCustomResponsive.isLaptopSmall(context)) {
      return 320.0;
    } else if (AppCustomResponsive.isTabletLarge(context)) {
      return 220.0;
    } else if (AppCustomResponsive.isTabletMedium(context)) {
      return 200.0;
    } else if (AppCustomResponsive.isTabletSmall(context)) {
      return 160.0;
    } else if (AppCustomResponsive.isMobileLarge(context)) {
      return 1200.0;
    } else if (AppCustomResponsive.isMobileMedium(context)) {
      return 800.0;
    } else {
      // Default for other screen sizes
      return 520.0;
    }
  }

  double getGradebookCourseCardExamWidth(BuildContext context) {
    if (AppCustomResponsive.isMonitor(context) ||
        AppCustomResponsive.isLaptopLarge(context)) {
      return 1722.0;
    } else if (AppCustomResponsive.isLaptopMedium(context)) {
      return 1412.0;
    } else if (AppCustomResponsive.isLaptopSmall(context)) {
      return 1212.0;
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

  double getGradebookCourseCardProgressBarWidth(BuildContext context) {
    if (AppCustomResponsive.isMonitor(context) ||
        AppCustomResponsive.isLaptopLarge(context)) {
      return 674.0;
    } else if (AppCustomResponsive.isLaptopMedium(context)) {
      return 574.0;
    } else if (AppCustomResponsive.isLaptopSmall(context)) {
      return 474.0;
    } else if (AppCustomResponsive.isTabletLarge(context)) {
      return 334.0;
    } else if (AppCustomResponsive.isTabletMedium(context)) {
      return 234.0;
    } else if (AppCustomResponsive.isTabletSmall(context)) {
      return 250.0;
    } else if (AppCustomResponsive.isMobileLarge(context)) {
      return 474.0;
    } else if (AppCustomResponsive.isMobileMedium(context)) {
      return 800.0;
    } else {
      // Default for other screen sizes
      return 520.0;
    }
  }
}
