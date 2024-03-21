import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show CourseModel, CourseService, SessionProvider;

enum CourseApi { coreCourseGetCategories }

class CourseProvider extends ChangeNotifier {
  final CourseService courseService;

  CourseProvider(this.courseService);

  List<CourseModel> courses = []; // List to hold courses
  List<CourseModel> allCategories = []; // List to hold categories

  bool _isDataLoaded = false;
  bool get isDataLoaded => _isDataLoaded;

  Future<void> fetchCourseData({
    CourseApi api = CourseApi.coreCourseGetCategories,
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
        }

        courses = await courseService.fetchCourse(
          userId: userId,
          token: token,
          wsFunction: _getWSFunction(api),
          parameters: parameters,
        );

        // Organize categories
        allCategories = _buildCategoryTree(courses);
      } catch (error) {
        // Handle error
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
    }
  }
}
