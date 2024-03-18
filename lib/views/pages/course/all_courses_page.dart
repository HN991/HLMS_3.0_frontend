import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart' show AppText;

class AllCoursesPage extends StatelessWidget {
  const AllCoursesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'All Courses',
        style: AppText.title_16_6,
      ),
    );
  }
}
