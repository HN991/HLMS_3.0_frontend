import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppColors, SocialPostAddComment, SocialPostBody, SocialPostLike;

class SocialPostHomeTile extends StatelessWidget {
  final String userFullName;
  final String postDate;
  final String? activityType;
  final String? activityLink;
  final String userProfilePicURL;
  final String postCreatorProfilePicURL;
  final String postBody;
  final String? postBodyImage;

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
            const SocialPostLike(
              likeCount: '5',
              commentCount: '3',
              replyUserCount: '2',
              userLiked: false,
            ),
            const SizedBox(height: 20),
            SocialPostAddComment(
              userProfilePicURL: userProfilePicURL,
              textController: textController,
              onPressedAddComment: () {},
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
