import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:hslms/common/config/app_packages.dart'
    show SocialPostProvider, SocialPostTile;

class SocialPostList extends StatelessWidget {
  const SocialPostList({super.key});

  @override
  Widget build(BuildContext context) {
    var socialPosts = Provider.of<SocialPostProvider>(context).socialPostList;
    return Column(
      children: List.generate(
        socialPosts.length,
        (index) => SocialPostTile(socialPost: socialPosts[index]),
      ),
    );
  }
}
