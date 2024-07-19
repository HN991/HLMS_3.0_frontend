import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppImages, AppResponsive, SocialPostList;

class SocialWallPage extends StatelessWidget {
  const SocialWallPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Column(
        children: [
          Container(
            margin: const EdgeInsets.all(10),
            // color: Colors.amber,
            child: Image.asset(
              AppImages.banner,
              width: double.infinity,
              fit: BoxFit.cover,
              height: AppResponsive.isDesktop(context) ? 300 : 180,
            ),
          ),
          const Expanded(
            child: Padding(
              padding: EdgeInsets.all(16.0),
              child: Center(
                child: SizedBox(
                  width: 1000,
                  child: SingleChildScrollView(
                    primary: false,
                    padding: EdgeInsets.only(right: 16),
                    child: SocialPostList(),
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
