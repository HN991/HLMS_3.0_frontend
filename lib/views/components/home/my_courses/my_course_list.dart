import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:hslms/common/config/app_packages.dart'
    show CourseWidget, MyCourseData, MyCourseProvider;

class MyCourseList extends StatelessWidget {
  const MyCourseList({super.key});

  @override
  Widget build(BuildContext context) {
    final myCourseProvider = Provider.of<MyCourseProvider>(context);
    List<MyCourseData> myCourses = myCourseProvider.myCourses;
    return SizedBox(
      height: 360,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: myCourses.length,
        itemBuilder: (BuildContext context, int index) {
          final courses = myCourses[index];
          return CourseWidget(
            imageUrl: courses.imageUrl,
            title: courses.title,
            category: courses.category,
            deadline: courses.deadlineDate,
            // // percentage: courses.percentage,
            progress: courses.progress,
            durationToEnd: courses.durationToEnd,
          );
        },
      ),
    );
  }
}
