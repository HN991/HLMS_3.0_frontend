import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppImages, AppText, TimeRemaining;

class QuizTimer extends StatelessWidget {
  final int endtime;

  const QuizTimer({
    super.key,
    required this.endtime,
  });

  @override
  Widget build(BuildContext context) {
    final DateTime endTimeDateTime =
        DateTime.fromMillisecondsSinceEpoch(endtime * 1000);
    final Duration duration = endTimeDateTime.difference(DateTime.now());
    final Duration dangerDuration =
        Duration(seconds: (duration.inSeconds * 0.5).toInt());

    return Row(
      children: [
        Image.asset(
          AppImages.alarm,
        ),
        const SizedBox(width: 13.0),
        TimeRemaining(
          duration: duration,
          style: AppText.title_16_6.copyWith(color: AppColors.spaceCadet),
          dangerDuration: dangerDuration,
          dangerStyle: AppText.title_16_6.copyWith(color: AppColors.pink),
          onTimeOver: () {
            // print("TIME OVER"); // Remove later
          },
        ),
      ],
    );
  }
}
