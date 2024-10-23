import '../../common/config/app_packages.dart' show LearningPathModel;

abstract class LearningPathService {
  Future<List<LearningPathModel>> fetchLearningPath({
    required String userId,
    required String token,
    required String wsFunction,
    Map<String, dynamic>? parameters,
  });

  Future<dynamic> sendLearningPathEnrolled(Map<String, dynamic> data);
}
