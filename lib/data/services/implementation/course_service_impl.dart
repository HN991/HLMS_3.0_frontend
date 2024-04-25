import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:hslms/common/config/app_packages.dart'
    show AppApi, CourseModel, CourseService, ErrorModel;

class CourseServiceImpl implements CourseService {
  @override
  Future<List<CourseModel>> fetchCourse({
    required String userId,
    required String token,
    required String wsFunction,
    Map<String, dynamic>? parameters,
  }) async {
    final uri = AppApi.getUrl(
      token: token,
      wsFunction: wsFunction,
      parameters: parameters,
    );
    final url = Uri.parse(uri);
    final response = await http.get(url);
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      // Handle logic based on API response structure
      if (data is List<dynamic>) {
        return parseCourseList(data);
      } else if (data.containsKey('courses')) {
        final coursesJson = data['courses'] as List<dynamic>;
        return parseCourseList(coursesJson);
      } else {
        throw ErrorModel.fromJSon(data);
      }
    } else {
      throw Exception("Failed to get data: ${response.statusCode}");
    }
  }

  List<CourseModel> parseCourseList(List<dynamic> coursesJson) {
    if (coursesJson.isNotEmpty) {
      return coursesJson
          .map<CourseModel>((courses) => CourseModel.fromJson(courses))
          .toList();
    } else {
      throw Exception('No data in the API response');
    }
  }
}
