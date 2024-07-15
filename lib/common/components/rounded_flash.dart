import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppImages;

class RoundedFlash extends StatelessWidget {
  final double flashSize;
  final double percentage;
  final double progressBarWidth;

  const RoundedFlash({
    Key? key,
    required this.flashSize,
    required this.percentage,
    required this.progressBarWidth,
  }) : super(key: key);

  double positionFactor(double percentage) {
    if (percentage == 100) {
      return 25;
    } else if (percentage >= 98) {
      return 39;
    } else if (percentage >= 95) {
      return 38;
    } else if (percentage >= 90) {
      return 40;
    } else {
      return 25;
    }
  }

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder(
      tween: Tween<double>(begin: 0.0, end: percentage / 100.0),
      duration: const Duration(milliseconds: 2500),
      builder: (context, double value, child) {
        double flashPosition =
            (progressBarWidth - positionFactor(percentage)) * value;
        return Positioned(
          left: flashPosition,
          child: Stack(
            children: [
              Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.white,
                  border: Border.all(
                    color: AppColors.mediumGreen,
                    width: 2.0,
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(3.0),
                  child: Center(
                    child: Image.asset(
                      AppImages.flashGradient,
                      height: flashSize,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
