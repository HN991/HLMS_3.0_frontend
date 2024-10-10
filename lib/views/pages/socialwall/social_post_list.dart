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
            userProfilePicURL: 'https://i.postimg.cc/d1Sq7H4q/male-user-01.png',
            replyUserCount: socialPost.replyUserCount.toString(),
            postBody: socialPost.postBody,
            commentCount: socialPost.commentCount.toString(),
            hoursAgo: socialPost.hoursAgo.toString(),
            likeCount: socialPost.likeCount.toString(),
            postBodyImage: 'https://i.postimg.cc/cCrc5758/social-Wall-Post.jpg',
            postDate: socialPost.postDate,
          );
        },
      ),
    );
  }
}
