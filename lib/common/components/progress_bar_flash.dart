import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show ProgressBar, RoundedFlash;

class ProgressBarFlash extends StatelessWidget {
  final double progressBarWidth;
  final double progressBarHeight;
  final double percentage;
  final Color progressColor;
  final Color progressBackgroundColor;
  final double flashSize;

  const ProgressBarFlash({
    Key? key,
    required this.progressBarWidth,
    required this.progressBarHeight,
    required this.percentage,
    required this.progressColor,
    required this.progressBackgroundColor,
    required this.flashSize,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: flashSize + 12,
      width: progressBarWidth + flashSize,
      child: Stack(
        children: [
          Positioned.fill(
            child: ProgressBar(
                progressBarWidth: progressBarWidth,
                progressBarHeight: progressBarHeight,
                percentage: percentage,
                progressColor: progressColor,
                progressBackgroundColor: progressBackgroundColor),
          ),
          RoundedFlash(
              flashSize: flashSize,
              percentage: percentage,
              progressBarWidth: progressBarWidth)
        ],
      ),
    );
  }
}
