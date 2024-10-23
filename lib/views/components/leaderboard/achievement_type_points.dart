import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppCustomResponsive,
        AppNumberFormats,
        AppResponsive,
        AppText,
        LeaderboardResponsive;

class AchievementTypePoints extends StatelessWidget {
  final String achievementType;
  final dynamic achievementPoints;

  const AchievementTypePoints({
    super.key,
    required this.achievementType,
    required this.achievementPoints,
  });

  @override
  Widget build(BuildContext context) {
    bool isMobileTab = AppResponsive.isMobile(context) ||
        AppCustomResponsive.isTabletSmall(context);

    final double leftPadding =
        LeaderboardResponsive().getAchievementTypePointsLeftPadding(context);

    final double containerWidth =
        LeaderboardResponsive().getAchievementTypePointsContainerWidth(context);

    return Padding(
      padding: EdgeInsets.only(left: leftPadding, top: 15.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            achievementType,
            style: !isMobileTab
                ? AppText.title_14_5.copyWith(color: AppColors.spaceCadet)
                : AppText.title_11_5.copyWith(color: AppColors.spaceCadet),
          ),
          SizedBox(
            width: containerWidth,
            child: Center(
              child: _buildAchievementTypePointsWidget(isMobileTab),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAchievementTypePointsWidget(bool isMobileTab) {
    if (achievementPoints is int) {
      // Handle numeric achievement points
      return FittedBox(
        fit: BoxFit.scaleDown,
        child: Text(
          AppNumberFormats.numberFormatMBTQ(achievementPoints),
          maxLines: 1,
          overflow: TextOverflow.clip,
          style: !isMobileTab
              ? AppText.title_14_6.copyWith(color: AppColors.spaceCadet)
              : AppText.title_10_7.copyWith(color: AppColors.spaceCadet),
        ),
      );
    } else if (achievementPoints is String) {
      // Handle all strings
      return FittedBox(
        fit: BoxFit.scaleDown,
        child: Text(
          achievementPoints,
          maxLines: 1,
          overflow: TextOverflow.clip,
          style: !isMobileTab
              ? AppText.title_14_6.copyWith(color: AppColors.spaceCadet)
              : AppText.title_10_7.copyWith(color: AppColors.spaceCadet),
        ),
      );
    } else if (achievementPoints is Image) {
      // Handle Images
      return SizedBox(
        width: 20.0,
        height: 20.0,
        child: achievementPoints,
      );
    }

    // Handle other types
    return Container();
  }
}
