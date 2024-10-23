import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppCustomResponsive,
        AppFonts,
        AppNumberFormats,
        AppResponsive,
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

    bool isMobileTab = AppResponsive.isMobile(context) ||
        AppCustomResponsive.isTabletSmall(context);

    return SizedBox(
      width: !isMobileTab ? 153.0 : 100.0,
      height: !isMobileTab ? 235.0 : 185.0,
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.only(top: !isMobileTab ? 28.0 : 20.0),
            child: UserAvatarLevel(
              profilePicUrl: profilePicUrl,
              profilePicSize: !isMobileTab ? 122.0 : 90.0,
              userLevelSides: 6,
              userLevel: userLevel,
              userLevelsize: !isMobileTab ? 40 : 30,
              userLevelFontSize: !isMobileTab
                  ? AppText.title_18_7.copyWith(
                      color: AppColors.white,
                    )
                  : AppText.title_14_7.copyWith(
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
              fontStyle: !isMobileTab ? AppText.title_14_7 : AppText.title_11_7,
              enableGesture: true,
            ),
          ),
          ProgressBarFlash(
              progressBarWidth: !isMobileTab ? 150.0 : 100.0,
              progressBarHeight: !isMobileTab ? 13.0 : 10.0,
              percentage: percentageValue,
              progressColor: AppColors.mediumGreen,
              progressBackgroundColor: AppColors.lavanderLight,
              flashSize: !isMobileTab ? 18.0 : 15.0),
          Padding(
            padding: const EdgeInsets.only(top: 1.0),
            child: RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: AppString.xp,
                    style: !isMobileTab
                        ? AppText.title_14_7.copyWith(
                            color: AppColors.spaceCadet,
                            fontFamily: AppFonts.satoshiFontFamily,
                          )
                        : AppText.title_11_7.copyWith(
                            color: AppColors.spaceCadet,
                            fontFamily: AppFonts.satoshiFontFamily,
                          ),
                  ),
                  TextSpan(
                    text: ' ${AppNumberFormats.numberFormatMBTQ(firstXpValue)}',
                    style: !isMobileTab
                        ? AppText.title_14_7.copyWith(
                            color: AppColors.spaceCadet,
                            fontFamily: AppFonts.satoshiFontFamily,
                          )
                        : AppText.title_11_7.copyWith(
                            color: AppColors.spaceCadet,
                            fontFamily: AppFonts.satoshiFontFamily,
                          ),
                  ),
                  if (secondXpValue != 0)
                    TextSpan(
                      text:
                          '/${AppNumberFormats.numberFormatMBTQ(secondXpValue)}',
                      style: !isMobileTab
                          ? AppText.title_14_4.copyWith(
                              color: AppColors.metallicSilver,
                              fontFamily: AppFonts.satoshiFontFamily,
                            )
                          : AppText.title_11_7.copyWith(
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
