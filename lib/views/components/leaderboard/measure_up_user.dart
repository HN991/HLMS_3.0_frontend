import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppFonts,
        AppNumberFormats,
        AppString,
        AppText,
        ProgressBarFlash,
        UserAvatarLevel,
        UserFullName;

class MeasureUpUser extends StatelessWidget {
  final String profilePicUrl;
  final String userLevel;
  final String userFullName;
  final int firstXpValue;
  final int secondXpValue;
  final double percentage;

  const MeasureUpUser({
    super.key,
    required this.profilePicUrl,
    required this.userLevel,
    required this.userFullName,
    required this.firstXpValue,
    required this.secondXpValue,
    required this.percentage,
  });

  @override
  Widget build(BuildContext context) {
    double percentageValue;
    if (secondXpValue == 0 && percentage == -1) {
      percentageValue = 0;
    } else if (secondXpValue == 0) {
      percentageValue = 100;
    } else {
      percentageValue = percentage;
    }

    return SizedBox(
      width: 175.0,
      height: 235.0,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 28.0),
            child: UserAvatarLevel(
              profilePicUrl: profilePicUrl,
              profilePicSize: 122.0,
              userLevelSides: 6,
              userLevel: userLevel,
              userLevelsize: 40,
              userLevelFontSize: AppText.title_18_7.copyWith(
                color: AppColors.white,
              ),
              profilePicBgColor: AppColors.twilightBlue,
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 13.0),
            child: UserFullName(
              userFullName: userFullName,
              fullNameColor: AppColors.spaceCadet,
              fontStyle: AppText.title_14_7,
              enableGesture: true,
            ),
          ),
          ProgressBarFlash(
              progressBarWidth: 150.0,
              progressBarHeight: 13.0,
              percentage: percentageValue,
              progressColor: AppColors.mediumGreen,
              progressBackgroundColor: AppColors.lavanderLight,
              flashSize: 18.0),
          Padding(
            padding: const EdgeInsets.only(top: 1.0),
            child: RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: AppString.xp,
                    style: AppText.title_14_7.copyWith(
                      color: AppColors.spaceCadet,
                      fontFamily: AppFonts
                          .satoshiFontFamily, // Defaul Font family is not working in here
                    ),
                  ),
                  TextSpan(
                    text: ' ${AppNumberFormats.numberFormatMBTQ(firstXpValue)}',
                    style: AppText.title_14_7.copyWith(
                      color: AppColors.spaceCadet,
                      fontFamily: AppFonts.satoshiFontFamily,
                    ),
                  ),
                  if (secondXpValue != 0)
                    TextSpan(
                      text:
                          '/${AppNumberFormats.numberFormatMBTQ(secondXpValue)}',
                      style: AppText.title_14_4.copyWith(
                        color: AppColors.metallicSilver,
                        fontFamily: AppFonts.satoshiFontFamily,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
