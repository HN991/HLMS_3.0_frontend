import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppText, ProgressCircularPercentIndicator;

class MyCurrentModuleProgress extends StatelessWidget {
  final int totalModuleCount;
  final int completedModuleCount;
  final double radius;
  final double centerContainerSize;
  final TextStyle? myCurrentModuleTextStyle;

  const MyCurrentModuleProgress({
    super.key,
    required this.totalModuleCount,
    required this.completedModuleCount,
    required this.radius,
    required this.centerContainerSize,
    this.myCurrentModuleTextStyle,
  });

  @override
  Widget build(BuildContext context) {
    double myCurrentModuleProgress = completedModuleCount / totalModuleCount;

    return Expanded(
      flex: 3,
      child: ProgressCircularPercentIndicator(
        radius: radius,
        lineWidth: 5,
        percent: myCurrentModuleProgress,
        progressColor: AppColors.white,
        backgroundColor: AppColors.blue,
        centerContainerHeight: centerContainerSize,
        centerContainerWidth: centerContainerSize,
        centerContainerColor: AppColors.white.withOpacity(0.1),
        centerChild: Text(
          '${(myCurrentModuleProgress * 100).toStringAsFixed(0)}%',
          style: myCurrentModuleTextStyle ??
              AppText.title_26_7.copyWith(
                color: AppColors.white,
              ),
        ),
      ),
    );
  }
}
