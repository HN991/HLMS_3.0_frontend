import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppImages,
        AppResponsive,
        AppString,
        SocialPost,
        SocialPostProvider;

class SocialWallPage extends StatelessWidget {
  const SocialWallPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Column(
        children: [
          Container(
            margin: const EdgeInsets.all(10),
            // color: Colors.amber,
            child: Image.asset(
              AppImages.banner,
              width: double.infinity,
              fit: BoxFit.cover,
              height: AppResponsive.isDesktop(context) ? 300 : 180,
            ),
          ),
          const Expanded(
            child: Padding(
              padding: EdgeInsets.all(16.0),
              child: Center(
                child: SizedBox(
                  width: 1000,
                  child: SingleChildScrollView(
                    primary: false,
                    padding: EdgeInsets.only(right: 16),
                    child: SocialPostList(),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class SocialPostList extends StatelessWidget {
  const SocialPostList({super.key});

  @override
  Widget build(BuildContext context) {
    var socialPosts = Provider.of<SocialPostProvider>(context).socialPostList;
    return Column(
      children: List.generate(
        socialPosts.length,
        (index) => SocialPostTile(socialPost: socialPosts[index]),
      ),
    );
  }
}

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
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                        '${socialPost.postDate} • ${socialPost.hoursAgo} ${AppString.hoursAgo}'),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 20),
            Text(
              socialPost.postBody,
              style: const TextStyle(fontSize: 18),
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
                        '${socialPost.likeCount} likes. ${socialPost.commentCount} ${AppString.comments}'),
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
