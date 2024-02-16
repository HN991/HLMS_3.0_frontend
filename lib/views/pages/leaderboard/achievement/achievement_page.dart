import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppString, AppText, TitleName;

class AchievementPage extends StatelessWidget {
  const AchievementPage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 500.0,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: const BorderRadius.all(
          Radius.circular(10.0),
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withOpacity(0.04),
            spreadRadius: 0,
            blurRadius: 3,
            offset: const Offset(0, 0),
          ),
        ],
      ),
      child: const Padding(
        padding: EdgeInsets.fromLTRB(20.0, 20.0, 3.0, 28.0),
        child: Align(
          alignment: Alignment.topLeft,
          child: Column(children: [
            Row(
              children: [
                TitleName(
                  title: AppString.achievements,
                  fontStyle: AppText.title_24_7,
                ),
              ],
            ),
            Expanded(
              child: Padding(
                padding: EdgeInsets.only(top: 15.0),
              ),
            ),
          ]),
        ),
      ),
    );
  }
}
