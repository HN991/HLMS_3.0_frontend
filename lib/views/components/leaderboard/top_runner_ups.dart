import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppImages,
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
    final double height =
        LeaderboardResponsive().getTopRunnerUpsHeight(context);

    return SizedBox(
      height: height,
      width: 192.5,
      child: Stack(alignment: Alignment.bottomCenter, children: [
        Padding(
            padding: const EdgeInsets.only(bottom: 65.0),
            child: Avatar(
              imgUrl: runnerUpsProfileImage,
              size: 88.0,
              bgColor: AppColors.lavanderLight,
            )),
        Positioned(
          left: 50.0,
          child: Padding(
              padding: const EdgeInsets.only(bottom: 65.0),
              child: TopEmployeePositionCircle(
                positionLevel: positionLevel,
                color: AppColors.commonBlue,
              )),
        ),
        Padding(
            padding: const EdgeInsets.only(bottom: 30.0),
            child: UserFullName(
              userFullName: fullName,
              fullNameColor: AppColors.spaceCadet,
              fontStyle: AppText.title_14_7,
              enableGesture: true,
            )),
        RoundedXpContainer(
          xpContainerHeight: 28.0,
          xpContainerWidth: 90.0,
          xpValue: xpValue,
          flashIconUrl: AppImages.flashGradient,
          xpFontStyle: AppText.title_14_6,
          xpContainerColor: AppColors.spaceCadet,
        ),
      ]),
    );
  }
}
