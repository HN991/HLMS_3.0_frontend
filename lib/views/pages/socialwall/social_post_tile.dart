import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppString, AppText, SocialPost;

class SocialPostTile extends StatelessWidget {
  final SocialPost socialPost;

  const SocialPostTile({super.key, required this.socialPost});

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
                ClipRRect(
                  borderRadius: BorderRadius.circular(30),
                  child: Image.asset(
                    socialPost.userProfilePicURL,
                    height: 48,
                    width: 48,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(width: 8),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                        '${socialPost.userFirstName} ${socialPost.userLastName}',
                        style: AppText.title_20_7),
                    Text(
                        '${socialPost.postDate} • ${socialPost.hoursAgo} ${AppString.hoursAgo}'),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 20),
            Text(
              socialPost.postBody,
              style: AppText.title_18_4,
            ),
            if (socialPost.postBodyImage != null)
              SizedBox(
                height: 200,
                child: Image.asset(socialPost.postBodyImage!),
              ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  children: [
                    Row(
                      children: [
                        // const Icon(Icons.thumb_up_outlined),
                        IconButton(
                            onPressed: () {},
                            icon: const Icon(Icons.thumb_up_outlined)),
                        const SizedBox(width: 16),
                        const Icon(Icons.chat_bubble_outline_outlined),
                        const SizedBox(width: 8),
                      ],
                    ),
                  ],
                ),
                Column(
                  children: [
                    Text(
                        '${socialPost.likeCount} ${AppString.likes}. ${socialPost.commentCount} ${AppString.comments}'),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 20),
            Text('${socialPost.replyUserCount} ${AppString.othersReplied}'),
            const SizedBox(height: 20),
            //add user comment box

            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(30),
                  child: Image.asset(
                    socialPost.userProfilePicURL,
                    height: 48,
                    width: 48,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: '${AppString.writeAComment}....',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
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
            const Divider(color: AppColors.darkGrey)
          ],
        ),
      ),
    );
  }
}
