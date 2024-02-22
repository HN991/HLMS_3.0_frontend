import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppColors, BadgeData, BadgeDetails, BadgeImage;

class EarnedBadgeWidget extends StatelessWidget {
  final BadgeData badgeData;

  const EarnedBadgeWidget({
    Key? key,
    required this.badgeData,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 130,
      color: AppColors.transparent,
      margin: const EdgeInsets.all(8),
      child: Card(
        borderOnForeground: false,
        elevation: 0,
        color: AppColors.transparent,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            BadgeImage(
              badgeImage: badgeData.imageUrl,
              badgeProgress: 100,
              badgeWidth: 100,
              showBorder: true,
            ),
            BadgeDetails(
              badgeDetailsTopPadding: 10,
              badgeSubTitle: badgeData.title,
              badgeTitle: badgeData.subtitle,
              badgeSubTitleColor: AppColors.white.withOpacity(.71),
              badgeTitleColor: AppColors.white,
            ),
          ],
        ),
      ),
    );
  }
}
