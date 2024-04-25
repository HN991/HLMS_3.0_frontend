import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppResponsive, AppColors, AppText;

class ContentViewHeader extends StatelessWidget {
  final String activityName;
  const ContentViewHeader({super.key, required this.activityName});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: AppResponsive.isDesktop(context)
          ? const EdgeInsets.only(bottom: 10)
          : const EdgeInsets.all(0),
      color: AppColors.white,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        mainAxisSize: MainAxisSize.min,
        children: [
          //header
          Expanded(
            child: Text(activityName, style: AppText.title_30_7),
          ),
          //toggle buttons
        ],
      ),
    );
  }
}
