import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppColors, UpcomingDeadlineList;

class UpcomingDeadlinesPage extends StatelessWidget {
  const UpcomingDeadlinesPage({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: const EdgeInsets.all(8),
        decoration: const BoxDecoration(
          // borderRadius: BorderRadius.circular(10),
          color: AppColors.backgroundGrey,
        ),
        // height: 390,
        child: const UpcomingDeadlineList(),
      ),
    );
  }
}
