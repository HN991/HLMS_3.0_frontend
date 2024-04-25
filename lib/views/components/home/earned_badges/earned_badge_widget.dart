import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppColors, BadgeDetails, BadgeImage;

class EarnedBadgeWidget extends StatelessWidget {
  final String badgeImage;
  final String title;
  final String subtitle;

  const EarnedBadgeWidget(
      {super.key,
      required this.badgeImage,
      required this.title,
      required this.subtitle});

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
              badgeImage: badgeImage,
              badgeProgress: 100,
              badgeWidth: 100,
              showBorder: true,
            ),
            BadgeDetails(
              enableGesture: true,
              badgeDetailsTopPadding: 10,
              badgeTitle: title,
              badgeSubTitle: subtitle,
              badgeSubTitleColor: AppColors.white.withOpacity(.71),
              badgeTitleColor: AppColors.white,
            ),
          ],
        ),
      ),
    );
  }
}
