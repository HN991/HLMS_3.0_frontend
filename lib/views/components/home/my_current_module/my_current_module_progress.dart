import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppResponsive, AppText, ProgressCircularPercentIndicator;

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
    return Expanded(
      flex: 3,
      child: ProgressCircularPercentIndicator(
        radius: AppResponsive.isDesktop(context) ? 75 : 50,
        lineWidth: 5,
        percent: myCurrentModuleProgress,
        progressColor: AppColors.white,
        backgroundColor: AppColors.blue,
        centerContainerHeight: AppResponsive.isDesktop(context) ? 130 : 90,
        centerContainerWidth: AppResponsive.isDesktop(context) ? 130 : 90,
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
