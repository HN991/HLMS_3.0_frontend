import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppImages;

class BadgeImage extends StatelessWidget {
  final double badgeProgress;
  final String badgeImage;
  final double badgeWidth;
  final bool? showBorder; // Optional parameter for showing the border

  const BadgeImage({
    Key? key,
    required this.badgeProgress,
    required this.badgeImage,
    required this.badgeWidth,
    this.showBorder,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(100.0),
          child: Image.asset(
            AppImages.defaultBadge,
            width: badgeWidth,
            fit: BoxFit.cover,
          ),
        ),
        if (badgeProgress == 100 && showBorder == true)
          ClipRRect(
            borderRadius: BorderRadius.circular(100.0),
            child: Container(
              width: badgeWidth,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: AppColors.white,
                  width: 2.0,
                ),
              ),
              child: Image.network(
                //network
                badgeImage,
                fit: BoxFit.cover,
              ),
            ),
          ),
        if (badgeProgress == 100 && showBorder != true)
          ClipRRect(
            borderRadius: BorderRadius.circular(100.0),
            child: Image.network(
              //network
              badgeImage,
              width: badgeWidth,
              fit: BoxFit.cover,
            ),
          ),
      ],
    );
  }
}
