import 'package:flutter/material.dart';
// import 'package:hslms/data/sample_data/models/social_post.dart';

import 'package:provider/provider.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppImages, AppResponsive, SocialPostList, SocialPostProvider;

class SocialPostListSection extends StatelessWidget {
  const SocialPostListSection({super.key});

  @override
  Widget build(BuildContext context) {
    var socialPosts = Provider.of<SocialPostProvider>(context).socialPostList;
    return Column(
      children: [
        Center(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20.0), // Set the radius here
            child: Image.asset(
              AppImages.socilwallBanner,
              width: MediaQuery.of(context).size.width * 0.5,
              fit: BoxFit.cover,
              height: AppResponsive.isDesktop(context) ? 300 : 180,
            ),
          ),
        ),
        SocialPostList(socialPosts: socialPosts),
      ],
    );
  }
}
