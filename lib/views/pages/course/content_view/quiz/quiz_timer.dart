import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppImages, AppResponsive, AppText, TimeRemaining;

class QuizTimer extends StatelessWidget {
  final int endtime;
  final VoidCallback onTimeOver;

  const QuizTimer({
    super.key,
    required this.endtime,
    required this.onTimeOver,
  });

  @override
  Widget build(BuildContext context) {
    final DateTime endTimeDateTime =
        DateTime.fromMillisecondsSinceEpoch(endtime * 1000);
    final Duration duration = endTimeDateTime.difference(DateTime.now());
    const Duration dangerDuration = Duration(minutes: 15);

    return Row(
      children: [
        Image.asset(
          AppImages.alarm,
        ),
        SizedBox(width: AppResponsive.isDesktop(context) ? 13.0 : 5.0),
        TimeRemaining(
          duration: duration,
          style: AppResponsive.isDesktop(context)
              ? AppText.title_16_6.copyWith(color: AppColors.spaceCadet)
              : AppText.title_12_5.copyWith(color: AppColors.spaceCadet),
          dangerDuration: dangerDuration,
          dangerStyle: AppResponsive.isDesktop(context)
              ? AppText.title_16_6.copyWith(color: AppColors.pink)
              : AppText.title_12_5.copyWith(color: AppColors.pink),
          onTimeOver: onTimeOver,
        ),
      ],
    );
  }
}
