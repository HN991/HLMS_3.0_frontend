import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppCustomResponsive, AppResponsive, AppText;

class TopEmployeePositionCircle extends StatelessWidget {
  final String positionLevel;
  final dynamic color;

  const TopEmployeePositionCircle(
      {super.key, required this.positionLevel, required this.color});

  @override
  Widget build(BuildContext context) {
    bool isMobileTab = AppResponsive.isMobile(context) ||
        AppCustomResponsive.isTabletSmall(context);

    return Stack(
      alignment: Alignment.center,
      children: [
        // Outer white circle
        ClipRRect(
          borderRadius: BorderRadius.circular(100.0),
          child: Container(
            height: !isMobileTab ? 37.0 : 30.0,
            width: !isMobileTab ? 37.0 : 30.0,
            color: AppColors.white,
          ),
        ),

        // Inner gradient circle
        ClipRRect(
          borderRadius: BorderRadius.circular(100.0),
          child: Container(
            height: !isMobileTab ? 29.0 : 23.0,
            width: !isMobileTab ? 29.0 : 23.0,
            decoration: BoxDecoration(
              gradient: color is Gradient ? color : null,
              color: color is Color ? color : null,
            ),
            child: Center(
              child: Text(
                positionLevel,
                style: !isMobileTab
                    ? AppText.title_16_6.copyWith(
                        color: AppColors.white,
                      )
                    : AppText.title_14_6.copyWith(
                        color: AppColors.white,
                      ),
              ),
            ),
          ),
        )
      ],
    );
  }
}
