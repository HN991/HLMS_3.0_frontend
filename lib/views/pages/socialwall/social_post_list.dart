import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppImages, SocialPostProvider, SocialPostTile;
import 'package:provider/provider.dart';

class SocialPostList extends StatelessWidget {
  const SocialPostList({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    var socialPostProvider = Provider.of<SocialPostProvider>(context);
    return SizedBox(
      width: MediaQuery.of(context).size.width * 0.5,
      height: MediaQuery.of(context).size.height * 1,
      child: Padding(
        padding: const EdgeInsets.only(top: 7.0),
        child: ListView.builder(
          itemCount: socialPostProvider.socialPostList.length,
          itemBuilder: (context, index) {
            var socialPost = socialPostProvider.socialPostList[index];
            return SocialPostTile(
              userFullName: 'Admin User',
              userProfilePicURL: '',
              postCreatorProfilePicURL: AppImages.femaleUserOne,
              postBody: socialPost.postBody,
              replyUserCount: '2',
              commentCount: '3',
              likeCount: '5',
              postBodyImage: AppImages.gradebookArea4,
              postDate: socialPost.postDate,
              activityType: socialPost.type,
              activityLink: socialPost.link,
              isHome: false,
            );
          },
        ),
      ),
    );
  }
}
