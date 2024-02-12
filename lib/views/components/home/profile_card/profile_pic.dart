import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppImages, Avatar, UserLevel, AppText;

class ProfilePic extends StatelessWidget {
  const ProfilePic({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const Padding(
          padding: EdgeInsets.all(1.0),
          child: Avatar(
            imgUrl: AppImages.defaultFemaleUser,
            size: 156,
            bgColor: AppColors.cleanPurple,
          ),
        ),
        Positioned(
          right: 0,
          bottom: 0,
          child: UserLevel(
            sides: 6,
            level: '7',
            size: 56,
            fontSize: AppText.title_30_7.copyWith(color: AppColors.white),
          ),
        ),
      ],
    );
  }
}
