import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart'
    show SocialPostProvider, SocialPostTile;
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
      height: MediaQuery.of(context).size.height * 1, // Or any fixed height
      child: ListView.builder(
        itemCount: socialPostProvider.socialPostList.length,
        itemBuilder: (context, index) {
          var socialPost = socialPostProvider.socialPostList[index];
          return SocialPostTile(
            userFirstName: socialPost.userFirstName,
            userLastName: socialPost.userLastName,
            userProfilePicURL: socialPost.userProfilePicURL,
            replyUserCount: socialPost.replyUserCount.toString(),
            postBody: socialPost.postBody,
            commentCount: socialPost.commentCount.toString(),
            hoursAgo: socialPost.hoursAgo.toString(),
            likeCount: socialPost.likeCount.toString(),
            postBodyImage: socialPost.postBodyImage, // Pass directly without !
            postDate: socialPost.postDate,
          );
        },
      ),
    );
  }
}
