import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppText, AppString;

class BadgeHeader extends StatelessWidget {
  const BadgeHeader({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(AppString.earnedBadges,
            style: AppText.title_24_7.copyWith(color: AppColors.white)),
        // Text(AppString.viewAll,
        //     style: AppText.title_16_5.copyWith(color: AppColors.white))
      ],
    );
  }
}
