import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show
        AppImageUrlModifier,
        CourseModel,
        CourseService,
        Environment,
        SessionProvider;

enum CourseApi {
  coreCourseGetCategories,
  coreCourseGetCoursesByField,
  coreCourseGetRecentCourses,
  coreCourseGetContents,
  coreCourseViewCourse,
  blockIomadCompanyAdminGetPopularCourses,
}

class CourseProvider extends ChangeNotifier {
  final CourseService courseService;
  String? _token;

  CourseProvider(
    this.courseService,
  );

  String? getToken() {
    return _token;
  }

  List<CourseModel> courses = []; // List to hold courses
  List<CourseModel> allCategories = []; // List to hold categories
  List<CourseModel> viewCourse = []; // List to hold view courses
  List<CourseModel> categoryCourses = []; // List to hold category courses
  int? _storedCategoryId; // Stores the previously fetched category ID

  bool _isDataLoaded = false;
  bool get isDataLoaded => _isDataLoaded;

  Future<void> fetchCourseData({
    CourseApi api = CourseApi.coreCourseGetCategories,
    int? categoryId,
    int? courseId,
    bool forceFetch = false,
  }) async {
    if (!_isDataLoaded ||
        forceFetch ||
        (api == CourseApi.coreCourseGetCoursesByField &&
            categoryId != _storedCategoryId)) {
      final userId = await SessionProvider.getuserId();
      final Map<String, String> parameters = _getParameters(api,
          categoryId: categoryId, userId: userId, courseId: courseId);

      await _fetchData(api, parameters);
    }
  }

  Future<void> _fetchData(CourseApi api, Map<String, String> parameters) async {
    try {
      final userId = await SessionProvider.getuserId();
      final token = await SessionProvider.getToken();

      _token = token;

      courses = await courseService.fetchCourse(
        userId: userId,
        token: token,
        wsFunction: _getWSFunction(api),
        parameters: parameters,
      );

      switch (api) {
        case CourseApi.coreCourseGetCategories:
          allCategories = _buildCategoryTree(courses);
          break;
        case CourseApi.coreCourseGetContents:
          // if (courses.isNotEmpty) {
          //   courses.removeAt(0); // Remove 'General' section
          // }
          courses = courses;
          break;
        case CourseApi.coreCourseViewCourse:
          viewCourse = courses;
          break;
        case CourseApi.coreCourseGetCoursesByField:
          categoryCourses = courses;
          break;
        default:
          courses = courses;
          break;
      }

      for (var course in courses) {
        course.courseimage =
            AppImageUrlModifier.modifyUrl(course.courseimage!, token);
      }
    } catch (error) {
      // print("error: $error");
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

  Map<String, String> _getParameters(
    CourseApi api, {
    int? categoryId,
    String? userId,
    int? courseId,
  }) {
    switch (api) {
      case CourseApi.coreCourseGetCategories:
        return {'addsubcategories': '1'};
      case CourseApi.coreCourseGetCoursesByField:
        return {
          'field': 'category',
          'value': categoryId.toString(),
          'userid': userId!
        };
      case CourseApi.coreCourseGetRecentCourses:
        return {'userid': userId!};
      case CourseApi.coreCourseGetContents:
        return {'courseid': courseId.toString()};
      case CourseApi.coreCourseViewCourse:
        return {'courseid': courseId.toString()};
      case CourseApi.blockIomadCompanyAdminGetPopularCourses:
        return {'userid': userId!};
    }
  }

  String _getWSFunction(CourseApi api) {
    switch (api) {
      case CourseApi.coreCourseGetCategories:
        return 'core_course_get_categories';
      case CourseApi.coreCourseGetCoursesByField:
        return 'core_course_get_courses_by_field';
      case CourseApi.coreCourseGetRecentCourses:
        return 'core_course_get_recent_courses';
      case CourseApi.coreCourseGetContents:
        return 'core_course_get_contents';
      case CourseApi.coreCourseViewCourse:
        return 'core_course_view_course';
      case CourseApi.blockIomadCompanyAdminGetPopularCourses:
        return 'block_iomad_company_admin_get_popular_courses';
    }
  }

  // Category tree
  List<CourseModel> _buildCategoryTree(List<CourseModel> courses) {
    CourseModel? parentCategory =
        courses.firstWhere((category) => category.name == Environment.category);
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
