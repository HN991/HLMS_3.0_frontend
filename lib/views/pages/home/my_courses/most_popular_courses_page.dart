import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart' show AppString;

class MostPopularCoursesPage extends StatelessWidget {
  const MostPopularCoursesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(AppString.mostPopular),
    );
  }
}
