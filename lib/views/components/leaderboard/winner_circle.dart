import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppCustomResponsive, AppImages, AppResponsive, Avatar;

class WinnerCircle extends StatelessWidget {
  final String winnerProfileImage;

  const WinnerCircle({
    super.key,
    required this.winnerProfileImage,
  });

  @override
  Widget build(BuildContext context) {
    bool isMobileTab = AppResponsive.isMobile(context) ||
        AppCustomResponsive.isTabletSmall(context);

    return Stack(
      alignment: Alignment.center,
      children: [
        Positioned(
          top: 0.0,
          left: !isMobileTab ? 70.0 : 60.0,
          child: Image.asset(
            AppImages.crown,
            height: !isMobileTab ? 50.0 : 37.0,
            width: !isMobileTab ? 50.0 : 37.0,
          ),
        ),

        // Outer circle
        Padding(
          padding: !isMobileTab
              ? const EdgeInsets.only(top: 29.0)
              : const EdgeInsets.only(top: 12.5),
          child: Container(
            height: 114.0,
            width: !isMobileTab ? 114.0 : 94.0,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                width: 2,
                style: BorderStyle.solid,
                color: AppColors.transparent,
              ),
              gradient: AppColors.linearGradient2,
            ),
          ),
        ),

        // Inner circle
        Padding(
          padding: !isMobileTab
              ? const EdgeInsets.only(top: 29.0)
              : const EdgeInsets.only(top: 12.5),
          child: Avatar(
            imgUrl: winnerProfileImage,
            size: !isMobileTab ? 110.0 : 90.0,
            bgColor: AppColors.linearGradient2,
            showBorder: true,
          ),
        )
      ],
    );
  }
}
