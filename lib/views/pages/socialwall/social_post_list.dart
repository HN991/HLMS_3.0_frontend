import 'package:flutter/material.dart';

import 'package:provider/provider.dart';
import 'package:hslms/common/config/app_packages.dart'
    show
        AppDateTimeFormats,
        AppFutureBuilder,
        AppString,
        GetstreamProvider,
        SocialPostTile,
        SocialwallResponsive;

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
        Provider.of<GetstreamProvider>(context, listen: false);
    await socialPostProvider.fetchGetStreamData(forceFetch: true);
  }

  @override
  Widget build(BuildContext context) {
    return Builder(builder: (context) {
      return AppFutureBuilder(
        fetchData: () => _fetchSocialPostDataFuture,
        successBuilder: () => _buildPost(context),
        errorBuilder: (error) => Text('Error: $error'),
        loadingIndicatorHeight: 70.0,
      );
    });
  }
}

Widget _buildPost(BuildContext context) {
  final socialPostProvider =
      Provider.of<GetstreamProvider>(context, listen: false);

  final double postListWidth = SocialwallResponsive().getPostListWidth(context);

  if (socialPostProvider.socialwallPosts.isNotEmpty) {
    return SizedBox(
      width: postListWidth,
      height: MediaQuery.of(context).size.height * 1,
      child: Padding(
        padding: const EdgeInsets.only(top: 7.0),
        child: ListView.builder(
          itemCount: socialPostProvider.socialwallPosts.length,
          itemBuilder: (context, index) {
            var socialPost = socialPostProvider.socialwallPosts[index];
            var socialPostActivity =
                socialPostProvider.socialwallPosts[index].activities!.first;

            final userPictureUrl = socialPostProvider.getUserPictureUrl();

            // Add 5 hours and 30 minutes to the received DateTime
            final adjustedPostDate = socialPost.createdAt!
                .add(const Duration(hours: 5, minutes: 30));

            final postDateDisplay =
                AppDateTimeFormats.formatTimeDifference(adjustedPostDate);

            if (socialPostActivity.type == 'course') {
              return Container();
            } else {
              return SocialPostTile(
                userFullName: socialPostActivity.by.name,
                userProfilePicURL: userPictureUrl!,
                postBody: socialPostActivity.title,
                postDate: postDateDisplay,
                activityType: socialPostActivity.type,
                activityLink: socialPostActivity.link,
                postId: socialPostActivity.object,
                actorId: socialPostActivity.actor,
              );
            }
          },
        ),
      ),
    );
  } else {
    return const Center(
      child: Padding(
        padding: EdgeInsets.only(top: 100.0),
        child: Text(AppString.noPostsAvailableAtTheMoment),
      ),
    );
  }
}
