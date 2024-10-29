import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show
        AppDateTimeFormats,
        AppFutureBuilder,
        AppImages,
        AppString,
        SocialPostTile,
        SocialwallProvider;
import 'package:provider/provider.dart';

class SocialPostList extends StatefulWidget {
  const SocialPostList({
    super.key,
  });

  @override
  State<SocialPostList> createState() => _SocialPostListState();
}

class _SocialPostListState extends State<SocialPostList> {
  late Future<void> _fetchSocialPostDataFuture;

  @override
  void initState() {
    super.initState();
    _fetchSocialPostDataFuture = _fetchData();
  }

  Future<void> _fetchData() async {
    final socialPostProvider =
        Provider.of<SocialwallProvider>(context, listen: false);
    await socialPostProvider.fetchGetStreamData(forceFetch: true);
  }

  @override
  Widget build(BuildContext context) {
    return Builder(builder: (context) {
      return AppFutureBuilder(
        fetchData: () => _fetchSocialPostDataFuture,
        successBuilder: () {
          final socialPostProvider =
              Provider.of<SocialwallProvider>(context, listen: false);

          if (socialPostProvider.socialwallPosts.isNotEmpty) {
            return SizedBox(
              width: MediaQuery.of(context).size.width * 0.5,
              height: MediaQuery.of(context).size.height * 1,
              child: Padding(
                padding: const EdgeInsets.only(top: 7.0),
                child: ListView.builder(
                  itemCount: socialPostProvider.socialwallPosts.length,
                  itemBuilder: (context, index) {
                    var socialPost = socialPostProvider.socialwallPosts[index];
                    var socialPostActivity = socialPostProvider
                        .socialwallPosts[index].activities.first;

                    final userPictureUrl =
                        socialPostProvider.getUserPictureUrl();

                    // Add 5 hours and 30 minutes to the received DateTime
                    final adjustedPostDate = socialPost.createdAt
                        .add(const Duration(hours: 5, minutes: 30));

                    final postDateDisplay =
                        AppDateTimeFormats.formatTimeDifference(
                            adjustedPostDate);

                    return SocialPostTile(
                      userFullName: socialPostActivity.by.name,
                      userProfilePicURL: userPictureUrl!,
                      postCreatorProfilePicURL: AppImages.defaultAvatar,
                      postBody: socialPostActivity.title,
                      replyUserCount: '2',
                      commentCount: '3',
                      likeCount: '5',
                      postBodyImage: AppImages.gradebookArea4,
                      postDate: postDateDisplay,
                      activityType: socialPostActivity.type,
                      activityLink: socialPostActivity.link,
                      isHome: false,
                    );
                  },
                ),
              ),
            );
          } else {
            return const Center(
              child: Text(AppString.noDataAvailable),
            );
          }
        },
        errorBuilder: (error) => Text('Error: $error'),
      );
    });
  }
}
