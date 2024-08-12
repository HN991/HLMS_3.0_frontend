import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show SocialPost, SocialPostTile;

class SocialPostList extends StatelessWidget {
  const SocialPostList({
    super.key,
    required this.socialPosts,
    this.itemCount,
  });

  final List<SocialPost> socialPosts;
  final int? itemCount;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width * 0.5,
      height: MediaQuery.of(context).size.height * 1, // Or any fixed height
      child: ListView.builder(
        itemCount: itemCount ?? socialPosts.length,
        itemBuilder: (context, index) {
          return SocialPostTile(
            socialPost: socialPosts[index],
          );
        },
      ),
    );
  }
}
