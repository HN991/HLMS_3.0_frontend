import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart'
    show AppColors, ProgressCircularPercentIndicator;

class ModuleProgressIcon extends StatelessWidget {
  final int totalModuleCount;
  final int completedModuleCount;
  final Color backgroundColor;
  final Color iconColor;
  final Color centerContainerColor;
  final String? iconUsage;
  final double radius;
  final double centerContainerSize;
  final double iconSize;

  const ModuleProgressIcon({
    super.key,
    required this.totalModuleCount,
    required this.completedModuleCount,
    required this.backgroundColor,
    required this.iconColor,
    required this.centerContainerColor,
    this.iconUsage,
    required this.radius,
    required this.centerContainerSize,
    required this.iconSize,
  });

  @override
  Widget build(BuildContext context) {
    double myCurrentModuleProgress;

    if (iconUsage == 'unlock') {
      myCurrentModuleProgress = 0.0;
    } else {
      myCurrentModuleProgress = completedModuleCount / totalModuleCount;
    }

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
            size: iconSize,
            color: iconColor,
          )),
    );
  }
}
