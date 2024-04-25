import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppResponsive,
        AppString,
        AppText,
        BadgeDetails,
        BadgePercentage,
        LeaderboardResponsive,
        TitleName,
        badgeSampleData;

class AchievementPage extends StatelessWidget {
  const AchievementPage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    LeaderboardResponsive leaderboardResponsive = LeaderboardResponsive();

    return Container(
      height: 500.0,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: const BorderRadius.all(
          Radius.circular(10.0),
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withOpacity(0.04),
            spreadRadius: 0,
            blurRadius: 3,
            offset: const Offset(0, 0),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20.0, 20.0, 3.0, 28.0),
        child: Align(
          alignment: Alignment.topLeft,
          child: Column(
            children: [
              Row(
                children: [
                  TitleName(
                    title: AppString.achievements,
                    fontStyle: !AppResponsive.isMobile(context)
                        ? AppText.title_24_7
                        : AppText.title_20_7,
                  ),
                ],
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(top: 15.0),
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      int badgeCountPerRow =
                          leaderboardResponsive.getBadgeCountPerRow(context);

                      return ListView.builder(
                        itemCount:
                            (badgeSampleData.length / badgeCountPerRow).ceil(),
                        itemBuilder: (context, rowIndex) {
                          int startIndex = rowIndex * badgeCountPerRow;
                          int endIndex = (rowIndex + 1) * badgeCountPerRow;
                          if (endIndex > badgeSampleData.length) {
                            endIndex = badgeSampleData.length;
                          }

                          return Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: List.generate(
                                endIndex - startIndex,
                                (i) {
                                  double badgeProgress =
                                      badgeSampleData[startIndex + i]
                                          ['badgeProgress'];
                                  String badgeImage =
                                      badgeSampleData[startIndex + i]['image'];
                                  String badgeTitle =
                                      badgeSampleData[startIndex + i]
                                          ['badgeName'];
                                  String badgeSubTitle =
                                      badgeSampleData[startIndex + i]
                                          ['levelName'];

                                  return Expanded(
                                    child: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Column(
                                        children: [
                                          BadgePercentage(
                                            badgeProgress: badgeProgress,
                                            badgeImage: badgeImage,
                                            badgeWidth: 110.0,
                                            badgeUsage: 'leaderboard',
                                          ),
                                          BadgeDetails(
                                            badgeTitle: badgeTitle,
                                            badgeSubTitle: badgeSubTitle,
                                            badgeDetailsTopPadding: 5.0,
                                            badgeTitleColor:
                                                AppColors.spaceCadet,
                                            badgeSubTitleColor:
                                                AppColors.frenchGrey,
                                            enableGesture: true,
                                          )
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                          );
                        },
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
