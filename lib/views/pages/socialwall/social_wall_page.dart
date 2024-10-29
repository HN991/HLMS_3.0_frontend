import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show SocialPostListSection;

class SocialWallPage extends StatelessWidget {
  const SocialWallPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Column(
        children: [
          Expanded(
            child: Padding(
              padding: EdgeInsets.fromLTRB(16.0, 30.0, 16.0, 16.0),
              child: SizedBox(
                child: SingleChildScrollView(
                  primary: false,
                  padding: EdgeInsets.only(right: 16),
                  child: SocialPostListSection(),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
