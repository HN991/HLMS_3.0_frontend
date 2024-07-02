import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppResponsive, AppColors, AppText, AppString;

class ContentModuleName extends StatelessWidget {
  final int moduleId;
  final String moduleName;
  const ContentModuleName({
    super.key,
    required this.moduleId,
    required this.moduleName,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '${AppString.module}: $moduleId',
          style: AppText.title_14_4.copyWith(color: AppColors.black),
        ),
        Text(
          moduleName,
          style: AppResponsive.isDesktop(context)
              ? AppText.title_16_4.copyWith(color: AppColors.black)
              : AppText.title_14_4.copyWith(color: AppColors.black),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}
