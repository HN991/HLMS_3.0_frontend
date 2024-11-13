import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppImages;

class CountdownTimer extends StatelessWidget {
  final Duration duration;
  final int warningTime;
  final double timerHorizontalPadding;
  final double timerVerticalPadding;
  final String warningImageURL;
  final double warningImageSize;
  final TextStyle timerFontStyle;

  const CountdownTimer({
    super.key,
    required this.duration,
    required this.warningTime,
    required this.timerHorizontalPadding,
    required this.timerVerticalPadding,
    required this.warningImageSize,
    required this.timerFontStyle,
    required this.warningImageURL,
  });

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<Duration>(
      duration: duration,
      tween: Tween(begin: duration, end: Duration.zero),
      builder: (BuildContext context, Duration value, Widget? child) {
        final days = value.inDays;
        final hours = value.inHours.remainder(24);
        final minutes = value.inMinutes.remainder(60);
        final seconds = value.inSeconds.remainder(60);

        Color timerColor =
            value.inHours < warningTime ? AppColors.red : AppColors.black;
        Color timerBoaderColor = value.inHours < warningTime
            ? AppColors.red
            : AppColors.lavanderLight;
        return Padding(
          padding: const EdgeInsets.only(left: 5),
          child: _buildTimerWidget(
            timerColor,
            timerBoaderColor,
            days,
            hours,
            minutes,
            seconds,
            timerHorizontalPadding,
            timerVerticalPadding,
            warningImageURL,
            warningImageSize,
            timerFontStyle,
          ),
        );
      },
    );
  }

  Widget _buildTimerWidget(
    Color timerColor,
    Color timerBoaderColor,
    int days,
    int hours,
    int minutes,
    int seconds,
    double timerHorizontalPadding,
    double timerVerticalPadding,
    String warningImageURL,
    double warningImageSize,
    TextStyle timerFontStyle,
  ) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: timerHorizontalPadding,
        vertical: timerVerticalPadding,
      ),
      decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: timerBoaderColor)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          timerColor == AppColors.red
              ? Image.asset(
                  warningImageURL,
                  width: warningImageSize,
                  height: warningImageSize,
                )
              : Image.asset(
                  AppImages.clock,
                  width: warningImageSize,
                  height: warningImageSize,
                  color: AppColors.black,
                ),
          const SizedBox(width: 10),
          SizedBox(
            child: Text(
              '$days : $hours : $minutes : $seconds ',
              textAlign: TextAlign.center,
              style: timerFontStyle.copyWith(color: timerColor),
            ),
          ),
        ],
      ),
    );
  }
}
