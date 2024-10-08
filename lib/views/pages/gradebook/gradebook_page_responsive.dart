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
      return MediaQuery.of(context).size.width * 0.5555;
    } else if (AppCustomResponsive.isLaptopMedium(context)) {
      return MediaQuery.of(context).size.width * 0.5128;
    } else if (AppCustomResponsive.isLaptopSmall(context)) {
      return MediaQuery.of(context).size.width * 0.5128;
    } else if (AppCustomResponsive.isTabletLarge(context)) {
      return MediaQuery.of(context).size.width * 0.4782;
    } else if (AppCustomResponsive.isTabletMedium(context)) {
      return MediaQuery.of(context).size.width * 0.4788;
    } else if (AppCustomResponsive.isTabletSmall(context) ||
        AppCustomResponsive.isMobileLarge(context)) {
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
        AppCustomResponsive.isLaptopLarge(context) ||
        AppCustomResponsive.isLaptopMedium(context) ||
        AppCustomResponsive.isLaptopSmall(context) ||
        AppCustomResponsive.isTabletLarge(context) ||
        AppCustomResponsive.isTabletMedium(context)) {
      return 170.0;
    } else if (AppCustomResponsive.isTabletSmall(context) ||
        AppCustomResponsive.isMobileLarge(context)) {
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
        AppCustomResponsive.isLaptopLarge(context) ||
        AppCustomResponsive.isLaptopMedium(context) ||
        AppCustomResponsive.isLaptopSmall(context) ||
        AppCustomResponsive.isTabletLarge(context) ||
        AppCustomResponsive.isTabletMedium(context)) {
      return MediaQuery.of(context).size.width * 0.24;
    } else if (AppCustomResponsive.isTabletSmall(context) ||
        AppCustomResponsive.isMobileLarge(context)) {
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
      return MediaQuery.of(context).size.width * 0.39747;
    } else if (AppCustomResponsive.isLaptopMedium(context)) {
      return MediaQuery.of(context).size.width * 0.3372;
    } else if (AppCustomResponsive.isLaptopSmall(context)) {
      return MediaQuery.of(context).size.width * 0.3152;
    } else if (AppCustomResponsive.isTabletLarge(context)) {
      return MediaQuery.of(context).size.width * 0.2254;
    } else if (AppCustomResponsive.isTabletMedium(context)) {
      return MediaQuery.of(context).size.width * 0.2432;
    } else if (AppCustomResponsive.isTabletSmall(context)) {
      return MediaQuery.of(context).size.width * 0.6307;
    } else if (AppCustomResponsive.isMobileLarge(context)) {
      return MediaQuery.of(context).size.width * 0.848;
    } else if (AppCustomResponsive.isMobileMedium(context)) {
      return MediaQuery.of(context).size.width * 0.84;
    } else {
      return MediaQuery.of(context).size.width * 0.818;
    }
  }

  double getGroupButtonSpacing(BuildContext context) {
    if (AppCustomResponsive.isMonitor(context) ||
        AppCustomResponsive.isLaptopLarge(context) ||
        AppCustomResponsive.isLaptopMedium(context) ||
        AppCustomResponsive.isLaptopSmall(context) ||
        AppCustomResponsive.isTabletLarge(context) ||
        AppCustomResponsive.isTabletMedium(context)) {
      return 15.0;
    } else if (AppCustomResponsive.isTabletSmall(context)) {
      return MediaQuery.of(context).size.width * 0.051;
    } else if (AppCustomResponsive.isMobileLarge(context)) {
      return MediaQuery.of(context).size.width * 0.079;
    } else if (AppCustomResponsive.isMobileMedium(context)) {
      return MediaQuery.of(context).size.width * 0.08;
    } else {
      // Default for other screen sizes
      return MediaQuery.of(context).size.width * 0.03;
    }
  }

  double getCertificateBtnWidth(BuildContext context) {
    if (AppCustomResponsive.isMonitor(context) ||
        AppCustomResponsive.isLaptopLarge(context) ||
        AppCustomResponsive.isLaptopMedium(context) ||
        AppCustomResponsive.isLaptopSmall(context)) {
      return MediaQuery.of(context).size.width * 0.17;
    } else if (AppCustomResponsive.isTabletLarge(context)) {
      return MediaQuery.of(context).size.width * 0.209;
    } else if (AppCustomResponsive.isTabletMedium(context)) {
      return MediaQuery.of(context).size.width * 0.4;
    } else if (AppCustomResponsive.isTabletSmall(context)) {
      return MediaQuery.of(context).size.width * 0.5;
    } else if (AppCustomResponsive.isMobileLarge(context) ||
        AppCustomResponsive.isMobileMedium(context)) {
      return MediaQuery.of(context).size.width * 0.7;
    } else {
      // Default for other screen sizes
      return MediaQuery.of(context).size.width * 0.645;
    }
  }

  double getDateRangeBoxWidth(BuildContext context) {
    if (AppCustomResponsive.isTabletSmall(context)) {
      return 210.0;
    } else if (AppCustomResponsive.isMobileLarge(context)) {
      return 162.0;
    } else {
      // Default for other screen sizes
      return 130.0;
    }
  }
}
