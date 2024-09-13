import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppCustomResponsive,
        AppImages,
        AppResponsive,
        AppText,
        AvatarGlow,
        LeaderboardResponsive,
        RoundedXpContainer,
        TopEmployeePositionCircle,
        UserFullName,
        WinnerCircle;

class TopWinner extends StatelessWidget {
  final String winnerProfileImage;
  final String fullName;
  final String positionLevel;
  final int xpValue;

  const TopWinner({
    super.key,
    required this.winnerProfileImage,
    required this.fullName,
    required this.positionLevel,
    required this.xpValue,
  });

  @override
  Widget build(BuildContext context) {
    bool isMobileTab = AppResponsive.isMobile(context) ||
        AppCustomResponsive.isTabletSmall(context);

    LinearGradient xpGradient = AppColors.linearGradient7;

    final double height = LeaderboardResponsive().getTopWinnerHeight(context);

    return SizedBox(
        height: height,
        width: !isMobileTab ? 208.0 : 95,
        child: Stack(
          alignment: Alignment.topCenter,
          children: [
            WinnerCircle(
              winnerProfileImage: winnerProfileImage,
            ),
            Positioned(
              left: !isMobileTab ? 50.0 : 6.0,
              child: Padding(
                  padding: EdgeInsets.only(top: !isMobileTab ? 100.0 : 82.0),
                  child: TopEmployeePositionCircle(
                      positionLevel: positionLevel, color: xpGradient)),
            ),
            Padding(
                padding: EdgeInsets.only(top: !isMobileTab ? 143.0 : 118.0),
                child: UserFullName(
                  userFullName: fullName,
                  fullNameColor: AppColors.spaceCadet,
                  fontStyle:
                      !isMobileTab ? AppText.title_18_8 : AppText.title_13_8,
                  enableGesture: true,
                )),
            AvatarGlow(
              glowColor: AppColors.orangeAccent,
              glowCount: !isMobileTab ? 2 : 1,
              duration: const Duration(milliseconds: 6000),
              repeat: false,
              child: Padding(
                  padding: EdgeInsets.only(top: !isMobileTab ? 170.0 : 140.0),
                  child: RoundedXpContainer(
                    xpContainerHeight: !isMobileTab ? 28.0 : 24.0,
                    xpContainerWidth: !isMobileTab ? 106.0 : 90.0,
                    xpValue: xpValue,
                    flashIconUrl: AppImages.flashWhite,
                    xpFontStyle:
                        !isMobileTab ? AppText.title_15_6 : AppText.title_13_5,
                    xpContainerColor: xpGradient,
                  )),
            ),
          ],
        ));
  }
}
