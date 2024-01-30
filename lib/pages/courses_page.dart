import 'package:flutter/material.dart';
import 'package:hslms/style/app_text.dart';

class CoursesPage extends StatelessWidget {
  const CoursesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'Courses',
        style: AppText.title16_2,
      ),
    );
  }
}
