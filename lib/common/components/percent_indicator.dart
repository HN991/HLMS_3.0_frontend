//This file should be removed

import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart'
    show LinearPercentIndicator, AppColors;

class PercentIndicator extends StatelessWidget {
  final double progress;

  const PercentIndicator({
    super.key,
    required this.progress,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1100,
      height: 11,
      color: AppColors.white.withOpacity(1.0),
      child: SizedBox(
        width: 1100.0,
        height: 11.0,
        child: LinearPercentIndicator(
          lineHeight: 11.0,
          percent: progress,
          backgroundColor: AppColors.antiflashWhite,
          progressColor: AppColors.mediumGreen,
          barRadius: const Radius.circular(10),
          padding: EdgeInsets.zero,
        ),
      ),
    );
  }
}
