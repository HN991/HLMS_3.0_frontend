import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppFutureBuilder,
        AppProviders,
        AppResponsive,
        AppText,
        EarnedBadgesPage,
        UserAvatarLevel,
        UserFullName,
        UserProgressBar,
        UserProvider,
        UserRank;
import 'package:provider/provider.dart';

class ProfileCard extends StatelessWidget {
  const ProfileCard({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: AppProviders.getAppProviders(),
      child: Column(
        children: [
          //user profile pic custom widget
          Builder(builder: (context) {
            final userProvider = Provider.of<UserProvider>(context);
            return AppFutureBuilder(
              fetchData: () => userProvider.fetchUserData(),
              successBuilder: () {
                return UserAvatarLevel(
                  profilePicUrl: userProvider.userPictureUrl,
                  profilePicSize: 156,
                  profilePicBgColor: AppColors.cleanPurple,
                  userLevel: "7",
                  userLevelSides: 6,
                  userLevelsize: 56,
                  userLevelFontSize:
                      AppText.title_30_7.copyWith(color: AppColors.white),
                );
              },
              errorBuilder: (error) => Text('Error: $error'),
              loadingIndicatorHeight: 159.0,
              loadingIndicatorColor: AppColors.tealishBlue,
            );
          }),
          // user first name custom widget
          Builder(builder: (context) {
            final userProvider = Provider.of<UserProvider>(context);
            return AppFutureBuilder(
              fetchData: () => userProvider.fetchUserData(),
              successBuilder: () {
                return UserFullName(
                  userFullName: userProvider.fullName,
                  fullNameColor: AppColors.white,
                  fontStyle: AppResponsive.isMobile(context)
                      ? AppText.title_20_9
                      : AppText.title_30_7,
                );
              },
              errorBuilder: (error) => Text('Error: $error'),
            );
          }),
          // //user Rank custom widget
          const UserRank(),
          // //user progress bar
          const UserProgressBar(),
          // //show earned badges for mobile
          if (AppResponsive.isMobile(context)) const EarnedBadgesPage()
        ],
      ),
    );
  }
  // child:
}
