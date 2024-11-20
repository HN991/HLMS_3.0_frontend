import 'package:flutter/material.dart';

import 'package:provider/provider.dart';
import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppCustomResponsive,
        AppFutureBuilder,
        AppImages,
        AppResponsive,
        AppString,
        AppText,
        BadgeDetails,
        BadgePercentage,
        BadgeProvider,
        LeaderboardResponsive,
        TitleName;

class AchievementPage extends StatelessWidget {
  const AchievementPage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    LeaderboardResponsive leaderboardResponsive = LeaderboardResponsive();

    bool isMobileTab = AppResponsive.isMobile(context) ||
        AppCustomResponsive.isTabletSmall(context);

    return Container(
      height: !isMobileTab ? 500.0 : 437.0,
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
        padding: !isMobileTab
            ? const EdgeInsets.fromLTRB(20.0, 20.0, 3.0, 28.0)
            : const EdgeInsets.fromLTRB(12.0, 10.0, 12.0, 28.0),
        child: Align(
          alignment: Alignment.topLeft,
          child: Column(
            children: [
              Row(
                children: [
                  TitleName(
                    title: AppString.achievements,
                    fontStyle:
                        !isMobileTab ? AppText.title_24_7 : AppText.title_20_7,
                  ),
                ],
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(top: 15.0),
                  child: Builder(builder: (context) {
                    final badgeProvider = Provider.of<BadgeProvider>(context);
                    return AppFutureBuilder(
                      fetchData: () async {
                        await badgeProvider.fetchBadgeData();
                      },
                      successBuilder: () {
                        final badges = badgeProvider.badges
                            .where((badge) => badge.status != 4)
                            .toList();

                        return LayoutBuilder(
                          builder: (context, constraints) {
                            int badgeCountPerRow = leaderboardResponsive
                                .getBadgeCountPerRow(context);

                            if (badges.isEmpty) {
                              return ListView.builder(
                                  itemCount: (2 / badgeCountPerRow).ceil(),
                                  itemBuilder: (context, rowIndex) {
                                    int startIndex =
                                        rowIndex * badgeCountPerRow;
                                    int endIndex =
                                        (rowIndex + 1) * badgeCountPerRow;
                                    if (endIndex > 2) {
                                      endIndex = 2;
                                    }

                                    return Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceEvenly,
                                        children: List.generate(
                                          endIndex - startIndex,
                                          (i) {
                                            double badgeProgress = 0;
                                            String badgeImage =
                                                AppImages.defaultBadge;
                                            String badgeTitle =
                                                AppString.noBadge;
                                            String badgeSubTitle =
                                                AppString.noBadgeAvailable;

                                            return Expanded(
                                              child: Padding(
                                                padding: EdgeInsets.fromLTRB(
                                                    !isMobileTab ? 0 : 8.0,
                                                    8.0,
                                                    !isMobileTab ? 14 : 8.0,
                                                    8.0),
                                                child: Column(
                                                  children: [
                                                    BadgePercentage(
                                                      badgeProgress:
                                                          badgeProgress,
                                                      badgeImage: badgeImage,
                                                      badgeWidth: !isMobileTab
                                                          ? 110
                                                          : 70.0,
                                                      badgeUsage: 'leaderboard',
                                                    ),
                                                    BadgeDetails(
                                                      badgeTitle: badgeTitle,
                                                      badgeSubTitle:
                                                          badgeSubTitle,
                                                      badgeDetailsTopPadding:
                                                          5.0,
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
                                  });
                            } else {
                              return ListView.builder(
                                itemCount:
                                    (badges.length / badgeCountPerRow).ceil(),
                                itemBuilder: (context, rowIndex) {
                                  int startIndex = rowIndex * badgeCountPerRow;
                                  int endIndex =
                                      (rowIndex + 1) * badgeCountPerRow;
                                  if (endIndex > badges.length) {
                                    endIndex = badges.length;
                                  }

                                  return Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceEvenly,
                                      children: List.generate(
                                        endIndex - startIndex,
                                        (i) {
                                          final badge = badges[startIndex + i];
                                          double badgeProgress = 100;
                                          String badgeImage = badge.badgeurl!;
                                          String badgeTitle = badge.name;
                                          String badgeSubTitle =
                                              badge.description;

                                          return Expanded(
                                            child: Padding(
                                              padding: EdgeInsets.fromLTRB(
                                                  !isMobileTab ? 0 : 8.0,
                                                  8.0,
                                                  !isMobileTab ? 14 : 8.0,
                                                  8.0),
                                              child: Column(
                                                children: [
                                                  BadgePercentage(
                                                    badgeProgress:
                                                        badgeProgress,
                                                    badgeImage: badgeImage,
                                                    badgeWidth: !isMobileTab
                                                        ? 110
                                                        : 70.0,
                                                    badgeUsage: 'leaderboard',
                                                  ),
                                                  BadgeDetails(
                                                    badgeTitle: badgeTitle,
                                                    badgeSubTitle:
                                                        badgeSubTitle,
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
                            }
                          },
                        );
                      },
                      errorBuilder: (error) => Text('Error: $error'),
                    );
                  }),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
