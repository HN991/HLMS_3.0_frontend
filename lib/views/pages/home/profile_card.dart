import 'package:flutter/material.dart';

import 'package:provider/provider.dart';
import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppFutureBuilder,
        AppFutureBuilderWithReturn,
        AppImageUrlModifier,
        AppImages,
        AppProviders,
        AppResponsive,
        AppText,
        EarnedBadgesPage,
        LeaderboardProvider,
        UserAvatarLevel,
        UserFullName,
        UserProgressBar,
        UserProvider,
        UserRank;

class ProfileCard extends StatelessWidget {
  const ProfileCard({super.key});

  Future<Map<String, dynamic>> _fetchData(BuildContext context) async {
    // Add 10xp for login
    String userLevel = '1';
    String userRank = 'Beginner';
    double progress = 8;
    int userXp = 10;
    int balanceValue = 116;

    final userXpProvider =
        Provider.of<LeaderboardProvider>(context, listen: false);
    await userXpProvider.fetchLeaderboardData(forceFetch: true);

    if (userXpProvider.leaderboardXps.isNotEmpty) {
      final userList = userXpProvider.leaderboardXps;
      final userId = userXpProvider.getUserId();

      final int isLoggedUserIndex =
          userList.indexWhere((user) => user.userid == userId);
      if (isLoggedUserIndex != -1) {
        final loggedUserDetails = userList[isLoggedUserIndex];
        userLevel = loggedUserDetails.lvl;
        userRank = loggedUserDetails.levelName;
        progress = loggedUserDetails.progress;
        userXp = loggedUserDetails.xp;
        balanceValue = loggedUserDetails.balanceValue;
      }
    }
    return {
      'userLevel': userLevel,
      'userRank': userRank,
      'progress': progress,
      'userXp': userXp,
      'balanceValue': balanceValue
    };
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: AppProviders.getAppProviders(),
      child: Column(
        children: [
          //user profile pic custom widget
          Builder(builder: (context) {
            return AppFutureBuilderWithReturn<Map<String, dynamic>>(
              fetchData: () => _fetchData(context),
              successBuilder: (data) {
                final userXpProvider =
                    Provider.of<LeaderboardProvider>(context, listen: false);

                final userPictureUrl = userXpProvider.getUserPictureUrl();
                final token = userXpProvider.getToken();
                final userPictures = userPictureUrl != null && token != null
                    ? AppImageUrlModifier.modifyUrl(userPictureUrl, token)
                    : AppImages.defaultFemaleUser;
                final userLevel = data['userLevel'] ?? '0';

                return UserAvatarLevel(
                  profilePicUrl: userPictures,
                  profilePicSize: 156,
                  profilePicBgColor: AppColors.cleanPurple,
                  userLevel: userLevel,
                  userLevelSides: 6,
                  userLevelsize: 56,
                  userLevelFontSize: AppText.title_30_7.copyWith(
                    color: AppColors.white,
                  ),
                  shapeBoarderWidth: 5,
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
          // user Rank custom widget
          Builder(builder: (context) {
            return AppFutureBuilderWithReturn<Map<String, dynamic>>(
              fetchData: () => _fetchData(context),
              successBuilder: (data) {
                final userRank = data['userRank'] ?? '0';
                return UserRank(
                  userRank: userRank,
                );
              },
              errorBuilder: (error) => Text('Error: $error'),
              loadingIndicatorHeight: 27.45,
              loadingIndicatorColor: AppColors.tealishBlue,
            );
          }),
          // user progress bar
          Builder(builder: (context) {
            return AppFutureBuilderWithReturn<Map<String, dynamic>>(
              fetchData: () => _fetchData(context),
              successBuilder: (data) {
                final userProgress = data['progress'] ?? '0';
                final userXp = data['userXp'] ?? '0';
                final balanceXp = data['balanceValue'] ?? '0';
                final totalXp = userXp + balanceXp;
                return UserProgressBar(
                  percentage: userProgress,
                  xp: userXp,
                  totalXp: totalXp,
                  balanceXp: balanceXp,
                );
              },
              errorBuilder: (error) => Text('Error: $error'),
            );
          }),
          // show earned badges for mobile
          if (AppResponsive.isMobile(context) ||
              AppResponsive.isTablet(context))
            const EarnedBadgesPage()
        ],
      ),
    );
  }
}
