import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show CourseModel, CourseService, SessionProvider;

enum CourseApi { coreCourseGetCategories, coreCourseGetRecentCourses }

class CourseProvider extends ChangeNotifier {
  final CourseService courseService;

  CourseProvider(this.courseService);
  List<CourseModel> courses = []; // List to hold courses

  List<CourseModel> allCategories = []; // List to hold categories

  bool _isDataLoaded = false;
  bool get isDataLoaded => _isDataLoaded;

  Future<void> fetchCourseData({
    CourseApi api = CourseApi.coreCourseGetRecentCourses,
  }) async {
    if (!_isDataLoaded) {
      try {
        final userId = await SessionProvider.getuserId();
        final token = await SessionProvider.getToken();

        late Map<String, String> parameters;

        switch (api) {
          case CourseApi.coreCourseGetCategories:
            parameters = {
              'addsubcategories': '1',
            };
            break;
          case CourseApi.coreCourseGetRecentCourses:
            parameters = {
              'userid': userId,
            };
            break;
        }

        courses = await courseService.fetchCourse(
          userId: userId,
          token: token,
          wsFunction: _getWSFunction(api),
          parameters: parameters,
        );
        if (kDebugMode) {
          print(courses[0]);
        }
        // Organize categories
        // courses = courses
        //     .map((json) => CourseModel.fromJson(json as Map<String, dynamic>))
        //     .toList();
        allCategories = _buildCategoryTree(courses);
      } catch (error) {
        if (kDebugMode) {
          print(error);
        }
      } finally {
        _isDataLoaded = true;
      }
      notifyListeners();
    }
  }

  List<CourseModel> _buildCategoryTree(List<CourseModel> courses) {
    // Find the parent category
    CourseModel? parentCategory =
        courses.firstWhere((category) => category.name == 'Headstart(Pvt)Ltd');

    // Build the tree structure
    parentCategory.children = _findSubcategories(courses, parentCategory.id);
    return [parentCategory];
  }

  List<CourseModel> _findSubcategories(
      List<CourseModel> courses, int parentId) {
    List<CourseModel> subcategories = [];
    for (var course in courses) {
      if (course.parent == parentId) {
        course.children = _findSubcategories(courses, course.id);
        subcategories.add(course);
      }
    }
    return subcategories;
  }

  String _getWSFunction(CourseApi api) {
    switch (api) {
      case CourseApi.coreCourseGetCategories:
        return 'core_course_get_categories';
      case CourseApi.coreCourseGetRecentCourses:
        return 'core_course_get_recent_courses';
    }
  }
}
