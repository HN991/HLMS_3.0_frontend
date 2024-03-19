import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart' show AppColors;

class CountdownTimer extends StatelessWidget {
  final Duration duration;
  final int warningTime;
  final double timerHorizontalPadding;
  final double timerVerticalPadding;
  final String warningImageURL;
  final double warningImageSize;
  final TextStyle timerFontStyle;

  const CountdownTimer({
    Key? key,
    required this.duration,
    required this.warningTime,
    required this.timerHorizontalPadding,
    required this.timerVerticalPadding,
    required this.warningImageSize,
    required this.timerFontStyle,
    required this.warningImageURL,
  }) : super(key: key);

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

        return Padding(
          padding: const EdgeInsets.only(left: 5),
          child: _buildTimerWidget(
            timerColor,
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
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          timerColor == AppColors.red
              ? Image.asset(
                  warningImageURL,
                  width: warningImageSize,
                  height: warningImageSize,
                )
              : Icon(
                  Icons.alarm,
                  color: timerColor,
                ),
          const SizedBox(width: 10),
          Text(
            '$days : $hours : $minutes : $seconds ',
            textAlign: TextAlign.center,
            style: timerFontStyle.copyWith(color: timerColor),
          ),
        ],
      ),
    );
  }
}
