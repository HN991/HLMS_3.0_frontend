import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show Avatar, UserLevel, AppImages, AppResponsive, AppColors, AppText;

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
        tooltip: 'profile',
        offset: const Offset(0, 50),
        itemBuilder: (context) {
          return [
            const PopupMenuItem(
              value: 0,
              child: Text('Logout'),
            )
          ];
        },
        //
        child: Row(
          children: [
            Stack(
              children: [
                const Padding(
                  padding: EdgeInsets.all(1.0),
                  child: Avatar(
                    imgUrl: AppImages.defaultFemaleUser,
                    size: 41,
                    bgColor: AppColors.cleanPurple,
                  ),
                ),
                Positioned(
                  right: 0,
                  bottom: 0,
                  child: UserLevel(
                    sides: 6,
                    level: '7',
                    size: 16,
                    fontSize:
                        AppText.title_12_7.copyWith(color: AppColors.white),
                  ),
                ),
              ],
            ),
            if (!AppResponsive.isMobile(context)) const SizedBox(width: 4),
            if (!AppResponsive.isMobile(context))
              SizedBox(
                width: 115,
                height: 36,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      username,
                      style: AppText.title_14_4.copyWith(
                        color: AppColors.spaceCadet,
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
