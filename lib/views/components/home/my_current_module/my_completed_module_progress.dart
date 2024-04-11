import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppColors, ProgressCircularPercentIndicator;
import 'package:hslms/views/pages/home/home_responsive.dart';

class MyCompletedModuleProgress extends StatelessWidget {
  const MyCompletedModuleProgress({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final double radius = HomeResponsive().getRadius(context);
    final double centerContainerSize =
        HomeResponsive().centerContainerSize(context);
    return Expanded(
      flex: 3,
      child: ProgressCircularPercentIndicator(
        radius: radius,
        lineWidth: 5,
        percent: 1,
        progressColor: AppColors.mediumGreen,
        backgroundColor: AppColors.blue,
        centerContainerHeight: centerContainerSize,
        centerContainerWidth: centerContainerSize,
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
