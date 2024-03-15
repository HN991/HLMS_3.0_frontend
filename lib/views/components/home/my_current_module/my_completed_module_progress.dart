import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppResponsive, ProgressCircularPercentIndicator;

class MyCompletedModuleProgress extends StatelessWidget {
  const MyCompletedModuleProgress({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: 3,
      child: ProgressCircularPercentIndicator(
        radius: AppResponsive.isDesktop(context) ? 75 : 50,
        lineWidth: 5,
        percent: 1,
        progressColor: AppColors.mediumGreen,
        backgroundColor: AppColors.blue,
        centerContainerHeight: AppResponsive.isDesktop(context) ? 130 : 80,
        centerContainerWidth: AppResponsive.isDesktop(context) ? 130 : 80,
        centerContainerColor: AppColors.mediumGreen,
        centerChild: const Icon(
          Icons.done,
          size: 50,
          color: AppColors.white,
        ),
      ),
    );
  }
}
