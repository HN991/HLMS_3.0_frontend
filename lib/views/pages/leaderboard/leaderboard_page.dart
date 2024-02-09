import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart' show AppText;

class LeaderboardPage extends StatelessWidget {
  const LeaderboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'Leaderboard',
        style: AppText.title_16_6,
      ),
    );
  }
}
