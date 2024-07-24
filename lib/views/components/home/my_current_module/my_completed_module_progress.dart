import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppColors, ProgressCircularPercentIndicator, HomeResponsive;

class MyCompletedModuleProgress extends StatelessWidget {
  final int completedModuleCount;

  const MyCompletedModuleProgress({
    Key? key,
    required this.completedModuleCount,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final double radius = HomeResponsive().getRadius(context);
    final double centerContainerSize =
        HomeResponsive().centerContainerSize(context);
    const double lineWidth = 5.0;
    const double iconSize = 50.0;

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
            ? const Icon(
                Icons.lock,
                size: iconSize,
                color: AppColors.grey,
              )
            : const Icon(
                Icons.done,
                size: iconSize,
                color: AppColors.white,
              ),
      ),
    );
  }
}
