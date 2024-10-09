import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppCustomResponsive,
        AppResponsive,
        AppString,
        AppText,
        LeaderboardResponsive,
        UserAvatarLevel;

class MeasureUpOpponent extends StatelessWidget {
  const MeasureUpOpponent({super.key});

  @override
  Widget build(BuildContext context) {
    bool isMobileTab = AppResponsive.isMobile(context) ||
        AppCustomResponsive.isTabletSmall(context);
    final double height =
        LeaderboardResponsive().getMeasureUpOpponentHeight(context);

    return SizedBox(
      height: height,
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.only(top: !isMobileTab ? 28.0 : 20.0),
            child: UserAvatarLevel(
              profilePicUrl: 'https://i.postimg.cc/DyYdj4Xc/default-avatar.png',
              profilePicSize: !isMobileTab ? 122.0 : 90.0,
              userLevelSides: 6,
              userLevel: '',
              userLevelsize: !isMobileTab ? 40 : 30,
              userLevelFontSize: !isMobileTab
                  ? AppText.title_18_7.copyWith(
                      color: AppColors.white,
                    )
                  : AppText.title_14_7.copyWith(
                      color: AppColors.white,
                    ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 13.0),
            child: Text(
              AppString.whoIs,
              style: !isMobileTab
                  ? AppText.title_14_7.copyWith(color: AppColors.spaceCadet)
                  : AppText.title_11_7.copyWith(color: AppColors.spaceCadet),
            ),
          ),
          Padding(
            padding: EdgeInsets.only(top: !isMobileTab ? 11.0 : 9.0),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10.0),
              child: Container(
                height: !isMobileTab ? 12.0 : 9.0,
                width: !isMobileTab ? 120.0 : 88.0,
                color: AppColors.lavanderLight,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
