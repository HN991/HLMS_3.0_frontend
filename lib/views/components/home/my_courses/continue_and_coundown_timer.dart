import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppImages, AppString, AppText, CountdownTimer;

class ContinueAndCoundownTimer extends StatelessWidget {
  const ContinueAndCoundownTimer({
    super.key,
    required this.durationToEnd,
  });

  final Duration durationToEnd;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [_buildCountdownTimer(durationToEnd)],
          ),
          Container(
            margin: const EdgeInsets.only(top: 15),
            padding: const EdgeInsets.symmetric(
              horizontal: 5,
              vertical: 5,
            ),
            decoration: BoxDecoration(
                color: AppColors.blue, borderRadius: BorderRadius.circular(30)),
            child: Center(
              child: InkWell(
                onTap: () => {
                  // Navigator.push(
                  //   context,
                  //   MaterialPageRoute(builder: (context) => ContentPageLayout()),
                  // )
                },
                child: const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Icon(
                        Icons.play_arrow_rounded,
                        color: AppColors.white,
                      ),
                      SizedBox(
                        width: 10,
                      ),
                      Text(
                        AppString.continues,
                        style: TextStyle(color: AppColors.white),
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
          timerFontStyle: AppText.title_16_7,
          timerHorizontalPadding: 15,
          timerVerticalPadding: 4,
          warningImageURL: AppImages.fire,
          warningImageSize: 24,
        ),
      );
    } else {
      return const Padding(
        padding: EdgeInsets.only(left: 25),
        child: Text(
          '${AppString.timeRemaining} : N/A',
          style: TextStyle(color: AppColors.black),
        ),
      );
    }
  }
}
