import '../../common/config/app_packages.dart' show UserProgressModel;

abstract class UserProgressService {
  Future<List<UserProgressModel>> fetchUserProgress({
    required String userId,
    required String token,
    required String wsFunction,
    Map<String, dynamic>? parameters,
  });
}
