import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppString, AppText, Avatar;

class SocialPostTile extends StatelessWidget {
  final String userFirstName;
  final String userLastName;
  final String postDate;
  final String hoursAgo;
  final String likeCount;
  final String commentCount;
  final String replyUserCount;
  final String userProfilePicURL;
  final String postBody;
  final String? postBodyImage; // Nullable

  const SocialPostTile({
    super.key,
    required this.userFirstName,
    required this.userLastName,
    required this.postDate,
    required this.hoursAgo,
    required this.likeCount,
    required this.commentCount,
    required this.replyUserCount,
    required this.userProfilePicURL,
    required this.postBody,
    this.postBodyImage, // Nullable
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 20),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 5),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Avatar(
                  imgUrl: userProfilePicURL,
                  size: 48,
                ),
                const SizedBox(width: 8),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('$userFirstName $userLastName',
                        style: AppText.title_20_7),
                    Text(
                      '$postDate • $hoursAgo ${AppString.hoursAgo}',
                      style: AppText.title_12_3.copyWith(
                        color: AppColors.frenchGrey,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 20),
            Text(
              postBody,
              style: AppText.title_18_4,
            ),
            if (postBodyImage != null && postBodyImage!.isNotEmpty) ...[
              const SizedBox(height: 20),
              Image.network(postBodyImage!),
            ],
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  children: [
                    Row(
                      children: [
                        IconButton(
                          onPressed: () {},
                          icon: const Icon(Icons.thumb_up_outlined),
                          color: AppColors.stormGrey,
                        ),
                        const SizedBox(width: 16),
                        const Icon(
                          Icons.chat_bubble_outline_outlined,
                          color: AppColors.stormGrey,
                        ),
                        const SizedBox(width: 8),
                      ],
                    ),
                  ],
                ),
                Column(
                  children: [
                    Text(
                      '$likeCount ${AppString.likes}. $commentCount ${AppString.comments}',
                      style: AppText.title_14_1.copyWith(
                        color: AppColors.frenchGrey,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 20),
            Text('$replyUserCount ${AppString.othersReplied}'),
            const SizedBox(height: 20),
            Row(
              children: [
                Avatar(
                  imgUrl: userProfilePicURL,
                  size: 48,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: '${AppString.writeAComment}....',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: const BorderSide(
                          color: AppColors.lightGrey,
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: const BorderSide(
                          color: AppColors.lightGrey,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: const BorderSide(
                          color: AppColors.lightGrey,
                          width: 2.0,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  color: AppColors.blue,
                  icon: const Icon(Icons.send),
                  onPressed: () {
                    // Handle the send action
                  },
                ),
              ],
            ),
            const SizedBox(height: 20),
            const Divider(color: AppColors.lightGrey)
          ],
        ),
      ),
    );
  }
}
