import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppColors, ProgressCircularPercentIndicator;

class MyCompletedModuleProgress extends StatelessWidget {
  final int completedModuleCount;
  final double radius;
  final double centerContainerSize;
  final double lineWidth;
  final double iconSize;

  const MyCompletedModuleProgress({
    super.key,
    required this.completedModuleCount,
    required this.radius,
    required this.centerContainerSize,
    required this.lineWidth,
    required this.iconSize,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: 3,
      child: ProgressCircularPercentIndicator(
        radius: radius,
        lineWidth: lineWidth,
        percent: 1,
        progressColor:
            completedModuleCount == 0 ? AppColors.grey : AppColors.mediumGreen,
        backgroundColor:
            completedModuleCount == 0 ? AppColors.grey : AppColors.blue,
        centerContainerHeight: centerContainerSize,
        centerContainerWidth: centerContainerSize,
        centerContainerColor: completedModuleCount == 0
            ? AppColors.grey.withOpacity(0.2)
            : AppColors.mediumGreen,
        centerChild: completedModuleCount == 0
            ? Icon(
                Icons.lock,
                size: iconSize,
                color: AppColors.grey,
              )
            : Icon(
                Icons.done,
                size: iconSize,
                color: AppColors.white,
              ),
      ),
    );
  }
}
