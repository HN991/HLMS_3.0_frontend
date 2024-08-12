import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppImages, SocialPost;

class SocialPostProvider extends ChangeNotifier {
  List<SocialPost> socialPostList = [
    SocialPost(
      userProfilePicURL: AppImages.badgeOne,
      userFirstName: "Nuwan",
      userLastName: "Hasanka",
      postDate: "Mon 9 Oct",
      postBody:
          "Hi all! We would like to notify you that next Thursday, October 12 at 19:15 you will have your thesis defense. Have a nice day, everyone!",
      hoursAgo: 4,
      likeCount: 252,
      commentCount: 128,
      replyUserCount: 251,
    ),
    SocialPost(
      userProfilePicURL: AppImages.badgeTwo,
      userFirstName: "Nuwan",
      userLastName: "Hasanka",
      postDate: "Mon 9 Oct",
      postBody: "Hi all! We would like to notify you that next Thursday.",
      hoursAgo: 4,
      likeCount: 252,
      commentCount: 128,
      replyUserCount: 251,
      postBodyImage: AppImages.banner,
    ),
    SocialPost(
      userProfilePicURL: AppImages.badgeTwo,
      userFirstName: "Nuwan",
      userLastName: "Hasanka",
      postDate: "Mon 9 Oct",
      postBody: "Hi all! We would like to notify you that next Thursday.",
      hoursAgo: 4,
      likeCount: 252,
      commentCount: 128,
      replyUserCount: 251,
      postBodyImage: AppImages.banner,
    ),
    SocialPost(
      userProfilePicURL: AppImages.badgeTwo,
      userFirstName: "Nuwan",
      userLastName: "Hasanka",
      postDate: "Mon 9 Oct",
      postBody: "Hi all! We would like to notify you that next Thursday.",
      hoursAgo: 4,
      likeCount: 252,
      commentCount: 128,
      replyUserCount: 251,
      postBodyImage: AppImages.banner,
    ),
    SocialPost(
      userProfilePicURL: AppImages.badgeTwo,
      userFirstName: "Nuwan",
      userLastName: "Hasanka",
      postDate: "Mon 9 Oct",
      postBody: "Hi all! We would like to notify you that next Thursday.",
      hoursAgo: 4,
      likeCount: 252,
      commentCount: 128,
      replyUserCount: 251,
      postBodyImage: AppImages.banner,
    ),
    SocialPost(
      userProfilePicURL: AppImages.badgeTwo,
      userFirstName: "Nuwan",
      userLastName: "Hasanka",
      postDate: "Mon 9 Oct",
      postBody: "Hi all! We would like to notify you that next Thursday.",
      hoursAgo: 4,
      likeCount: 252,
      commentCount: 128,
      replyUserCount: 251,
      postBodyImage: AppImages.banner,
    ),
    SocialPost(
      userProfilePicURL: AppImages.badgeTwo,
      userFirstName: "Nuwan",
      userLastName: "Hasanka",
      postDate: "Mon 9 Oct",
      postBody: "Hi all! We would like to notify you that next Thursday.",
      hoursAgo: 4,
      likeCount: 252,
      commentCount: 128,
      replyUserCount: 251,
      postBodyImage: AppImages.banner,
    ),
    // Add more posts if needed
  ];
}
