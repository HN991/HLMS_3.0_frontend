import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppCustomResponsive,
        AppResponsive,
        AppString,
        AppText,
        LeaderboardResponsive;

class Vs extends StatelessWidget {
  const Vs({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final double vsWidth = LeaderboardResponsive().getVsWidth(context);
    final double vsHeight = LeaderboardResponsive().getVsHeight(context);
    final double firstAngleLinePosition =
        LeaderboardResponsive().getFirstAngleLinePosition(context);
    final double secondAngleLineLeftPosition =
        LeaderboardResponsive().getSecondAngleLineLeftPosition(context);
    final double secondAngleLineTopPosition =
        LeaderboardResponsive().getSecondAngleLineTopPosition(context);
    final double firstAngleLineHeight =
        LeaderboardResponsive().getFirstAngleLineHeight(context);
    final double secondAngleLineHeight =
        LeaderboardResponsive().getFirstAngleLineHeight(context);
    final double vsCircleTopPosition =
        LeaderboardResponsive().getVsCircleTopPosition(context);
    bool isMobileTab = AppResponsive.isMobile(context) ||
        AppCustomResponsive.isTabletSmall(context);

    return SizedBox(
      width: vsWidth,
      height: vsHeight,
      child: Stack(
        alignment: Alignment.topCenter,
        children: [
          Positioned(
            right: firstAngleLinePosition,
            child: Container(
              height: firstAngleLineHeight,
              width: 4.0,
              decoration: BoxDecoration(
                gradient: AppColors.linearGradient6(reverse: true),
              ),
              transform: Matrix4.rotationZ(15 * 3.14159 / 180),
            ),
          ),
          Positioned(
            left: secondAngleLineLeftPosition,
            top: secondAngleLineTopPosition,
            child: Container(
              height: secondAngleLineHeight,
              width: 4.0,
              decoration: BoxDecoration(
                gradient: AppColors.linearGradient6(),
              ),
              transform: Matrix4.rotationZ(15 * 3.14159 / 180),
            ),
          ),
          Positioned(
            top: vsCircleTopPosition,
            child: Container(
              height: !isMobileTab ? 55.0 : 43.0,
              width: !isMobileTab ? 55.0 : 43.0,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: AppColors.blue,
                  width: 2.0,
                ),
              ),
              child: Center(
                child: Text(
                  AppString.vs,
                  style: !isMobileTab
                      ? AppText.title_20_7.copyWith(color: AppColors.spaceCadet)
                      : AppText.title_16_6
                          .copyWith(color: AppColors.spaceCadet),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
