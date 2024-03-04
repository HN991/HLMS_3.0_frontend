import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppText, TitleName, AppString;

class MyCurrentModuleTitle extends StatelessWidget {
  const MyCurrentModuleTitle({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return const Align(
      alignment: Alignment.topLeft,
      child: TitleName(
        title: AppString.myCurrentModule,
        fontStyle: AppText.title_24_7,
      ),
    );
  }
}
