import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show
        AchievementTypePoints,
        AppColors,
        AppString,
        AppText,
        LeaderboardResponsive,
        MeasureUpUser,
        usersSampleData;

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

  Map<String, dynamic> getSelectedUserData(String fullName) {
    Map<String, dynamic>? user = usersSampleData.firstWhere(
      (user) => user['fullName'] == fullName,
      orElse: () => {},
    );
    return user;
  }

  @override
  Widget build(BuildContext context) {
    final double containerWidth = LeaderboardResponsive()
        .getUserAchievementComparisonContainerWidth(context);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(10.0),
          child: Container(
            color: AppColors.antiflashWhite,
            height: 567.0,
            width: containerWidth,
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
                    padding: const EdgeInsets.only(
                      left: 12.0,
                      top: 37.0,
                      bottom: 5.0,
                    ),
                    child: Text(
                      AppString.achievementPoints,
                      style: AppText.title_18_7
                          .copyWith(color: AppColors.spaceCadet),
                    ),
                  ),
                ),
                AchievementTypePoints(
                  achievementType: AppString.coursesCompleted,
                  achievementPoints: userData?['coursesCompleted'] ?? 0,
                ),
                AchievementTypePoints(
                  achievementType: AppString.compareAgain,
                  achievementPoints: userData?['completionRation'] ?? 0,
                ),
                AchievementTypePoints(
                  achievementType: AppString.questRewards,
                  achievementPoints: userData?['QuestRewards'] ?? 0,
                ),
                AchievementTypePoints(
                  achievementType: AppString.narration,
                  achievementPoints: userData?['narration'] is String
                      ? Image.network(userData?['narration'])
                      : Container(),
                ),
                AchievementTypePoints(
                  achievementType: AppString.retries,
                  achievementPoints: userData?['retries'] ?? 0,
                ),
                AchievementTypePoints(
                  achievementType: AppString.achievements,
                  achievementPoints: userData?['achievementsNo'] ?? 0,
                ),
                AchievementTypePoints(
                  achievementType: AppString.coins,
                  achievementPoints: userData?['coins'] ?? 0,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
