import 'package:flutter/material.dart';

import 'package:provider/provider.dart';
import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppFutureBuilder,
        AppImageUrlModifier,
        AppImages,
        SocialPostBody,
        SocialPostComment,
        SocialPostLike,
        SocialwallMainApi,
        SocialwallModel,
        SocialwallProvider;

class SocialPostTile extends StatefulWidget {
  final String userFullName;
  final String postDate;
  final String? activityType;
  final String? activityLink;
  // final String postId;
  final String userProfilePicURL;
  final String postBody;
  final String? postBodyImage;
  final String actorId;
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
    this.isHome = true,
    // required this.postId,
    required this.actorId,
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
            Builder(builder: (context) {
              final profileImageProvider =
                  Provider.of<SocialwallProvider>(context, listen: false);

              return AppFutureBuilder(
                fetchData: () async {
                  await profileImageProvider.fetchPostData(
                    api: SocialwallMainApi.localIomadSocialwallProfileImage,
                    actorId: widget.actorId,
                  );
                },
                successBuilder: () {
                  String actorImage = '';
                  List<SocialwallModel> actorImages =
                      profileImageProvider.getImages(actorId: widget.actorId);

                  final token = profileImageProvider.getToken();

                  actorImage = actorImages.isNotEmpty
                      ? AppImageUrlModifier.modifyUrl(
                          actorImages.first.userpic!, token!)
                      : AppImages.defaultAvatar;

                  return SocialPostBody(
                    postCreatorProfilePicURL: actorImage,
                    userFullName: widget.userFullName,
                    postDate: widget.postDate,
                    postBody: widget.postBody,
                    activityLink: widget.activityLink,
                    activityType: widget.activityType,
                    postBodyImage: widget.postBodyImage,
                  );
                },
                errorBuilder: (error) => Text('Error: $error'),
                loadingIndicatorHeight: 70.0,
              );
            }),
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
