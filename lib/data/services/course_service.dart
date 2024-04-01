import '../../common/config/app_packages.dart' show CourseModel;

abstract class CourseService {
  Future<List<CourseModel>> fetchCourse({
    required String userId,
    required String token,
    required String wsFunction,
    Map<String, dynamic>? parameters,
  });
}
