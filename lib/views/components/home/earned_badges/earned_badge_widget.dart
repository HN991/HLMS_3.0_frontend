import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppText, BadgeData;

class BadgeWidget extends StatelessWidget {
  final BadgeData badgeData;

  const BadgeWidget({
    Key? key,
    required this.badgeData,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100,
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
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(100),
                border: Border.all(
                  color: AppColors.white,
                  width: 2,
                ),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(100),
                child: Image.asset(
                  badgeData.imageUrl,
                  height: 80,
                  width: 80,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 3),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    badgeData.title,
                    style: AppText.title_16_6.copyWith(color: AppColors.white),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    badgeData.subtitle,
                    style: const TextStyle(fontSize: 14, color: AppColors.grey),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
