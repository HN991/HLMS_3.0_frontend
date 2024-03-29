import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show CourseModel, CourseService, SessionProvider;

enum CourseApi { coreCourseGetCategories, coreCourseGetCoursesByField }

class CourseProvider extends ChangeNotifier {
  final CourseService courseService;

  CourseProvider(this.courseService);

  List<CourseModel> courses = []; // List to hold courses
  List<CourseModel> allCategories = []; // List to hold categories
  int? _storedCategoryId; // Stores the previously fetched category ID

  bool _isDataLoaded = false;
  bool get isDataLoaded => _isDataLoaded;

  Future<void> fetchCourseData(
      {CourseApi api = CourseApi.coreCourseGetCategories,
      int? categoryId}) async {
    if (!_isDataLoaded ||
        (api == CourseApi.coreCourseGetCoursesByField &&
            categoryId != _storedCategoryId)) {
      final Map<String, String> parameters =
          _getParameters(api, categoryId: categoryId);
      await _fetchData(api, parameters);
    }
  }

  Future<void> _fetchData(CourseApi api, Map<String, String> parameters) async {
    try {
      final userId = await SessionProvider.getuserId();
      final token = await SessionProvider.getToken();

      courses = await courseService.fetchCourse(
        userId: userId,
        token: token,
        wsFunction: _getWSFunction(api),
        parameters: parameters,
      );

      if (api == CourseApi.coreCourseGetCategories) {
        allCategories = _buildCategoryTree(courses);
      }
    } catch (error) {
      // Handle error
    } finally {
      if (api == CourseApi.coreCourseGetCoursesByField) {
        _storedCategoryId = parameters['value'] != null
            ? int.parse(parameters['value']!)
            : null;
      }
      _isDataLoaded = true;
      notifyListeners();
    }
  }

  Map<String, String> _getParameters(CourseApi api, {int? categoryId}) {
    switch (api) {
      case CourseApi.coreCourseGetCategories:
        return {'addsubcategories': '1'};
      case CourseApi.coreCourseGetCoursesByField:
        return {'field': 'category', 'value': categoryId.toString()};
    }
  }

  String _getWSFunction(CourseApi api) {
    switch (api) {
      case CourseApi.coreCourseGetCategories:
        return 'core_course_get_categories';
      case CourseApi.coreCourseGetCoursesByField:
        return 'core_course_get_courses_by_field';
    }
  }

  // Category tree
  List<CourseModel> _buildCategoryTree(List<CourseModel> courses) {
    CourseModel? parentCategory =
        courses.firstWhere((category) => category.name == 'Headstart(Pvt)Ltd');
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
}
