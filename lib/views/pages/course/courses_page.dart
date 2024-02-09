import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart' show AppText;

class CoursesPage extends StatelessWidget {
  const CoursesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'Courses',
        style: AppText.title_16_6,
      ),
    );
  }
}
