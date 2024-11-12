import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppImages, AppString, AppText;

class SocialPostNoComment extends StatelessWidget {
  const SocialPostNoComment({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Image.asset(
            AppImages.messageBox,
            width: 30,
            height: 30,
          ),
          Text(
            AppString.noCommentsYet,
            style: AppText.title_14_6.copyWith(
              color: AppColors.metallicSilver,
            ),
          ),
          Text(
            AppString.beTheFirstToComment,
            style: AppText.title_11_3.copyWith(
              color: AppColors.metallicSilver,
            ),
          ),
        ],
      ),
    );
  }
}
