import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppImages, AppResponsive, SocialPostProvider, SocialPostTile;

class SocialPostList extends StatelessWidget {
  const SocialPostList({super.key});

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
              width: 1000,
              fit: BoxFit.cover,
              height: AppResponsive.isDesktop(context) ? 300 : 180,
            ),
          ),
        ),
        ...List.generate(
          socialPosts.length,
          (index) => SocialPostTile(socialPost: socialPosts[index]),
        ),
      ],
    );
  }
}
