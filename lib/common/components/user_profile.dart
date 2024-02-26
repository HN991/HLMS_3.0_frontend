import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show
        AppImages,
        AppResponsive,
        AppColors,
        AppText,
        UserAvatarLevel,
        AppString;

class UserProfile extends StatelessWidget {
  final String username, userEmail;
  const UserProfile({
    super.key,
    required this.username,
    required this.userEmail,
  });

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
            const PopupMenuItem(
              value: 0,
              child: Text(AppString.logout),
            )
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
                    profilePicUrl: AppImages.defaultFemaleUser,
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
                height: 37,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    FittedBox(
                      child: Text(
                        'Jonathan Lawrence ',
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
