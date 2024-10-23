import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppColors, LinearPercentIndicator;

class ProgressBar extends StatelessWidget {
  final double progressBarWidth;
  final double progressBarHeight;
  final double? horizontalPadding;
  final double percentage;
  final Color progressColor;
  final Color progressBackgroundColor;
  final bool? showPercentValue;
  final TextStyle? percentFontStyle;

  const ProgressBar({
    super.key,
    required this.progressBarWidth,
    required this.progressBarHeight,
    required this.percentage,
    required this.progressColor,
    required this.progressBackgroundColor,
    this.showPercentValue,
    this.percentFontStyle,
    this.horizontalPadding,
  });

  @override
  Widget build(BuildContext context) {
    return LinearPercentIndicator(
      animation: true,
      width: progressBarWidth,
      lineHeight: progressBarHeight,
      animationDuration: 2500,
      percent: percentage / 100,
      center: showPercentValue != null && showPercentValue != false
          ? Text(
              "$percentage%",
              style: percentFontStyle?.copyWith(
                fontSize: percentFontStyle?.fontSize,
                fontWeight: percentFontStyle?.fontWeight,
                color: AppColors.spaceCadet,
              ),
            )
          : null,
      barRadius: const Radius.elliptical(20, 20),
      progressColor: progressColor,
      backgroundColor: progressBackgroundColor,
      padding: EdgeInsets.symmetric(horizontal: horizontalPadding ?? 10.0),
    );
  }
}
