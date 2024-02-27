import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart'
    show AppText, AppColors, AppString;

class UserRank extends StatelessWidget {
  const UserRank({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(5),
      margin: const EdgeInsets.symmetric(horizontal: 15),
      decoration: BoxDecoration(
        color: AppColors.white.withOpacity(0.1),
        borderRadius: const BorderRadius.horizontal(
          left: Radius.circular(25),
          right: Radius.circular(25),
        ),
      ),
      child: Text(
        '${AppString.rank}: Skilled',
        style: AppText.title_14_4.copyWith(color: AppColors.white),
      ),
    );
  }
}
