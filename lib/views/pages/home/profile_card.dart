import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppImages,
        AppResponsive,
        AppText,
        UserAvatarLevel,
        UserFullName,
        UserProgressBar,
        UserRank;

class ProfileCard extends StatelessWidget {
  const ProfileCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        //user profile pic custom widget
        UserAvatarLevel(
          profilePicUrl: AppImages.defaultFemaleUser,
          profilePicSize: 156,
          profilePicBgColor: AppColors.cleanPurple,
          userLevel: "7",
          userLevelSides: 6,
          userLevelsize: 56,
          userLevelFontSize:
              AppText.title_30_7.copyWith(color: AppColors.white),
        ),
        // user first name custom widget
        UserFullName(
          userFullName: "Nuwan Hasanka",
          fullNameColor: AppColors.white,
          fontStyle: AppResponsive.isMobile(context)
              ? AppText.title_20_9
              : AppText.title_30_7,
        ),
        // //user Rank custom widget
        const UserRank(),
        // //user progress bar
        const UserProgressBar(),
        // //show earned badges for mobile
        // if (Responsive.isMobile(context)) const EarnedBadges()
      ],
    );
  }
  // child:
}
