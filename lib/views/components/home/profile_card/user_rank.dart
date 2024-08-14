import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart'
    show AppText, AppColors, AppString;

class UserRank extends StatelessWidget {
  final String userRank;

  const UserRank({super.key, required this.userRank});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100,
      height: 27,
      padding: const EdgeInsets.only(left: 5, right: 5),
      margin: const EdgeInsets.symmetric(horizontal: 15),
      decoration: BoxDecoration(
        color: AppColors.white.withOpacity(0.1),
        borderRadius: const BorderRadius.horizontal(
          left: Radius.circular(25),
          right: Radius.circular(25),
        ),
      ),
      child: Center(
        child: FittedBox(
          child: Text(
            '${AppString.rank}: $userRank',
            style: AppText.title_14_1.copyWith(color: AppColors.white),
          ),
        ),
      ),
    );
  }
}
