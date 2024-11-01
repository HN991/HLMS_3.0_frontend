import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppColors, SocialPostBody, SocialPostComment, SocialPostLike;

class SocialPostTile extends StatefulWidget {
  final String userFullName;
  final String postDate;
  final String? activityType;
  final String? activityLink;
  final String postId;
  final String userProfilePicURL;
  final String postCreatorProfilePicURL;
  final String postBody;
  final String? postBodyImage;
  final bool? isHome;

  const SocialPostTile({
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
    required this.postId,
  });

  @override
  State<SocialPostTile> createState() => _SocialPostTileState();
}

class _SocialPostTileState extends State<SocialPostTile> {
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
              postCreatorProfilePicURL: widget.postCreatorProfilePicURL,
              userFullName: widget.userFullName,
              postDate: widget.postDate,
              postBody: widget.postBody,
              activityLink: widget.activityLink,
              activityType: widget.activityType,
              postBodyImage: widget.postBodyImage,
            ),
            Column(
              children: [
                SocialPostLike(
                  likeCount: '78',
                  commentCount: '21',
                  isHome: widget.isHome,
                  replyUserCount: '23',
                ),
                const SizedBox(height: 20),
                SocialPostComment(
                  userProfilePicURL: widget.userProfilePicURL,
                  textController: textController,
                ),
              ],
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
