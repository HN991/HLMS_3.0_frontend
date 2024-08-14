import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppColors, SocialPostListSection;

class SocialWallPage extends StatelessWidget {
  const SocialWallPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: AppColors.white,
      body: Column(
        children: [
          Expanded(
            child: Padding(
              padding: EdgeInsets.all(16.0),
              child: Center(
                child: SizedBox(
                  // width: 1000,
                  child: SingleChildScrollView(
                    primary: false,
                    padding: EdgeInsets.only(right: 16),
                    child: SocialPostListSection(),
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
