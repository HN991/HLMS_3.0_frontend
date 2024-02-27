import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppColors, BadgeImage, CircularPercentIndicator, CircularStrokeCap;

class BadgePercentage extends StatelessWidget {
  final double badgeProgress;
  final String badgeImage;
  final double badgeWidth;
  final String? badgeUsage;

  const BadgePercentage({
    Key? key,
    required this.badgeProgress,
    required this.badgeImage,
    required this.badgeWidth,
    this.badgeUsage,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Color progressColor;

    if (badgeProgress == 100) {
      progressColor = AppColors.mediumGreen;
    } else if (badgeUsage == 'leaderboard') {
      progressColor = AppColors.lightOrange; // Orange color for leaderboard
    } else {
      progressColor =
          AppColors.white; // White color for other cases (e.g., course)
    }

    return CircularPercentIndicator(
      radius: (badgeWidth + 18) / 2,
      lineWidth: 4.0,
      animation: true,
      animationDuration: 2500,
      percent: badgeProgress / 100,
      center: BadgeImage(
        badgeProgress: badgeProgress,
        badgeImage: badgeImage,
        badgeWidth: badgeWidth,
      ),
      circularStrokeCap: CircularStrokeCap.round,
      progressColor: progressColor,
    );
  }
}
