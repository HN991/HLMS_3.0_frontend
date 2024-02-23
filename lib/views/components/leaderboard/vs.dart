import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppCustomResponsive,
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
    final double firstAngleLinePosition =
        LeaderboardResponsive().getFirstAngleLinePosition(context);
    final double secondAngleLinePosition =
        LeaderboardResponsive().getSecondAngleLinePosition(context);

    return SizedBox(
      width: vsWidth,
      height: !AppCustomResponsive.isTabletSmall(context) ? 235.0 : 130.0,
      child: Stack(
        alignment: Alignment.topCenter,
        children: [
          Positioned(
            right: firstAngleLinePosition,
            child: Container(
              height:
                  !AppCustomResponsive.isTabletSmall(context) ? 105.0 : 40.0,
              width: 4.0,
              decoration: BoxDecoration(
                gradient: AppColors.linearGradient6(reverse: true),
              ),
              transform: Matrix4.rotationZ(15 * 3.14159 / 180),
            ),
          ),
          Positioned(
            left: secondAngleLinePosition,
            top: !AppCustomResponsive.isTabletSmall(context) ? 151.0 : 87.0,
            child: Container(
              height:
                  !AppCustomResponsive.isTabletSmall(context) ? 105.0 : 40.0,
              width: 4.0,
              decoration: BoxDecoration(
                gradient: AppColors.linearGradient6(),
              ),
              transform: Matrix4.rotationZ(15 * 3.14159 / 180),
            ),
          ),
          Positioned(
            top: !AppCustomResponsive.isTabletSmall(context) ? 99.0 : 35.0,
            child: Container(
              height: 55.0,
              width: 55,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: AppColors.commonBlue,
                  width: 2.0,
                ),
              ),
              child: Center(
                child: Text(
                  AppString.vs,
                  style:
                      AppText.title_20_7.copyWith(color: AppColors.spaceCadet),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
