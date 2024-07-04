import '../../common/config/app_packages.dart' show GradebookModel;

abstract class GradebookService {
  Future<List<GradebookModel>> fetchGradebooks({
    required String userId,
    required String token,
    required String wsFunction,
    Map<String, dynamic>? parameters,
  });
}
