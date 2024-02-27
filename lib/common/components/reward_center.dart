import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart' show AppColors;

class RewardCenter extends StatelessWidget {
  const RewardCenter({super.key});

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton(
      offset: const Offset(0, 35),
      itemBuilder: (context) {
        return [
          const PopupMenuItem(
            value: 0,
            child: Text('1st reward'),
          ),
        ];
      },
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Container(
          height: 24,
          width: 24,
          decoration: const BoxDecoration(
            gradient: AppColors.linearGradient2,
          ),
          child: const Icon(
            Icons.star_rate_rounded,
            color: AppColors.white,
            size: 16,
          ),
        ),
      ),
    );
  }
}
