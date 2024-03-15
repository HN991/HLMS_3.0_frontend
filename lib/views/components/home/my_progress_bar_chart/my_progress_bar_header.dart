import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppString, AppText, TitleName;

class MyProgressBarHeader extends StatelessWidget {
  const MyProgressBarHeader({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        // color: const Color.fromRGBO(244, 246, 255, 1),
      ),
      child: const Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
              padding: EdgeInsets.all(16.0),
              child: TitleName(
                title: AppString.myProgress,
                fontStyle: AppText.title_24_7,
              )),
        ],
      ),
    );
  }
}
