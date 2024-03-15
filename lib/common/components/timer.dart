import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart'
    show AppImages, AppText, AppColors, AppString, AppCustomResponsive;

class Timer extends StatelessWidget {
  final String remainTime;
  final double timerContainerWidth;
  final double? timerContainerHeight;
  final LinearGradient timerLinearGradient;

  const Timer({
    super.key,
    required this.remainTime,
    required this.timerContainerWidth,
    required this.timerLinearGradient,
    this.timerContainerHeight,
  });

  @override
  Widget build(BuildContext context) {
    bool isLaptopLarge = AppCustomResponsive.isLaptopLarge(context);

    return Container(
      width: 141,
      height: isLaptopLarge ? 66 : 50.2,
      color: AppColors.white.withOpacity(1.0),
      alignment: Alignment.topLeft,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(AppString.timeRemaining,
              style: isLaptopLarge
                  ? AppText.title_18_4.copyWith(color: AppColors.frenchGrey)
                  : AppText.title_12_4.copyWith(color: AppColors.frenchGrey)),
          const SizedBox(height: 5),
          Container(
            width: timerContainerWidth,
            height: timerContainerHeight,
            decoration: BoxDecoration(
              border: Border.all(
                color: AppColors.lavanderLight.withOpacity(1.0),
                width: 1.0,
              ),
              borderRadius: BorderRadius.circular(24.0),
            ),
            child: Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    AppImages.alarm,
                  ),
                  const SizedBox(width: 8),
                  const Padding(padding: EdgeInsets.fromLTRB(0, 13, 4, 13)),
                  ShaderMask(
                    shaderCallback: (Rect bounds) {
                      return timerLinearGradient.createShader(bounds);
                    },
                    child: Text(
                      remainTime,
                      style: isLaptopLarge
                          ? AppText.title_18_7.copyWith(color: AppColors.white)
                          : AppText.title_16_7.copyWith(color: AppColors.white),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
