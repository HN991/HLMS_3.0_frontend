import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppCustomResponsive,
        AppImages,
        AppResponsive,
        AppText,
        Avatar,
        LeaderboardResponsive,
        RoundedXpContainer,
        TopEmployeePositionCircle,
        UserFullName;

class TopRunnerUps extends StatelessWidget {
  final String runnerUpsProfileImage;
  final String fullName;
  final String positionLevel;
  final int xpValue;

  const TopRunnerUps({
    super.key,
    required this.runnerUpsProfileImage,
    required this.fullName,
    required this.positionLevel,
    required this.xpValue,
  });

  @override
  Widget build(BuildContext context) {
    bool isMobileTab = AppResponsive.isMobile(context) ||
        AppCustomResponsive.isTabletSmall(context);

    final double height =
        LeaderboardResponsive().getTopRunnerUpsHeight(context);

    return SizedBox(
      height: height,
      width: !isMobileTab ? 192.5 : 80.0,
      child: Stack(alignment: Alignment.bottomCenter, children: [
        Padding(
            padding: EdgeInsets.only(bottom: !isMobileTab ? 65.0 : 53.0),
            child: Avatar(
              imgUrl: runnerUpsProfileImage,
              size: !isMobileTab ? 88.0 : 65.0,
              bgColor: AppColors.lavanderLight,
            )),
        Positioned(
          left: !isMobileTab ? 50.0 : 8.0,
          child: Padding(
              padding: EdgeInsets.only(bottom: !isMobileTab ? 65.0 : 53.0),
              child: TopEmployeePositionCircle(
                positionLevel: positionLevel,
                color: AppColors.blue,
              )),
        ),
        Padding(
            padding: EdgeInsets.only(bottom: !isMobileTab ? 30.0 : 28.0),
            child: UserFullName(
              userFullName: fullName,
              fullNameColor: AppColors.spaceCadet,
              fontStyle: !isMobileTab ? AppText.title_14_7 : AppText.title_11_7,
              enableGesture: true,
            )),
        RoundedXpContainer(
          xpContainerHeight: !isMobileTab ? 28.0 : 24.0,
          xpContainerWidth: !isMobileTab ? 90.0 : 80.0,
          xpValue: xpValue,
          flashIconUrl: AppImages.flashGradient,
          xpFontStyle: !isMobileTab ? AppText.title_14_6 : AppText.title_12_5,
          xpContainerColor: AppColors.spaceCadet,
        ),
      ]),
    );
  }
}
