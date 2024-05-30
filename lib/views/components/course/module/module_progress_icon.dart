import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart'
    show AppColors, ProgressCircularPercentIndicator, HomeResponsive;

class ModuleProgressIcon extends StatelessWidget {
  final int totalModuleCount;
  final int completedModuleCount;
  final Color backgroundColor;
  final Color iconColor;
  final Color centerContainerColor;
  final String? iconUsage;

  const ModuleProgressIcon({
    Key? key,
    required this.totalModuleCount,
    required this.completedModuleCount,
    required this.backgroundColor,
    required this.iconColor,
    required this.centerContainerColor,
    this.iconUsage,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    double myCurrentModuleProgress;

    if (iconUsage == 'unlock') {
      myCurrentModuleProgress = 0.0;
    } else {
      myCurrentModuleProgress = completedModuleCount / totalModuleCount;
    }

    final double radius = HomeResponsive().getRadius(context);
    final double centerContainerSize =
        HomeResponsive().centerContainerSize(context);
    return Expanded(
      flex: 3,
      child: ProgressCircularPercentIndicator(
          radius: radius,
          lineWidth: 5,
          percent: myCurrentModuleProgress,
          progressColor: AppColors.white,
          backgroundColor: backgroundColor,
          centerContainerHeight: centerContainerSize,
          centerContainerWidth: centerContainerSize,
          centerContainerColor: centerContainerColor,
          centerChild: Icon(
            Icons.lock,
            size: 46,
            color: iconColor,
          )),
    );
  }
}
