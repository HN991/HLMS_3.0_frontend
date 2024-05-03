import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppImages,
        AppResponsive,
        AppString,
        AppText,
        CountdownTimer,
        UpcomingDeadlineTile;

class UpcomingDeadline extends StatelessWidget {
  final String deadlineName;
  final String deadlineDate;
  final Duration durationToEnd;
  final bool isPastDeadline;
  final bool isLastdeadline;

  const UpcomingDeadline({
    Key? key,
    required this.deadlineName,
    required this.deadlineDate,
    required this.durationToEnd,
    required this.isPastDeadline,
    required this.isLastdeadline,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        UpcomingDeadlineTile(
          deadlineName: deadlineName,
          deadlineDate: deadlineDate,
        ),
        SizedBox(
          height: AppResponsive.isDesktop(context) ? 60 : 100,
          child: ListTile(
            // title: Text(deadlineName),
            subtitle: AppResponsive.isMobile(context)
                ? // Check if mobile
                Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(AppString.timeRemaining),
                      //call common countdown timer
                      const SizedBox(
                        height: 20,
                      ),

                      SizedBox(
                        width: 250,
                        child: CountdownTimer(
                          duration: durationToEnd,
                          warningTime: 24,
                          timerFontStyle: AppText.title_20_9,
                          timerHorizontalPadding: 15,
                          timerVerticalPadding: 5,
                          warningImageURL: AppImages.fire,
                          warningImageSize: 24,
                        ),
                      ),
                    ],
                  )
                : // If not mobile, use Row
                Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(AppString.timeRemaining),
                      SizedBox(
                        width: 250,
                        child: CountdownTimer(
                          duration: durationToEnd,
                          warningTime: 24,
                          timerFontStyle: AppText.title_20_9,
                          timerHorizontalPadding: 15,
                          timerVerticalPadding: 5,
                          warningImageURL: AppImages.fire,
                          warningImageSize: 24,
                        ),
                      ),
                    ],
                  ),
            trailing: isPastDeadline
                ? const Icon(Icons.timer_off, color: AppColors.red)
                : null,
          ),
        ),
        if (!isLastdeadline)
          const Divider(
            thickness: 2,
            color: AppColors.grey,
          ),
      ],
    );
  }
}
