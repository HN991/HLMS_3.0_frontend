import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AllCourseWidget, CourseSampleProvider;

class CourseList extends StatelessWidget {
  final VoidCallback onPressed;
  const CourseList({Key? key, required this.onPressed}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final courseProvider = Provider.of<CourseSampleProvider>(context);

    return Column(
      children: [
        Expanded(
          child: GridView.builder(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              mainAxisSpacing: 10.0,
              crossAxisSpacing: 10.0,
              childAspectRatio: 1.3,
            ),
            itemCount: courseProvider.filteredCourses.length,
            itemBuilder: (BuildContext context, int index) {
              return AllCourseWidget(
                onPressed: onPressed,
                courseData: courseProvider.filteredCourses[index],
              );
            },
          ),
        ),
      ],
    );
  }
}
