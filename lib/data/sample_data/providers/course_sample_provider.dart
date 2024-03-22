import 'package:flutter/material.dart';
import 'package:hslms/data/sample_data/models/all_course_data/all_course_data.dart';

class CourseSampleProvider extends ChangeNotifier {
  final List<AllCourseData> _allCourses = [
    AllCourseData(
      imageUrl: 'assets/banner.jpg',
      title: 'JavaScript',
      lessonsCount: 17,
      categoryID: 1,
      isCertificateAvailable: true,
      isStarted: false,
    ),
    AllCourseData(
      imageUrl: 'assets/banner.jpg',
      title: 'Motion Design Versus Infographie',
      lessonsCount: 23,
      categoryID: 1,
      isCertificateAvailable: true,
      isStarted: false,
    ),
    AllCourseData(
      imageUrl: 'assets/banner.jpg',
      title: 'Learn Perl from Scratch',
      lessonsCount: 17,
      categoryID: 10,
      isCertificateAvailable: true,
      isStarted: false,
    ),
    AllCourseData(
      imageUrl: 'assets/banner.jpg',
      title: 'JavaScript',
      lessonsCount: 17,
      categoryID: 10,
      isCertificateAvailable: true,
      isStarted: false,
    ),
    AllCourseData(
      imageUrl: 'assets/banner.jpg',
      title: 'Local SEO: A Definitive Guide To Local Business Marketing',
      lessonsCount: 17,
      categoryID: 10,
      isCertificateAvailable: true,
      isStarted: false,
    ),
    AllCourseData(
      imageUrl: 'assets/banner.jpg',
      title: 'Local SEO: A Definitive Guide To Local Business Marketing',
      lessonsCount: 17,
      categoryID: 10,
      isCertificateAvailable: true,
      isStarted: false,
    ),
    AllCourseData(
      imageUrl: 'assets/banner.jpg',
      title: 'Local SEO: A Definitive Guide To Local Business Marketing',
      lessonsCount: 17,
      categoryID: 10,
      isCertificateAvailable: true,
      isStarted: false,
    ),
    AllCourseData(
      imageUrl: 'assets/banner.jpg',
      title: 'Local SEO: A Definitive Guide To Local Business Marketing',
      lessonsCount: 17,
      categoryID: 10,
      isCertificateAvailable: true,
      isStarted: false,
    ),
    AllCourseData(
      imageUrl: 'assets/banner.jpg',
      title: 'Local SEO: A Definitive Guide To Local Business Marketing',
      lessonsCount: 17,
      categoryID: 10,
      isCertificateAvailable: true,
      isStarted: false,
    ),
    AllCourseData(
      imageUrl: 'assets/banner.jpg',
      title: 'Local SEO: A Definitive Guide To Local Business Marketing',
      lessonsCount: 17,
      categoryID: 10,
      isCertificateAvailable: true,
      isStarted: false,
    ),
    // Add more courses here as needed
  ];

  List<AllCourseData> _filteredCourses = [];

  List<AllCourseData> get allCourses => _allCourses;

  List<AllCourseData> get filteredCourses => _filteredCourses;

  CourseSampleProvider() {
    _filteredCourses = _allCourses;
  }

  // Method to filter courses by name
  void filterCoursesByName(String courseName) {
    if (courseName.isNotEmpty) {
      _filteredCourses = _allCourses.where((course) {
        return course.title.toLowerCase().contains(courseName.toLowerCase());
      }).toList();
    } else {
      _filteredCourses = _allCourses;
    }
    notifyListeners();
  }

  // Add methods to update the state if needed
}
