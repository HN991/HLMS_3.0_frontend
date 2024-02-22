import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppCustomResponsive,
        AppImages,
        AppString,
        AppText,
        MeasureUpOpponent,
        MeasureUpUser,
        TitleName,
        Vs;

class MeasureUpPageOne extends StatelessWidget {
  const MeasureUpPageOne({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        bottom: 8.0,
      ),
      child: Column(
        children: [
          // Compare section
          Container(
            height: !AppCustomResponsive.isTabletSmall(context) ? 330.0 : 522.0,
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(10.0),
                topRight: Radius.circular(10.0),
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.black.withOpacity(0.04),
                  spreadRadius: 0,
                  blurRadius: 3,
                  offset: const Offset(0, -1),
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20.0, 18.0, 3.0, 15.0),
              child: Align(
                alignment: Alignment.topLeft,
                child: Column(children: [
                  const Row(
                    children: [
                      TitleName(
                        title: AppString.measureUp,
                        fontStyle: AppText.title_24_7,
                      ),
                    ],
                  ),
                  if (!AppCustomResponsive.isTabletSmall(context))
                    const Padding(
                      padding: EdgeInsets.only(
                        top: 25.0,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          MeasureUpUser(
                              profilePicUrl: AppImages.defaultFemaleUser,
                              userLevel: '7',
                              userFullName: 'Sabrina Holmes',
                              firstXpValue: 768,
                              secondXpValue: 1000,
                              percentage: 76),
                          Vs(),
                          MeasureUpOpponent(),
                        ],
                      ),
                    ),
                  if (AppCustomResponsive.isTabletSmall(context))
                    const Column(
                      children: [
                        MeasureUpUser(
                            profilePicUrl: AppImages.defaultFemaleUser,
                            userLevel: '7',
                            userFullName: 'Sabrina Holmes',
                            firstXpValue: 768,
                            secondXpValue: 1000,
                            percentage: 76),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Padding(
                              padding: EdgeInsets.only(top: 18.0),
                              child: Vs(),
                            ),
                            MeasureUpOpponent(),
                          ],
                        ),
                      ],
                    ),
                ]),
              ),
            ),
          ),

          // Select opponent section
          Container(
            height: 70.0,
            decoration: BoxDecoration(
              color: AppColors.white,
              boxShadow: [
                BoxShadow(
                  color: AppColors.black.withOpacity(0.04),
                  spreadRadius: 0,
                  blurRadius: 3,
                  offset: const Offset(0, 1),
                ),
              ],
            ),
            child: const Padding(
              padding: EdgeInsets.fromLTRB(20.0, 12.0, 3.0, 28.0),
              child: Align(
                alignment: Alignment.topLeft,
                child: TitleName(
                  title: AppString.selectOpponent,
                  fontStyle: AppText.title_24_7,
                ),
              ),
            ),
          ),

          // User list
          Container(
            height: 330.0,
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(10.0),
                bottomRight: Radius.circular(10.0),
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.black.withOpacity(0.04),
                  spreadRadius: 0,
                  blurRadius: 3,
                  offset: const Offset(0, 1),
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.only(
                right: 23.0,
                bottom: 15.0,
              ),
              child: Container(),
            ),
          ),
        ],
      ),
    );
  }
}
