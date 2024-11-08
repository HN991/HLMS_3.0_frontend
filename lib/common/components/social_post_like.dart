import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppCustomResponsive,
        AppImages,
        AppResponsive,
        AppString,
        AppText;

class SocialPostLike extends StatelessWidget {
  final String likeCount;
  final String commentCount;
  final String replyUserCount;
  final bool userLiked;
  final void Function()? onPressedLike;
  final void Function()? onPressedUnLike;
  final void Function()? onPressedComment;

  const SocialPostLike({
    super.key,
    required this.likeCount,
    required this.commentCount,
    required this.replyUserCount,
    required this.userLiked,
    this.onPressedLike,
    this.onPressedUnLike,
    this.onPressedComment,
  });

  @override
  Widget build(BuildContext context) {
    bool isMobileTab = AppResponsive.isMobile(context) ||
        AppCustomResponsive.isTabletSmall(context);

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
                      onPressed:
                          userLiked == true ? onPressedUnLike : onPressedLike,
                      icon: Image.asset(
                        userLiked == true
                            ? AppImages.likeActive
                            : AppImages.likeInactive,
                        width: 23,
                        height: 23,
                      ),
                      color: AppColors.transparent,
                      hoverColor: userLiked == true
                          ? AppColors.lightGrey
                          : AppColors.jaggedIce,
                      splashRadius: 0.5,
                    ),
                    if (!isMobileTab)
                      Text(AppString.like,
                          style: AppText.title_14_7.copyWith(
                              color: userLiked == true
                                  ? AppColors.tealishBlue
                                  : AppColors.darkGrey)),
                    const SizedBox(width: 15),
                    IconButton(
                      onPressed: onPressedComment,
                      icon: Image.asset(
                        AppImages.message,
                        width: 23,
                        height: 23,
                      ),
                      color: AppColors.transparent,
                      hoverColor: AppColors.lightGrey,
                      splashRadius: 0.5,
                    ),
                    if (!isMobileTab)
                      Text(AppString.comment,
                          style: AppText.title_14_7
                              .copyWith(color: AppColors.darkGrey)),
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
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Text(userLiked == true
                  ? '${AppString.you} ${AppString.and} $replyUserCount ${AppString.others}'
                  : '$replyUserCount ${AppString.others}'),
            ),
          ],
        )
      ],
    );
  }
}
