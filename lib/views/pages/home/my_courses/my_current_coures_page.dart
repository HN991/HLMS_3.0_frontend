import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:hslms/common/config/app_packages.dart' show CourseProvider;

class MyCurrentCouresPage extends StatelessWidget {
  const MyCurrentCouresPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Recent Courses'),
      ),
      body: Consumer<CourseProvider>(
        builder: (context, provider, _) {
          if (!provider.isDataLoaded) {
            // Data is not loaded yet, show loading indicator
            return const Center(
              child: CircularProgressIndicator(),
            );
          } else {
            // Data is loaded, display recent courses
            return ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: provider.courses.length,
              itemBuilder: (context, index) {
                final course = provider.courses[index];
                return ListTile(
                  title: Text(course.fullname!),
                  // subtitle: Text(course.description ?? ''),
                  // Additional UI components for each course
                );
              },
            );
          }
        },
      ),
    );
  }
}
