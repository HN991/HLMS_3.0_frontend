import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart'
    show AppResponsive, AppText, AppColors;

class UserFullName extends StatelessWidget {
  final String userFullName;
  const UserFullName({super.key, required this.userFullName});

  @override
  Widget build(BuildContext context) {
    return Text(
      userFullName,
      style: AppResponsive.isMobile(context)
          ? AppText.title_20_9.copyWith(color: AppColors.white)
          : AppText.title_30_7.copyWith(color: AppColors.white),
    );
  }
}
