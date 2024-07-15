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
      width: 220,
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
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            width: timerContainerWidth,
            height: timerContainerHeight,
            decoration: BoxDecoration(
              border: Border.all(
                color: AppColors.lavanderLight.withOpacity(1.0),
                width: 1.0,
              ),
              borderRadius: BorderRadius.circular(24.0),
            ),
            child: Row(
              children: [
                Image.asset(
                  AppImages.alarm,
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: ShaderMask(
                    shaderCallback: (Rect bounds) {
                      return timerLinearGradient.createShader(bounds);
                    },
                    child: Center(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          remainTime,
                          style: isLaptopLarge
                              ? AppText.title_17_7
                                  .copyWith(color: AppColors.white)
                              : AppText.title_14_7
                                  .copyWith(color: AppColors.white),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
