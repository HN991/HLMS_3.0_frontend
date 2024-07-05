import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show TopRunnerUps, TopWinner;

Widget topEmployeesSampleDataWidget(String positionLevel) {
  String fullName = '';
  int xpValue = 0;

  switch (positionLevel) {
    case '1':
      fullName = 'Amelia Robertson';
      xpValue = 1000;
      return TopWinner(
          winnerProfileImage:
              'https://i.postimg.cc/m2pQLBQq/female-user-01.png',
          fullName: fullName,
          positionLevel: positionLevel,
          xpValue: xpValue);
    case '2':
      fullName = 'Charlotte Carter';
      xpValue = 835;
      return TopRunnerUps(
          runnerUpsProfileImage:
              'https://i.postimg.cc/ZY793jCv/female-user-02.png',
          fullName: fullName,
          positionLevel: positionLevel,
          xpValue: xpValue);
    case '3':
      fullName = 'Sahil Sood';
      xpValue = 798;
      return TopRunnerUps(
          runnerUpsProfileImage:
              'https://i.postimg.cc/d1Sq7H4q/male-user-01.png',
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
