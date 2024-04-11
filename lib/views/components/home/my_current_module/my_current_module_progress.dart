import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppText, ProgressCircularPercentIndicator;
import 'package:hslms/views/pages/home/home_responsive.dart';

class MyCurrentModuleProgress extends StatelessWidget {
  final int totalModuleCount;
  final int completedModuleCount;
  const MyCurrentModuleProgress({
    Key? key,
    required this.totalModuleCount,
    required this.completedModuleCount,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    double myCurrentModuleProgress = completedModuleCount / totalModuleCount;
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
        backgroundColor: AppColors.blue,
        centerContainerHeight: centerContainerSize,
        centerContainerWidth: centerContainerSize,
        centerContainerColor: AppColors.white.withOpacity(0.1),
        centerChild: Text(
          '${(myCurrentModuleProgress * 100).toStringAsFixed(0)}%',
          style: AppText.title_26_7.copyWith(
            color: AppColors.white,
          ),
        ),
      ),
    );
  }
}
