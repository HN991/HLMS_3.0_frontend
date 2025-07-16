import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:go_router/go_router.dart';

import 'package:provider/provider.dart';
import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppFutureBuilderWithReturn,
        AppResponsive,
        AppRoutes,
        AppString,
        AppText,
        LeaderboardProvider,
        UserAvatarLevel;

class UserProfile extends StatelessWidget {
  final String username, userEmail, profilePicUrl;
  final VoidCallback? onRemoveSession;
  final bool? showUserDetails;
  const UserProfile({
    super.key,
    required this.username,
    required this.userEmail,
    required this.profilePicUrl,
    this.onRemoveSession,
    this.showUserDetails = true,
  });

  Future<String> _fetchUserLevel(BuildContext context) async {
    String userLevel = '';
    final xpProvider = Provider.of<LeaderboardProvider>(context, listen: false);
    await xpProvider.fetchLeaderboardData();
    if (xpProvider.leaderboardXps.isNotEmpty) {
      final userList = xpProvider.leaderboardXps;
      final userId = xpProvider.getUserId();
      final int isLoggedUserIndex =
          userList.indexWhere((user) => user.userid == userId);
      if (isLoggedUserIndex != -1) {
        final loggedUserDetails = userList[isLoggedUserIndex];
        userLevel = loggedUserDetails.lvl;
      } else {
        // Add 10xp for login
        userLevel = '1';
      }
    } else {
      userLevel = '1';
    }
    return userLevel;
  }

  @override
  Widget build(BuildContext context) {
    return Builder(builder: (context) {
      return AppFutureBuilderWithReturn<String?>(
        fetchData: () => _fetchUserLevel(context),
        successBuilder: (data) {
          final userLevel = data ?? '0';

          return Container(
            margin: EdgeInsets.only(
              right: AppResponsive.isMobile(context) ? 0 : 30,
            ),
            child: PopupMenuButton(
              color: AppColors.white,
              enabled: !AppResponsive.isMobile(context),
              tooltip: AppString.profile,
              offset: const Offset(0, 50),
              itemBuilder: (context) {
                return [
                  PopupMenuItem(
                    value: 0,
                    child: const Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Icon(Icons.power_settings_new_outlined),
                          Text(
                            AppString.logout,
                            style: AppText.title_15_6,
                          ),
                        ],
                      ),
                    ),
                    onTap: () {
                      if (onRemoveSession != null) {
                        onRemoveSession!();
                      }

                      SchedulerBinding.instance.addPostFrameCallback((_) {
                        if (context.mounted) {
                          context.go(AppRoutes.login);
                        }
                      });
                    },
                  ),
                ];
              },
              child: Row(
                children: [
                  Stack(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(1.0),
                        child: UserAvatarLevel(
                          profilePicUrl: profilePicUrl,
                          profilePicSize: 41,
                          userLevelSides: 6,
                          userLevel: userLevel,
                          userLevelsize: 16,
                          userLevelFontSize: AppText.title_12_7.copyWith(
                            color: AppColors.white,
                          ),
                        ),
                      )
                    ],
                  ),
                  const SizedBox(width: 4),
                  if (showUserDetails == false)
                    SizedBox(
                      width: 115,
                      height: 38,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          FittedBox(
                            child: Text(
                              username,
                              maxLines: 1,
                              style: AppText.title_14_4.copyWith(
                                color: AppColors.spaceCadet,
                              ),
                            ),
                          ),
                          FittedBox(
                            child: Text(
                              userEmail,
                              maxLines: 1,
                              style: AppText.title_12_4.copyWith(
                                color: AppColors.frenchGrey,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  const SizedBox(width: 8),
                  if (!AppResponsive.isMobile(context))
                    Container(
                      width: 24,
                      height: 24,
                      clipBehavior: Clip.antiAlias,
                      decoration: const BoxDecoration(),
                      child: const Stack(
                        children: [
                          Icon(
                            Icons.keyboard_arrow_down_rounded,
                            color: AppColors.spaceCadet,
                          )
                        ],
                      ),
                    ),
                ],
              ),
            ),
          );
        },
        errorBuilder: (error) => Center(
          child: Text('Error: $error'),
        ),
        loadingIndicatorColor: AppColors.white,
      );
    });
  }
}
