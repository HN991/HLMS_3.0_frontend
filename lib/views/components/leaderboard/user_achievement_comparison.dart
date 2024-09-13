import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show
        AchievementTypePoints,
        AppColors,
        AppCustomResponsive,
        AppResponsive,
        AppString,
        AppText,
        LeaderboardResponsive,
        MeasureUpUser;

class UserAchievementComparison extends StatelessWidget {
  final String profilePicUrl;
  final String userFullName;
  final String userLevel;
  final int firstXpValue;
  final int secondXpValue;
  final double percentage;
  final Map<String, dynamic>? userData;

  const UserAchievementComparison({
    super.key,
    required this.profilePicUrl,
    required this.userFullName,
    required this.firstXpValue,
    required this.secondXpValue,
    this.userData,
    required this.userLevel,
    required this.percentage,
  });

  @override
  Widget build(BuildContext context) {
    final totalXp = (userData?['xp'] ?? 0) + (userData?['balanceValue'] ?? 0);
    final balanceXp = totalXp != 0 ? (userData?['balanceValue']) ?? 0 : 0;

    final double containerWidth = LeaderboardResponsive()
        .getUserAchievementComparisonContainerWidth(context);

    bool isMobileTab = AppResponsive.isMobile(context) ||
        AppCustomResponsive.isTabletSmall(context);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(10.0),
          child: Container(
            color: AppColors.antiflashWhite,
            height: !isMobileTab ? 561.0 : 448.0,
            width: containerWidth,
            child: Padding(
              padding: const EdgeInsets.only(right: 3.0),
              child: Column(
                children: [
                  MeasureUpUser(
                    profilePicUrl: profilePicUrl,
                    userLevel: userLevel,
                    userFullName: userFullName,
                    firstXpValue: firstXpValue,
                    secondXpValue: secondXpValue,
                    percentage: percentage,
                  ),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: EdgeInsets.only(
                        left: 12.0,
                        top: !isMobileTab ? 37.0 : 15.0,
                        bottom: 4.0,
                      ),
                      child: Text(
                        AppString.achievementPoints,
                        style: !isMobileTab
                            ? AppText.title_18_7
                                .copyWith(color: AppColors.spaceCadet)
                            : AppText.title_13_7
                                .copyWith(color: AppColors.spaceCadet),
                      ),
                    ),
                  ),
                  AchievementTypePoints(
                    achievementType: AppString.xpPoints,
                    achievementPoints: userData?['xp'] ?? 0,
                  ),
                  AchievementTypePoints(
                    achievementType: AppString.level,
                    achievementPoints: userData?['lvl'],
                  ),
                  // AchievementTypePoints(
                  //   achievementType: AppString.narration,
                  //   achievementPoints: userData?['narration'] is String
                  //       ? Image.asset(userData?['narration'])
                  //       : Container(),
                  // ),
                  AchievementTypePoints(
                    achievementType: AppString.rank,
                    achievementPoints: userData?['levelName'] ?? '',
                  ),
                  AchievementTypePoints(
                    achievementType: AppString.xpGoal,
                    achievementPoints: totalXp,
                  ),
                  // AchievementTypePoints(
                  //   achievementType: AppString.achievements,
                  //   achievementPoints: userData?['achievementsNo'] ?? 0,
                  // ),
                  AchievementTypePoints(
                    achievementType: AppString.levelUpXp,
                    achievementPoints: balanceXp ?? 0,
                  ),
                  //    AchievementTypePoints(
                  //   achievementType: AppString.coursesCompleted,
                  //   achievementPoints: '-',
                  // ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
