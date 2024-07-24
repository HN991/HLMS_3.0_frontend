class SocialPost {
  String userProfilePicURL;
  String userFirstName;
  String userLastName;
  String postDate;
  String postBody;
  int hoursAgo;
  int likeCount;
  int commentCount;
  int replyUserCount;
  String? postBodyImage;

  SocialPost({
    required this.userProfilePicURL,
    required this.userFirstName,
    required this.userLastName,
    required this.postDate,
    required this.postBody,
    required this.hoursAgo,
    required this.likeCount,
    required this.commentCount,
    required this.replyUserCount,
    this.postBodyImage,
  });
}
