import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppImages,
        AppString,
        AppText,
        LeaderboardResponsive,
        UserAvatarLevel;

class MeasureUpOpponent extends StatelessWidget {
  const MeasureUpOpponent({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final double height =
        LeaderboardResponsive().getMeasureUpOpponentHeight(context);

    return SizedBox(
      height: height,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 28.0),
            child: UserAvatarLevel(
              profilePicUrl: AppImages.defaultAvatar,
              profilePicSize: 122.0,
              userLevelSides: 6,
              userLevel: '',
              userLevelsize: 40,
              userLevelFontSize: AppText.title_18_7.copyWith(
                color: AppColors.white,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 13.0),
            child: Text(
              AppString.whoIs,
              style: AppText.title_14_7.copyWith(color: AppColors.spaceCadet),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 11.0),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10.0),
              child: Container(
                height: 12.0,
                width: 120.0,
                color: AppColors.lavanderLight,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
