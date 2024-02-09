import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart' show AppText;

class SocialWallPage extends StatelessWidget {
  const SocialWallPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'Social Wall',
        style: AppText.title_16_6,
      ),
    );
  }
}
