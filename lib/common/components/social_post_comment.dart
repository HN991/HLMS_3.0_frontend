import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppImages, AppString, Avatar, DefaultTextField;

class SocialPostComment extends StatelessWidget {
  const SocialPostComment({
    super.key,
    required this.userProfilePicURL,
    required this.textController,
  });

  final String userProfilePicURL;
  final TextEditingController textController;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Row(
        children: [
          Avatar(
            imgUrl: userProfilePicURL,
            size: 50,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: DefaultTextField(
              fieldName: AppString.writeAComment,
              textEditingController: textController,
              padding: 0,
            ),
          ),
          const SizedBox(width: 12),
          IconButton(
            icon: Image.asset(
              AppImages.share,
              width: 40,
              height: 40,
            ),
            color: AppColors.transparent,
            padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 0),
            onPressed: () {
              // Handle the send action
            },
          ),
        ],
      ),
    );
  }
}
