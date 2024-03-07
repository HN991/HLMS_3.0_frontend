import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart'
    show AppImages, MyCourseData;

class MyCourseProvider extends ChangeNotifier {
  final List<MyCourseData> courses = [
    MyCourseData(
      imageUrl: AppImages.banner,
      title: 'Masterig Algorithms for Problem Solving C++',
      category: 'Frontend',
      deadlineDate: '2024-10-20',
      // percentage: '100%',
      progress: 100,
    ),
    MyCourseData(
      imageUrl: AppImages.banner,
      title: 'Motion Desing Versus',
      category: 'Design',
      deadlineDate: '2024-03-20',
      // percentage: '78%',
      progress: 78,
    ),
    MyCourseData(
      imageUrl: AppImages.banner,
      title: 'JavaScript',
      category: 'Frontend',
      deadlineDate: '2024-02-28',
      // percentage: '50%',
      progress: 50,
    ),
    MyCourseData(
      imageUrl: AppImages.banner,
      title: 'Flutter',
      category: 'Cross Platform',
      deadlineDate: '2024-03-10',
      // percentage: '100%',
      progress: 100,
    ),
    MyCourseData(
      imageUrl: AppImages.banner,
      title: 'Dark Programming Language',
      category: 'Cross Platform',
      deadlineDate: '2024-04-16',
      // percentage: '35%',
      progress: 35,
    ),
    // Add more Courses as needed
  ];

  List<MyCourseData> get myCourses =>
      courses.where((courses) => !courses.isPastDeadline).toList();
}
