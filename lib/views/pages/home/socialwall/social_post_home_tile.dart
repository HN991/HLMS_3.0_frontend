import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppColors, SocialPostBody, SocialPostComment, SocialPostLike;

class SocialPostHomeTile extends StatelessWidget {
  final String userFullName;
  final String postDate;
  final String? activityType;
  final String? activityLink;
  final String userProfilePicURL;
  final String postCreatorProfilePicURL;
  final String postBody;
  final String? postBodyImage;
  final bool? isHome;

  const SocialPostHomeTile({
    super.key,
    required this.postDate,
    required this.userProfilePicURL,
    required this.postBody,
    this.postBodyImage,
    this.activityType,
    this.activityLink,
    required this.userFullName,
    required this.postCreatorProfilePicURL,
    this.isHome = true,
  });

  @override
  Widget build(BuildContext context) {
    final textController = TextEditingController();

    return Padding(
      padding: const EdgeInsets.only(top: 13),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 5),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SocialPostBody(
              postCreatorProfilePicURL: postCreatorProfilePicURL,
              userFullName: userFullName,
              postDate: postDate,
              postBody: postBody,
              activityLink: activityLink,
              activityType: activityType,
              postBodyImage: postBodyImage,
            ),
            SocialPostLike(
              likeCount: '5',
              commentCount: '3',
              isHome: isHome,
              replyUserCount: '2',
            ),
            const SizedBox(height: 20),
            SocialPostComment(
              userProfilePicURL: userProfilePicURL,
              textController: textController,
            ),
            const SizedBox(height: 23),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 8.0),
              child: Divider(color: AppColors.lightGrey),
            )
          ],
        ),
      ),
    );
  }
}
