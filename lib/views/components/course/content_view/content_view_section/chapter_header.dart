import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppResponsive, AppString, AppText;

class ChapterHeader extends StatelessWidget {
  final double bottomMargin;

  const ChapterHeader({
    super.key,
    required this.bottomMargin,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.white,
      width: AppResponsive.isTablet(context)
          ? MediaQuery.of(context).size.width * 0.7
          : MediaQuery.of(context).size.width * 0.9,
      margin: EdgeInsets.only(bottom: bottomMargin),
      child: Padding(
        padding: const EdgeInsets.only(left: 17.0, top: 15.0, bottom: 15.0),
        child: Text(
          AppString.chapters,
          style: AppText.title_14_7.copyWith(color: AppColors.blue),
        ),
      ),
    );
  }
}
