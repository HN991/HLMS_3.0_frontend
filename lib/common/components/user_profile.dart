import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppResponsive,
        AppRoutes,
        AppString,
        AppText,
        SessionProvider,
        UserAvatarLevel;

class UserProfile extends StatelessWidget {
  final String username, userEmail, profilePicUrl;
  const UserProfile({
    super.key,
    required this.username,
    required this.userEmail,
    required this.profilePicUrl,
  });

  removeSession() async {
    SessionProvider sessionController = SessionProvider();
    sessionController.invalidateSession();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(
        right: AppResponsive.isMobile(context) ? 10 : 30,
      ),
      child: PopupMenuButton(
        tooltip: AppString.profile,
        offset: const Offset(0, 50),
        itemBuilder: (context) {
          return [
            PopupMenuItem(
              value: 0,
              child: const Text(AppString.logout),
              onTap: () {
                removeSession();
                Navigator.of(context).pushReplacementNamed(AppRoutes.login);
              },
            ),
          ];
        },
        //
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
                    userLevel: '7',
                    userLevelsize: 16,
                    userLevelFontSize: AppText.title_12_7.copyWith(
                      color: AppColors.white,
                    ),
                  ),
                )
              ],
            ),
            if (!AppResponsive.isMobile(context)) const SizedBox(width: 4),
            if (!AppResponsive.isMobile(context))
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
                        //'Jonathan Lawrence ',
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
            if (!AppResponsive.isMobile(context)) const SizedBox(width: 8),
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
  }
}
