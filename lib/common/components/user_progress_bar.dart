import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppResponsive,
        AppString,
        AppText,
        ProgressBarFlash,
        HomeResponsive;

class UserProgressBar extends StatelessWidget {
  final double percentage;
  final int xp;
  final int totalXp;
  final int balanceXp;

  const UserProgressBar(
      {super.key,
      required this.percentage,
      required this.xp,
      required this.totalXp,
      required this.balanceXp});

  @override
  Widget build(BuildContext context) {
    final balanceXpValue = totalXp != 0 ? balanceXp : 0;
    double percentageValue;
    if (totalXp == 0 && percentage == -1) {
      percentageValue = 0;
    } else if (totalXp == 0) {
      percentageValue = 100;
    } else {
      percentageValue = percentage;
    }
    final double profileCardProgressBarWidth =
        HomeResponsive().profileCardProgressBarWidth(context);
    return Padding(
      padding: AppResponsive.isMobile(context)
          ? const EdgeInsets.only(top: 16.0, left: 16.0, right: 16.0)
          : const EdgeInsets.all(16.0),
      child: Column(
        children: [
          ProgressBarFlash(
              progressBarWidth: profileCardProgressBarWidth,
              progressBarHeight: 25,
              percentage: percentageValue.toDouble(),
              progressColor: AppColors.mediumGreen,
              progressBackgroundColor: AppColors.lavanderLight,
              flashSize: 30),
          Padding(
            padding: AppResponsive.isMobile(context)
                ? const EdgeInsets.only(top: 16.0, left: 16.0, right: 16.0)
                : const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                RichText(
                  text: TextSpan(children: [
                    TextSpan(
                      text: '${AppString.xp} $xp',
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                    if (totalXp != 0)
                      TextSpan(
                        text: '/$totalXp',
                        style: AppText.title_14_7.copyWith(
                          color: AppColors.white.withOpacity(.38),
                        ),
                      ),
                  ]),
                ),
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: '$balanceXpValue ${AppString.xp}',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                      TextSpan(
                        text: AppString.toLevelUp,
                        style: AppText.title_14_7.copyWith(
                          color: AppColors.white.withOpacity(.38),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
