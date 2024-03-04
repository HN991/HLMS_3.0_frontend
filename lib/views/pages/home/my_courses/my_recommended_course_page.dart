import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart' show AppString;

class MyRecommendedCoursePage extends StatelessWidget {
  const MyRecommendedCoursePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(AppString.recommended),
    );
  }
}
