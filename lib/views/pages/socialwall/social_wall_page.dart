import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppImages, AppResponsive, SocialPostList;

class SocialWallPage extends StatelessWidget {
  const SocialWallPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16.0, 30.0, 16.0, 16.0),
              child: SizedBox(
                child: SingleChildScrollView(
                  primary: false,
                  padding: const EdgeInsets.only(right: 16),
                  child: Column(
                    children: [
                      Center(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(20.0),
                          child: Image.asset(
                            AppImages.socilwallBanner,
                            width: MediaQuery.of(context).size.width * 0.5,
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
