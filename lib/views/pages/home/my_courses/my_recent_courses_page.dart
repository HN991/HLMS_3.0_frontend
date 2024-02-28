import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart' show AppString;

class MyRecentCoursesPage extends StatelessWidget {
  const MyRecentCoursesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(AppString.recent),
    );
  }
}
