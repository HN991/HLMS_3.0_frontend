import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppImages, AppString;

class SocialPostLike extends StatelessWidget {
  final String likeCount;
  final String commentCount;
  final bool? isHome;
  final String replyUserCount;

  const SocialPostLike({
    super.key,
    required this.likeCount,
    required this.commentCount,
    required this.isHome,
    required this.replyUserCount,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              children: [
                Row(
                  children: [
                    IconButton(
                      onPressed: () {},
                      icon: Image.asset(
                        AppImages.likeInactive,
                        width: 23,
                        height: 23,
                      ),
                      color: AppColors.transparent,
                    ),
                    const SizedBox(width: 15),
                    IconButton(
                      onPressed: () {},
                      icon: Image.asset(
                        AppImages.message,
                        width: 23,
                        height: 23,
                      ),
                      color: AppColors.transparent,
                    ),
                    const SizedBox(width: 8),
                  ],
                ),
              ],
            ),
            Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: Text(
                    '$likeCount ${AppString.likes}  . $commentCount ${AppString.comments}',
                  ),
                ),
              ],
            ),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            const SizedBox(width: 12.5),
            ...List.generate(
              5,
              (i) => Align(
                widthFactor: 0.55,
                child: CircleAvatar(
                  radius: 14,
                  backgroundColor: isHome == true
                      ? AppColors.white
                      : AppColors.antiflashWhite,
                  child: const CircleAvatar(
                    radius: 12,
                    backgroundColor: AppColors.jaggedIce,
                    // backgroundImage: NetworkImage(AppImages.femaleUserFive),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 7),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Text(
                  '${AppString.you} ${AppString.and} $replyUserCount ${AppString.others}'),
            ),
          ],
        )
      ],
    );
  }
}
