import 'package:flutter/material.dart';

import 'package:provider/provider.dart';
import 'package:hslms/common/config/app_packages.dart'
    show
        AppDateTimeFormats,
        AppFutureBuilder,
        AppString,
        GetstreamProvider,
        HomeResponsive,
        SocialPostHomeTile;

class SocialPostHomeList extends StatefulWidget {
  const SocialPostHomeList({
    super.key,
  });

  @override
  State<SocialPostHomeList> createState() => _SocialPostHomeListState();
}

class _SocialPostHomeListState extends State<SocialPostHomeList> {
  late Future<void> _fetchSocialPostHomeDataFuture;

  @override
  void initState() {
    super.initState();
    _fetchSocialPostHomeDataFuture = _fetchData();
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
        fetchData: () => _fetchSocialPostHomeDataFuture,
        successBuilder: () => _buildHomePost(context),
        errorBuilder: (error) => Text('Error: $error'),
        loadingIndicatorHeight: 70.0,
      );
    });
  }
}

Widget _buildHomePost(BuildContext context) {
  final socialPostProvider =
      Provider.of<GetstreamProvider>(context, listen: false);

  final double socialWallHeight = HomeResponsive().socialWallHeight(context);

  if (socialPostProvider.socialwallPosts.isNotEmpty) {
    return Padding(
      padding: const EdgeInsets.only(left: 10.0),
      child: SizedBox(
        height: socialWallHeight,
        child: Padding(
          padding: const EdgeInsets.only(top: 7.0),
          child: ListView.builder(
            itemCount: socialPostProvider.socialwallPosts.length < 5
                ? socialPostProvider.socialwallPosts.length
                : 5,
            itemBuilder: (context, index) {
              var socialPost = socialPostProvider.socialwallPosts[index];
              var socialPostActivity =
                  socialPostProvider.socialwallPosts[index].activities!.first;

              final userPictureUrl = socialPostProvider.getUserPictureUrl();

              final adjustedPostDate = socialPost.createdAt!
                  .add(const Duration(hours: 5, minutes: 30));

              final postDateDisplay =
                  AppDateTimeFormats.formatTimeDifference(adjustedPostDate);

              return SocialPostHomeTile(
                userFullName: socialPostActivity.by.name,
                userProfilePicURL: userPictureUrl!,
                postBody: socialPostActivity.title,
                postDate: postDateDisplay,
                activityType: socialPostActivity.type,
                activityLink: socialPostActivity.link,
                postId: socialPostActivity.object,
                actorId: socialPostActivity.actor,
              );
            },
          ),
        ),
      ),
    );
  } else {
    return const Center(
      child: Padding(
        padding: EdgeInsets.only(top: 125.0),
        child: Text(AppString.noPostsAvailableAtTheMoment),
      ),
    );
  }
}
