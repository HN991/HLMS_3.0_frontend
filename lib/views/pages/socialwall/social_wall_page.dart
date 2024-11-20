import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppImages,
        AppResponsive,
        SocialPostList,
        SocialwallResponsive;

class SocialWallPage extends StatelessWidget {
  const SocialWallPage({super.key});

  @override
  Widget build(BuildContext context) {
    final double postBannerWidth =
        SocialwallResponsive().getPostListWidth(context);

    return Scaffold(
      backgroundColor: AppColors.white,
      body: Column(
        children: [
          Expanded(
            child: Padding(
              padding: EdgeInsets.fromLTRB(16.0,
                  !AppResponsive.isMobile(context) ? 30.0 : 16.0, 16.0, 16.0),
              child: SizedBox(
                child: SingleChildScrollView(
                  primary: false,
                  padding: EdgeInsets.only(
                      right: !AppResponsive.isMobile(context) ? 16 : 0),
                  child: Column(
                    children: [
                      Center(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(20.0),
                          child: Image.asset(
                            AppImages.socilwallBanner,
                            width: postBannerWidth,
                            fit: BoxFit.cover,
                            height:
                                AppResponsive.isDesktop(context) ? 300 : 180,
                          ),
                        ),
                      ),
                      const SocialPostList(),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
