import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppImages, AppResponsive, AppString, CountdownTimer;

class ContinueAndCoundownTimer extends StatelessWidget {
  final void Function() onTapped;
  final Duration? durationToEnd;
  final TextStyle? continueAndCoundownTimerTextStyle;
  final TextStyle? continueTextStyle;
  final TextStyle? timerFontStyle;

  const ContinueAndCoundownTimer({
    super.key,
    required this.durationToEnd,
    required this.onTapped,
    this.continueAndCoundownTimerTextStyle,
    this.continueTextStyle,
    this.timerFontStyle,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 15, top: 15, bottom: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          if (durationToEnd != null)
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [_buildCountdownTimer(durationToEnd!)],
            ),
          Container(
            // width: 150,
            margin: EdgeInsets.only(
                top: AppResponsive.isMobile(context) ? 0 : 5, left: 5),
            padding: const EdgeInsets.symmetric(
              horizontal: 5,
              vertical: 5,
            ),
            decoration: BoxDecoration(
              color: AppColors.blue,
              borderRadius: BorderRadius.circular(30),
            ),
            child: Center(
              child: InkWell(
                onTap: onTapped,
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppResponsive.isMobile(context) ? 10.0 : 20,
                  ),
                  child: Row(
                    // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Icon(
                        Icons.play_arrow_rounded,
                        color: AppColors.white,
                      ),
                      const SizedBox(
                        width: 3,
                      ),
                      Text(
                        AppString.continues,
                        style: continueTextStyle,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCountdownTimer(Duration durationToEnd) {
    if (durationToEnd.inSeconds >= 0) {
      return Padding(
        padding: const EdgeInsets.only(left: 10, bottom: 5),
        child: CountdownTimer(
          duration: durationToEnd,
          warningTime: 24,
          timerFontStyle: timerFontStyle!,
          timerHorizontalPadding: 5,
          timerVerticalPadding: 4,
          warningImageURL: AppImages.fire,
          warningImageSize: 24,
        ),
      );
    } else {
      return Padding(
        padding: const EdgeInsets.only(left: 10),
        child: Text(
          '${AppString.timeRemaining} : N/A',
          style: continueAndCoundownTimerTextStyle,
          // style: TextStyle(color: AppColors.black),
        ),
      );
    }
  }
}
