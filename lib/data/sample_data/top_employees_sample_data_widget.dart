import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppImages, TopRunnerUps, TopWinner;

Widget topEmployeesSampleDataWidget(String positionLevel) {
  String fullName = '';
  int xpValue = 0;

  switch (positionLevel) {
    case '1':
      fullName = 'Amelia Robertson';
      xpValue = 1000;
      return TopWinner(
          winnerProfileImage: AppImages.femaleUserOne,
          fullName: fullName,
          positionLevel: positionLevel,
          xpValue: xpValue);
    case '2':
      fullName = 'Charlotte Carter';
      xpValue = 835;
      return TopRunnerUps(
          runnerUpsProfileImage: AppImages.femaleUserTwo,
          fullName: fullName,
          positionLevel: positionLevel,
          xpValue: xpValue);
    case '3':
      fullName = 'Sahil Sood';
      xpValue = 798;
      return TopRunnerUps(
          runnerUpsProfileImage: AppImages.maleUserOne,
          fullName: fullName,
          positionLevel: positionLevel,
          xpValue: xpValue);

    // Default values if positionLevel doesn't match any case
    default:
      fullName = 'User Name';
      xpValue = 0;
      return Container();
  }
}
