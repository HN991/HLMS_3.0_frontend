import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppImages, Avatar;

class WinnerCircle extends StatelessWidget {
  final String winnerProfileImage;
  final double winnerImageSize;

  const WinnerCircle({
    super.key,
    required this.winnerProfileImage,
    required this.winnerImageSize,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Positioned(
          top: 0.0,
          left: 70.0,
          child: Image.asset(
            AppImages.crown,
            height: 50.0,
            width: 50.0,
          ),
        ),

        // Outer circle
        Padding(
          padding: const EdgeInsets.only(top: 29.0),
          child: Container(
            height: 114.0,
            width: 114.0,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                width: 2,
                style: BorderStyle.solid,
                color: AppColors.transparent,
              ),
              gradient: AppColors.linearGradient2,
            ),
          ),
        ),

        // Inner circle
        Padding(
          padding: const EdgeInsets.only(top: 29.0),
          child: Avatar(
            imgUrl: winnerProfileImage,
            size: winnerImageSize,
            bgColor: AppColors.linearGradient2,
            showBorder: true,
          ),
        )
      ],
    );
  }
}
