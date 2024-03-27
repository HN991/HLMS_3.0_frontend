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

  double getGradebookContainerHeight(BuildContext context) {
    if (AppCustomResponsive.isMonitor(context) ||
        AppCustomResponsive.isLaptopLarge(context)) {
      return 1675.0;
    } else if (AppCustomResponsive.isLaptopMedium(context)) {
      return 1675.0;
    } else if (AppCustomResponsive.isLaptopSmall(context)) {
      return 1675.0;
    } else if (AppCustomResponsive.isTabletLarge(context)) {
      return 1675.0;
    } else if (AppCustomResponsive.isTabletMedium(context)) {
      return 1730.0;
    } else if (AppCustomResponsive.isTabletSmall(context)) {
      return 1700.0;
    } else if (AppCustomResponsive.isMobileLarge(context)) {
      return 1200.0;
    } else if (AppCustomResponsive.isMobileMedium(context)) {
      return 800.0;
    } else {
      // Default for other screen sizes
      return 520.0;
    }
  }

  double getGradebookAllFirstCourseWidth(BuildContext context) {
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

  double getGradebookAllFirstCourseHeight(BuildContext context) {
    if (AppCustomResponsive.isMonitor(context) ||
        AppCustomResponsive.isLaptopLarge(context)) {
      return 595.0;
    } else if (AppCustomResponsive.isLaptopMedium(context)) {
      return 595.0;
    } else if (AppCustomResponsive.isLaptopSmall(context)) {
      return 595.0;
    } else if (AppCustomResponsive.isTabletLarge(context)) {
      return 595.0;
    } else if (AppCustomResponsive.isTabletMedium(context)) {
      return 625.0;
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

  double getGradebookFirstDetailsWidth(BuildContext context) {
    if (AppCustomResponsive.isMonitor(context) ||
        AppCustomResponsive.isLaptopLarge(context)) {
      return 1034.0;
    } else if (AppCustomResponsive.isLaptopMedium(context)) {
      return 834.0;
    } else if (AppCustomResponsive.isLaptopSmall(context)) {
      return 734.0;
    } else if (AppCustomResponsive.isTabletLarge(context)) {
      return 734.0;
    } else if (AppCustomResponsive.isTabletMedium(context)) {
      return 534.0;
    } else if (AppCustomResponsive.isTabletSmall(context)) {
      return 434.0;
    } else if (AppCustomResponsive.isMobileLarge(context)) {
      return 1200.0;
    } else if (AppCustomResponsive.isMobileMedium(context)) {
      return 800.0;
    } else {
      // Default for other screen sizes
      return 520.0;
    }
  }

  double getGradebookFirstDetailsHeight(BuildContext context) {
    if (AppCustomResponsive.isMonitor(context) ||
        AppCustomResponsive.isLaptopLarge(context)) {
      return 186.0;
    } else if (AppCustomResponsive.isLaptopMedium(context)) {
      return 186.0;
    } else if (AppCustomResponsive.isLaptopSmall(context)) {
      return 186.0;
    } else if (AppCustomResponsive.isTabletLarge(context)) {
      return 186.0;
    } else if (AppCustomResponsive.isTabletMedium(context)) {
      return 215.0;
    } else if (AppCustomResponsive.isTabletSmall(context)) {
      return 300.0;
    } else if (AppCustomResponsive.isMobileLarge(context)) {
      return 1200.0;
    } else if (AppCustomResponsive.isMobileMedium(context)) {
      return 800.0;
    } else {
      // Default for other screen sizes
      return 520.0;
    }
  }

  double getGradebookFirstCertificateDetailsWidth(BuildContext context) {
    if (AppCustomResponsive.isMonitor(context) ||
        AppCustomResponsive.isLaptopLarge(context)) {
      return 620.0;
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

  double getGradebookFirstExamDetailsWidth(BuildContext context) {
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

  double getGradebookFirstProgressBarWidth(BuildContext context) {
    if (AppCustomResponsive.isMonitor(context) ||
        AppCustomResponsive.isLaptopLarge(context)) {
      return 474.0;
    } else if (AppCustomResponsive.isLaptopMedium(context)) {
      return 474.0;
    } else if (AppCustomResponsive.isLaptopSmall(context)) {
      return 474.0;
    } else if (AppCustomResponsive.isTabletLarge(context)) {
      return 474.0;
    } else if (AppCustomResponsive.isTabletMedium(context)) {
      return 274.0;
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

  double getGradebookAllSecondCourseWidth(BuildContext context) {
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
      return 1200.0;
    } else if (AppCustomResponsive.isMobileMedium(context)) {
      return 800.0;
    } else {
      // Default for other screen sizes
      return 520.0;
    }
  }

  double getGradebookAllSecondCourseHeight(BuildContext context) {
    if (AppCustomResponsive.isMonitor(context) ||
        AppCustomResponsive.isLaptopLarge(context)) {
      return 396.0;
    } else if (AppCustomResponsive.isLaptopMedium(context)) {
      return 396.0;
    } else if (AppCustomResponsive.isLaptopSmall(context)) {
      return 396.0;
    } else if (AppCustomResponsive.isTabletLarge(context)) {
      return 396.0;
    } else if (AppCustomResponsive.isTabletMedium(context)) {
      return 426.0;
    } else if (AppCustomResponsive.isTabletSmall(context)) {
      return 426.0;
    } else if (AppCustomResponsive.isMobileLarge(context)) {
      return 1200.0;
    } else if (AppCustomResponsive.isMobileMedium(context)) {
      return 800.0;
    } else {
      // Default for other screen sizes
      return 520.0;
    }
  }

  double getGradebookSecondDetailsWidth(BuildContext context) {
    if (AppCustomResponsive.isMonitor(context) ||
        AppCustomResponsive.isLaptopLarge(context)) {
      return 1034.0;
    } else if (AppCustomResponsive.isLaptopMedium(context)) {
      return 834.0;
    } else if (AppCustomResponsive.isLaptopSmall(context)) {
      return 734.0;
    } else if (AppCustomResponsive.isTabletLarge(context)) {
      return 734.0;
    } else if (AppCustomResponsive.isTabletMedium(context)) {
      return 534.0;
    } else if (AppCustomResponsive.isTabletSmall(context)) {
      return 534.0;
    } else if (AppCustomResponsive.isMobileLarge(context)) {
      return 1200.0;
    } else if (AppCustomResponsive.isMobileMedium(context)) {
      return 800.0;
    } else {
      // Default for other screen sizes
      return 520.0;
    }
  }

  double getGradebookSecondDetailsHeight(BuildContext context) {
    if (AppCustomResponsive.isMonitor(context) ||
        AppCustomResponsive.isLaptopLarge(context)) {
      return 214.0;
    } else if (AppCustomResponsive.isLaptopMedium(context)) {
      return 214.0;
    } else if (AppCustomResponsive.isLaptopSmall(context)) {
      return 214.0;
    } else if (AppCustomResponsive.isTabletLarge(context)) {
      return 214.0;
    } else if (AppCustomResponsive.isTabletMedium(context)) {
      return 244.0;
    } else if (AppCustomResponsive.isTabletSmall(context)) {
      return 244.0;
    } else if (AppCustomResponsive.isMobileLarge(context)) {
      return 1200.0;
    } else if (AppCustomResponsive.isMobileMedium(context)) {
      return 800.0;
    } else {
      // Default for other screen sizes
      return 520.0;
    }
  }

  double getGradebookSecondCertificateDetailsWidth(BuildContext context) {
    if (AppCustomResponsive.isMonitor(context) ||
        AppCustomResponsive.isLaptopLarge(context)) {
      return 620.0;
    } else if (AppCustomResponsive.isLaptopMedium(context)) {
      return 420.0;
    } else if (AppCustomResponsive.isLaptopSmall(context)) {
      return 320.0;
    } else if (AppCustomResponsive.isTabletLarge(context)) {
      return 220.0;
    } else if (AppCustomResponsive.isTabletMedium(context)) {
      return 200.0;
    } else if (AppCustomResponsive.isTabletSmall(context)) {
      return 200.0;
    } else if (AppCustomResponsive.isMobileLarge(context)) {
      return 1200.0;
    } else if (AppCustomResponsive.isMobileMedium(context)) {
      return 800.0;
    } else {
      // Default for other screen sizes
      return 520.0;
    }
  }

  double getGradebookSecondExamDetailsWidth(BuildContext context) {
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

  double getGradebookSecondProgressBarWidth(BuildContext context) {
    if (AppCustomResponsive.isMonitor(context) ||
        AppCustomResponsive.isLaptopLarge(context)) {
      return 474.0;
    } else if (AppCustomResponsive.isLaptopMedium(context)) {
      return 474.0;
    } else if (AppCustomResponsive.isLaptopSmall(context)) {
      return 474.0;
    } else if (AppCustomResponsive.isTabletLarge(context)) {
      return 474.0;
    } else if (AppCustomResponsive.isTabletMedium(context)) {
      return 274.0;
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

  double getGradebookAllThirdCourseWidth(BuildContext context) {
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
      return 1200.0;
    } else if (AppCustomResponsive.isMobileMedium(context)) {
      return 800.0;
    } else {
      // Default for other screen sizes
      return 520.0;
    }
  }

  double getGradebookThirdDetailsWidth(BuildContext context) {
    if (AppCustomResponsive.isMonitor(context) ||
        AppCustomResponsive.isLaptopLarge(context)) {
      return 1034.0;
    } else if (AppCustomResponsive.isLaptopMedium(context)) {
      return 834.0;
    } else if (AppCustomResponsive.isLaptopSmall(context)) {
      return 734.0;
    } else if (AppCustomResponsive.isTabletLarge(context)) {
      return 734.0;
    } else if (AppCustomResponsive.isTabletMedium(context)) {
      return 534.0;
    } else if (AppCustomResponsive.isTabletSmall(context)) {
      return 534.0;
    } else if (AppCustomResponsive.isMobileLarge(context)) {
      return 1200.0;
    } else if (AppCustomResponsive.isMobileMedium(context)) {
      return 800.0;
    } else {
      // Default for other screen sizes
      return 520.0;
    }
  }

  double getGradebookThirdCertificateDetailsWidth(BuildContext context) {
    if (AppCustomResponsive.isMonitor(context) ||
        AppCustomResponsive.isLaptopLarge(context)) {
      return 620.0;
    } else if (AppCustomResponsive.isLaptopMedium(context)) {
      return 420.0;
    } else if (AppCustomResponsive.isLaptopSmall(context)) {
      return 320.0;
    } else if (AppCustomResponsive.isTabletLarge(context)) {
      return 220.0;
    } else if (AppCustomResponsive.isTabletMedium(context)) {
      return 200.0;
    } else if (AppCustomResponsive.isTabletSmall(context)) {
      return 200.0;
    } else if (AppCustomResponsive.isMobileLarge(context)) {
      return 1200.0;
    } else if (AppCustomResponsive.isMobileMedium(context)) {
      return 800.0;
    } else {
      // Default for other screen sizes
      return 520.0;
    }
  }

  double getGradebookThirdExamDetailsWidth(BuildContext context) {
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

  double getGradebookThirdProgressBarWidth(BuildContext context) {
    if (AppCustomResponsive.isMonitor(context) ||
        AppCustomResponsive.isLaptopLarge(context)) {
      return 474.0;
    } else if (AppCustomResponsive.isLaptopMedium(context)) {
      return 474.0;
    } else if (AppCustomResponsive.isLaptopSmall(context)) {
      return 474.0;
    } else if (AppCustomResponsive.isTabletLarge(context)) {
      return 474.0;
    } else if (AppCustomResponsive.isTabletMedium(context)) {
      return 274.0;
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

  double getGradebookAllFourthCourseWidth(BuildContext context) {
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
      return 1200.0;
    } else if (AppCustomResponsive.isMobileMedium(context)) {
      return 800.0;
    } else {
      // Default for other screen sizes
      return 520.0;
    }
  }

  // double getGradebookAllFourthCourseHeight(BuildContext context) {
  //   if (AppCustomResponsive.isMonitor(context) ||
  //       AppCustomResponsive.isLaptopLarge(context)) {
  //     return 318.0;
  //   } else if (AppCustomResponsive.isLaptopMedium(context)) {
  //     return 318.0;
  //   } else if (AppCustomResponsive.isLaptopSmall(context)) {
  //     return 318.0;
  //   } else if (AppCustomResponsive.isTabletLarge(context)) {
  //     return 318.0;
  //   } else if (AppCustomResponsive.isTabletMedium(context)) {
  //     return 318.0;
  //   } else if (AppCustomResponsive.isTabletSmall(context)) {
  //     return 426.0;
  //   } else if (AppCustomResponsive.isMobileLarge(context)) {
  //     return 1200.0;
  //   } else if (AppCustomResponsive.isMobileMedium(context)) {
  //     return 800.0;
  //   } else {
  //     // Default for other screen sizes
  //     return 520.0;
  //   }
  // }

  double getGradebookFourthDetailsWidth(BuildContext context) {
    if (AppCustomResponsive.isMonitor(context) ||
        AppCustomResponsive.isLaptopLarge(context)) {
      return 1034.0;
    } else if (AppCustomResponsive.isLaptopMedium(context)) {
      return 834.0;
    } else if (AppCustomResponsive.isLaptopSmall(context)) {
      return 734.0;
    } else if (AppCustomResponsive.isTabletLarge(context)) {
      return 734.0;
    } else if (AppCustomResponsive.isTabletMedium(context)) {
      return 534.0;
    } else if (AppCustomResponsive.isTabletSmall(context)) {
      return 534.0;
    } else if (AppCustomResponsive.isMobileLarge(context)) {
      return 1200.0;
    } else if (AppCustomResponsive.isMobileMedium(context)) {
      return 800.0;
    } else {
      // Default for other screen sizes
      return 520.0;
    }
  }

  double getGradebookFourthCertificateDetailsWidth(BuildContext context) {
    if (AppCustomResponsive.isMonitor(context) ||
        AppCustomResponsive.isLaptopLarge(context)) {
      return 620.0;
    } else if (AppCustomResponsive.isLaptopMedium(context)) {
      return 420.0;
    } else if (AppCustomResponsive.isLaptopSmall(context)) {
      return 320.0;
    } else if (AppCustomResponsive.isTabletLarge(context)) {
      return 220.0;
    } else if (AppCustomResponsive.isTabletMedium(context)) {
      return 200.0;
    } else if (AppCustomResponsive.isTabletSmall(context)) {
      return 200.0;
    } else if (AppCustomResponsive.isMobileLarge(context)) {
      return 1200.0;
    } else if (AppCustomResponsive.isMobileMedium(context)) {
      return 800.0;
    } else {
      // Default for other screen sizes
      return 520.0;
    }
  }

  double getGradebookFourthExamDetailsWidth(BuildContext context) {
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

  double getGradebookFourthProgressBarWidth(BuildContext context) {
    if (AppCustomResponsive.isMonitor(context) ||
        AppCustomResponsive.isLaptopLarge(context)) {
      return 474.0;
    } else if (AppCustomResponsive.isLaptopMedium(context)) {
      return 474.0;
    } else if (AppCustomResponsive.isLaptopSmall(context)) {
      return 474.0;
    } else if (AppCustomResponsive.isTabletLarge(context)) {
      return 474.0;
    } else if (AppCustomResponsive.isTabletMedium(context)) {
      return 274.0;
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
