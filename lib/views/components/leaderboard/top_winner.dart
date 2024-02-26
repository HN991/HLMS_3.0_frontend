import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppImages,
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
    LinearGradient xpGradient = AppColors.linearGradient7;
    final double height = LeaderboardResponsive().getTopWinnerHeight(context);

    return SizedBox(
        height: height,
        width: 208.0,
        child: Stack(
          alignment: Alignment.topCenter,
          children: [
            WinnerCircle(
                winnerProfileImage: winnerProfileImage, winnerImageSize: 110.0),
            Positioned(
              left: 50.0,
              child: Padding(
                  padding: const EdgeInsets.only(top: 100.0),
                  child: TopEmployeePositionCircle(
                      positionLevel: positionLevel, color: xpGradient)),
            ),
            Padding(
                padding: const EdgeInsets.only(top: 140.0),
                child: UserFullName(
                  userFullName: fullName,
                  fullNameColor: AppColors.spaceCadet,
                  fontStyle: AppText.title_18_8,
                  enableGesture: true,
                )),
            AvatarGlow(
              glowColor: AppColors.orangeAccent,
              glowCount: 2,
              duration: const Duration(milliseconds: 6000),
              repeat: false,
              child: Padding(
                  padding: const EdgeInsets.only(top: 170.0),
                  child: RoundedXpContainer(
                    xpContainerHeight: 28.0,
                    xpContainerWidth: 106.0,
                    xpValue: xpValue,
                    flashIconUrl: AppImages.flashWhite,
                    xpFontStyle: AppText.title_15_6,
                    xpContainerColor: xpGradient,
                  )),
            ),
          ],
        ));
  }
}
